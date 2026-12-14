return {
    tex = {
        s("beg", {
            t("\\begin{"), i(1, "environment"), t("}"),
            i(0),
            t({ "", "\\end{" }), rep(1), t("}"),
        }),

        s("frac", {
            t("\\frac{"), i(1, "numerator"),
            t("}{"), i(2, "denominator"), t("}"),
        }),

        s("sum", {
            t("\\sum_{"), i(1, "i=1"),
            t("}^{"), i(2, "n"), t("} "),
            i(0),
        }),

        s("int", {
            t("\\int_{"), i(1, "a"),
            t("}^{"), i(2, "b"),
            t("} "), i(0), t("\\,dx"),
        }),

        s("eq", {
            t("\\begin{equation}"),
            t({ "", "\t" }), i(0),
            t({ "", "\\end{equation}" }),
        }),

        s("matr", {
            t("\\begin{bmatrix}"),
            t({ "", "\t" }), i(0),
            t({ "", "\\end{bmatrix}" }),
        }),

        s("align", {
            t("\\begin{align}"),
            t({ "", "\t" }), i(0),
            t({ "", "\\end{align}" }),
        }),

        s("inline", {
            t("$"), i(0), t("$"),
        }),

        s("display", {
            t("\\["),
            t({ "", "\t" }), i(0),
            t({ "", "\\]" }),
        }),

        s("text", {
            t("\\text{"), i(0), t("}"),
        }),

        s("item", {
            t("\\item "), i(0),
        }),

        s("section", {
            t("\\section{"), i(0, "Title"), t("}"),
        }),

        s("subsection", {
            t("\\subsection{"), i(0, "Title"), t("}"),
        }),
    },
}

