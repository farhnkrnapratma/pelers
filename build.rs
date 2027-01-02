const DIAGRAMS: [&str; 32] = [
    "agentflow",
    "architecture",
    "block",
    "c4",
    "class",
    "cynefin",
    "er",
    "eventmodeling",
    "flowchart",
    "gantt",
    "git",
    "info",
    "ishikawa",
    "journey",
    "kanban",
    "mindmap",
    "packet",
    "pie",
    "quadrant",
    "radar",
    "railroad",
    "requirement",
    "sankey",
    "sequence",
    "state",
    "timeline",
    "treemap",
    "treeview",
    "usecase",
    "venn",
    "wardley",
    "xychart",
];

fn main() {
    println!("cargo::rustc-check-cfg=cfg(pelers_partial)");
    if DIAGRAMS
        .iter()
        .any(|name| std::env::var_os(format!("CARGO_FEATURE_{}", name.to_uppercase())).is_none())
    {
        println!("cargo::rustc-cfg=pelers_partial");
    }
    #[cfg(feature = "napi")]
    napi_build::setup();
}
