use std::rc::Rc;

use crate::api::{ParseOptions, parse_with, render_with};
use crate::svg::root::RenderOptions;
use crate::text::math::{MathFn, MathMarkup};
use crate::util::hook::Hook;

#[test]
fn class_cardinality_with_math_is_typeset() {
    let source = "classDiagram\n  A \"$$1$$\" --> \"*\" B";
    let parsed = parse_with(source, &ParseOptions::default()).unwrap();
    let math: Rc<MathFn> = Rc::new(|tex: &str, size: f64| {
        Some(MathMarkup::Svg {
            svg: format!("<path d=\"M{}\"/>", tex.len()),
            width: size,
            height: size,
        })
    });
    let options = RenderOptions {
        math: Some(Hook(math)),
        ..RenderOptions::default()
    };
    let svg = render_with(&parsed, &options).unwrap().svg;
    assert!(svg.contains("pelers-cardinality"));
    assert!(svg.contains("<path d=\"M1\"/>"));
}
