let context = #{};

if switch_enabled("debug-answers") {
    log(Info, `${archetect::archetype::description()} Answers:`);
    display(as_yaml(ANSWERS));
}

context += prompt("Project Prefix:", "prefix-name", #{
    placeholder: "Example",
    cases: [
        CasedIdentityCasedValue(PROGRAMMING_CASES),
        FixedKeyCasedValue("prefix-title", TitleCase),
    ],
});

let suffix_options = ANSWERS.suffix_options;
let suffix_default = ANSWERS.suffix_default;

if suffix_options != () && type_of(suffix_options) == "array" {
    context += prompt("Project Suffix:", "suffix-name", #{
        help: "Project Type Qualifier",
        defaults_with: suffix_default,
        type: Select(suffix_options),
        cases: [
            CasedIdentityCasedValue(PROGRAMMING_CASES),
            FixedKeyCasedValue("suffix-title", TitleCase),
        ],
    });
} else {
    context += prompt("Project Suffix:", "suffix-name", #{
        help: "Project Type Qualifier",
        defaults_with: suffix_default,
        cases: [
            CasedIdentityCasedValue(PROGRAMMING_CASES),
            FixedKeyCasedValue("suffix-title", TitleCase),
        ],
    });
}

context += set("project-name", render("{{ prefix-name }}-{{ suffix-name }}", context), #{
    cases: [
        CasedIdentityCasedValue(PROGRAMMING_CASES),
        FixedKeyCasedValue("project-title", TitleCase),
    ],
});

if switch_enabled("debug-context") {
    log(Info, `${archetect::archetype::description()} Answers:`);
    display(as_yaml(context));
}

context
