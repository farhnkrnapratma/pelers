pub fn to_lower(byte: u8) -> u8 {
    if b'A' <= byte && byte <= b'Z' {
        byte + 32
    } else {
        byte
    }
}

pub fn is_space(byte: u8) -> bool {
    byte == b' ' || (9 <= byte && byte <= 13)
}

pub fn breaks_declaration(byte: u8) -> bool {
    byte == b'<' || byte == b'>' || byte == b'{' || byte == b'}' || byte == b';' || byte == b'\\'
}

pub fn word_at(bytes: &[u8], at: usize, word: &[u8]) -> bool {
    if at > bytes.len() || bytes.len() - at < word.len() {
        return false;
    }
    let mut same = true;
    let mut i = 0;
    while i < word.len() {
        if to_lower(bytes[at + i]) != word[i] {
            same = false;
        }
        i += 1;
    }
    same
}

pub fn opens_call(bytes: &[u8], at: usize) -> bool {
    let mut j = at;
    let mut skipping = true;
    while skipping && j < bytes.len() {
        if is_space(bytes[j]) {
            j += 1;
        } else {
            skipping = false;
        }
    }
    j < bytes.len() && bytes[j] == b'('
}

pub fn denied_at(bytes: &[u8], i: usize) -> bool {
    (word_at(bytes, i, b"url") && opens_call(bytes, i + 3))
        || (word_at(bytes, i, b"expression") && opens_call(bytes, i + 10))
        || word_at(bytes, i, b"javascript:")
        || word_at(bytes, i, b"@import")
        || word_at(bytes, i, b"image-set")
        || word_at(bytes, i, b"/*")
}

pub fn unsafe_value(bytes: &[u8]) -> bool {
    let mut found = false;
    let mut i = 0;
    while i < bytes.len() {
        if breaks_declaration(bytes[i]) || denied_at(bytes, i) {
            found = true;
        }
        i += 1;
    }
    found
}

pub fn push_declaration(mut out: Vec<u8>, prop: &[u8], value: &[u8]) -> Vec<u8> {
    let mut i = 0;
    while i < prop.len() {
        out.push(prop[i]);
        i += 1;
    }
    out.push(b':');
    let mut j = 0;
    while j < value.len() {
        out.push(value[j]);
        j += 1;
    }
    out.push(b';');
    out
}

pub fn invalid_xml_byte(byte: u8) -> bool {
    (byte < 0x20 && byte != b'\t' && byte != b'\n' && byte != b'\r') || byte == 0x7f
}

pub fn noncharacter_at(bytes: &[u8], i: usize) -> bool {
    i + 2 < bytes.len()
        && bytes[i] == 0xef
        && bytes[i + 1] == 0xbf
        && (bytes[i + 2] == 0xbe || bytes[i + 2] == 0xbf)
}

pub fn escape_attribute(bytes: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    let mut i = 0;
    while i < bytes.len() {
        if noncharacter_at(bytes, i) {
            i += 3;
        } else {
            let byte = bytes[i];
            if byte == b'&' {
                out.push(b'&');
                out.push(b'a');
                out.push(b'm');
                out.push(b'p');
                out.push(b';');
            } else if byte == b'<' {
                out.push(b'&');
                out.push(b'l');
                out.push(b't');
                out.push(b';');
            } else if byte == b'>' {
                out.push(b'&');
                out.push(b'g');
                out.push(b't');
                out.push(b';');
            } else if byte == b'"' {
                out.push(b'&');
                out.push(b'q');
                out.push(b'u');
                out.push(b'o');
                out.push(b't');
                out.push(b';');
            } else if !invalid_xml_byte(byte) {
                out.push(byte);
            }
            i += 1;
        }
    }
    out
}

pub fn is_class_byte(byte: u8) -> bool {
    (b'a' <= byte && byte <= b'z')
        || (b'A' <= byte && byte <= b'Z')
        || (b'0' <= byte && byte <= b'9')
        || byte == b'_'
        || byte == b'-'
}

pub fn class_list(raw: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    let mut gap = false;
    let mut i = 0;
    while i < raw.len() {
        let byte = raw[i];
        if is_class_byte(byte) {
            if gap || out.is_empty() {
                out.push(b' ');
            }
            out.push(byte);
            gap = false;
        } else {
            gap = true;
        }
        i += 1;
    }
    out
}

pub fn bytes_equal(a: &[u8], b: &[u8]) -> bool {
    if a.len() != b.len() {
        return false;
    }
    let mut same = true;
    let mut i = 0;
    while i < a.len() {
        if a[i] != b[i] {
            same = false;
        }
        i += 1;
    }
    same
}

pub fn is_shape_property(prop: &[u8]) -> bool {
    bytes_equal(prop, b"fill")
        || bytes_equal(prop, b"fill-opacity")
        || bytes_equal(prop, b"stroke")
        || bytes_equal(prop, b"stroke-width")
        || bytes_equal(prop, b"stroke-dasharray")
        || bytes_equal(prop, b"stroke-dashoffset")
        || bytes_equal(prop, b"stroke-linecap")
        || bytes_equal(prop, b"stroke-linejoin")
        || bytes_equal(prop, b"stroke-opacity")
        || bytes_equal(prop, b"opacity")
        || bytes_equal(prop, b"rx")
        || bytes_equal(prop, b"ry")
}

pub fn is_text_property(prop: &[u8]) -> bool {
    bytes_equal(prop, b"color")
        || bytes_equal(prop, b"font-size")
        || bytes_equal(prop, b"font-family")
        || bytes_equal(prop, b"font-weight")
        || bytes_equal(prop, b"font-style")
        || bytes_equal(prop, b"text-decoration")
        || bytes_equal(prop, b"letter-spacing")
        || bytes_equal(prop, b"word-spacing")
        || bytes_equal(prop, b"opacity")
}

