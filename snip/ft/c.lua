return {
    s({
        name="include-guard", trig="guard", desc="Generate an include guard for headers."
    }, {
        t("#ifndef "), i(1, "HEAD"), t({"_H", ""}),
        t("#define "), rep(1), t({"_H", ""}),
        t({ "" }), i(0),
        t({ "", "", "", "#endif" })
    }),
}
