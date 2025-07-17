vim.lsp.config('basedpyright', {
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      analysis = {
        typeCheckingMode = 'recommended',
        diagnosticSeverityOverrides = {
          strictDictionaryInference = 'warning',
          reportMissingImports = 'error',
          reportUndefinedVariable = 'error',
          reportUnusedExpression = 'warning',
          reportCallIssue = 'error',
          reportIndexIssue = 'error',
          reportUnhashable = 'error',
          reportUnusedExcept = 'error',
          reportPossiblyUnboundVariable = 'error',
          reportDuplicateImport = 'error',
          reportUnusedImport = 'warning',
          reportUnusedVariable = 'warning',
          reportDeprecated = false,
          reportImplicitOverride = false,
          reportUnknownVariableType = false,
          reportOptionalMemberAccess = false,
          reportUnusedCallResult = false,
          reportAny = false,
          reportUninitializedInstanceVariable = false,
          reportExplicitAny = false,
          reportCallInDefaultInitializer = false,
        },
      },
    },
  },
})