pub fn unicode_space3(a: u8, b: u8, c: u8) -> bool {
    (a == 0xe1 && b == 0x9a && c == 0x80)
        || (a == 0xe2
            && b == 0x80
            && ((0x80 <= c && c <= 0x8a) || c == 0xa8 || c == 0xa9 || c == 0xaf))
        || (a == 0xe2 && b == 0x81 && c == 0x9f)
        || (a == 0xe3 && b == 0x80 && c == 0x80)
}

pub fn unicode_space_len(bytes: &[u8], i: usize) -> usize {
    let n = bytes.len();
    if i + 1 < n && bytes[i] == 0xc2 && (bytes[i + 1] == 0x85 || bytes[i + 1] == 0xa0) {
        2
    } else if i + 2 < n && unicode_space3(bytes[i], bytes[i + 1], bytes[i + 2]) {
        3
    } else {
        0
    }
}

pub fn long_s_at(bytes: &[u8], i: usize) -> bool {
    i + 1 < bytes.len() && bytes[i] == 0xc5 && bytes[i + 1] == 0xbf
}

pub fn fold_value(bytes: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    let mut i = 0;
    while i < bytes.len() {
        let space = unicode_space_len(bytes, i);
        if space > 0 {
            out.push(b' ');
            i += space;
        } else if long_s_at(bytes, i) {
            out.push(b's');
            i += 2;
        } else {
            out.push(bytes[i]);
            i += 1;
        }
    }
    out
}

pub fn is_ascii(bytes: &[u8]) -> bool {
    let mut ascii = true;
    let mut i = 0;
    while i < bytes.len() {
        if bytes[i] >= 0x80 {
            ascii = false;
        }
        i += 1;
    }
    ascii
}

pub fn has_invalid_xml(bytes: &[u8]) -> bool {
    let mut found = false;
    let mut i = 0;
    while i < bytes.len() {
        if invalid_xml_byte(bytes[i]) || noncharacter_at(bytes, i) {
            found = true;
        }
        i += 1;
    }
    found
}

pub fn reject_value(bytes: &[u8]) -> bool {
    if bytes.is_empty() || unsafe_value(bytes) || has_invalid_xml(bytes) {
        true
    } else if is_ascii(bytes) {
        false
    } else {
        let folded = fold_value(bytes);
        unsafe_value(&folded)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn denies_calls_comments_and_breakers() {
        for value in [
            "URL (x)",
            "url\t(x)",
            "Expression(1)",
            "JavaScript:x",
            "@IMPORT x",
            "-webkit-image-set(x)",
            "a/*b",
            "red;fill:blue",
            "a\\b",
            "{",
        ] {
            assert!(unsafe_value(value.as_bytes()), "{value}");
        }
        for value in [
            "red",
            "url",
            "urlx(",
            "expression",
            "#fff",
            "a/b",
            "1px 2px",
            "",
        ] {
            assert!(!unsafe_value(value.as_bytes()), "{value}");
        }
    }

    #[test]
    fn writes_declarations() {
        let css = push_declaration(push_declaration(Vec::new(), b"fill", b"red"), b"rx", b"4");
        assert_eq!(css, b"fill:red;rx:4;");
    }

    #[test]
    fn escapes_attributes() {
        assert_eq!(escape_attribute(b"a&<>\"b"), b"a&amp;&lt;&gt;&quot;b");
        assert_eq!(
            escape_attribute("x\u{1}\t\u{7f}\u{fffe}\u{ffff}\u{fffd}y".as_bytes()),
            "x\t\u{fffd}y".as_bytes()
        );
        assert_eq!(escape_attribute(b"\xef\xbf"), b"\xef\xbf");
    }

    #[test]
    fn keeps_class_bytes() {
        assert_eq!(class_list(b"  a b..c-d_e  "), b" a b c-d_e");
        assert_eq!(class_list("é !".as_bytes()), b"");
        assert_eq!(class_list(b"x"), b" x");
    }

    #[test]
    fn knows_the_allowed_properties() {
        assert!(is_shape_property(b"stroke-dashoffset") && !is_text_property(b"stroke-dashoffset"));
        assert!(is_shape_property(b"opacity") && is_text_property(b"opacity"));
        assert!(is_text_property(b"word-spacing") && !is_shape_property(b"color"));
        assert!(!is_shape_property(b"background") && !is_text_property(b"fil"));
    }

    #[test]
    fn folds_every_unicode_space_and_the_long_s() {
        for c in '\0'..=char::MAX {
            let mut buf = [0; 4];
            let text = c.encode_utf8(&mut buf).as_bytes();
            let folded = fold_value(text);
            let expected: &[u8] = if c.is_whitespace() && !c.is_ascii() {
                b" "
            } else if c == '\u{17f}' {
                b"s"
            } else {
                text
            };
            assert_eq!(folded, expected, "{c:?}");
        }
    }

    #[test]
    fn rejects_values() {
        assert!(reject_value(b""));
        assert!(reject_value("java\u{17f}cript:x".as_bytes()));
        assert!(reject_value("url\u{3000}(x)".as_bytes()));
        assert!(reject_value("a\u{1}".as_bytes()));
        assert!(reject_value("a\u{ffff}".as_bytes()));
        assert!(!reject_value("caf\u{e9}".as_bytes()));
        assert!(!reject_value(b"red"));
        assert!(has_invalid_xml(b"\x7f") && !has_invalid_xml(b"\t\n\r"));
        assert!(is_ascii(b"abc") && !is_ascii("\u{e9}".as_bytes()));
        assert!(!long_s_at(b"\xc5", 0) && unicode_space_len(b"\xe2\x80", 0) == 0);
    }
}
