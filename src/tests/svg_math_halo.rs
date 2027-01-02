use std::rc::Rc;

use crate::svg::builder::push_label_with;
use crate::text::label::layout_label;
use crate::text::math::{MathFn, MathMarkup, with_math};
use crate::util::hook::Hook;

fn resolver() -> Hook<MathFn> {
    Hook(Rc::new(|tex: &str, size: f64| {
        Some(MathMarkup::Svg {
            svg: format!("<path d=\"M{}\"/>", tex.len()),
            width: size,
            height: size,
        })
    }))
}

fn render(attrs: &str) -> String {
    with_math(Some(resolver()), || {
        let label = layout_label(Some("$$x$$"), false, 16.0, 4000.0, 0);
        let mut out = String::new();
        push_label_with(&mut out, &label, 0.0, 0.0, attrs, false);
        out
    })
}

#[test]
fn math_with_a_filled_attribute_has_no_halo() {
    assert!(!render(" fill=\"red\"").contains("<rect"));
}

#[test]
fn math_with_no_fill_gets_a_halo_rect() {
    assert!(render(" fill=\"none\" stroke=\"blue\"").contains("<rect"));
}
