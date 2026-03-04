return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft.c = { "clang-format" }
      opts.formatters_by_ft.cpp = { "clang-format" }

      opts.formatters["clang-format"] = {
        -- If you want to pick up `.clang-format` from project root instead of using inline style,
        -- uncomment the condition block below.
        -- condition = function(ctx)
        --   local root = vim.fn.getcwd()
        --   local clang_format_file = root .. "/.clang-format"
        --   if vim.fn.filereadable(clang_format_file) == 1 then
        --     return { prepend_args = { "--style=file" } }
        --   end
        -- end,

        prepend_args = {
          [[-style={
            UseTab: Never,
            AccessModifierOffset: 0,
            IndentWidth: 4,
            TabWidth: 4,
            IndentAccessModifiers: false,
            PackConstructorInitializers: Never,
            IndentGotoLabels: false,
            BreakBeforeBraces: Custom,
            BraceWrapping: {
                AfterClass: true,
                AfterControlStatement: Never,
                AfterEnum: false,
                AfterFunction: true,
                AfterNamespace: false,
                AfterObjCDeclaration: false,
                AfterStruct: false,
                AfterUnion: false,
                BeforeCatch: true,
                BeforeElse: false,
                BeforeWhile: false,
                IndentBraces: false
            },
            BitFieldColonSpacing: Both,
            IndentCaseLabels: true,
            SpaceBeforeParens: ControlStatements,
            SortIncludes: false,
            DerivePointerAlignment: false,
            PointerAlignment: Right,
            AlignConsecutiveMacros: true,
            AlignEscapedNewlines: LeftWithLastLine,
            AlignConsecutiveDeclarations: { Enabled: false, AcrossEmptyLines: false, AcrossComments: false, AlignFunctionDeclarations: false },
            AlignConsecutiveAssignments: { Enabled: true, AcrossEmptyLines: false, AcrossComments: false },
            AlignAfterOpenBracket: 'Align',
            AllowShortCaseExpressionOnASingleLine: true,
            AlignConsecutiveShortCaseStatements: {
                Enabled: true,
                AcrossEmptyLines: false,
                AcrossComments: true,
                AlignCaseColons: true, 
            },
            AllowShortEnumsOnASingleLine: false,
            AllowShortBlocksOnASingleLine: Never,
            AllowShortCaseLabelsOnASingleLine: true
        }]],
        },
      }

      return opts
    end,
  },
}
