return {
  {
    -- don't select the autocomplete first suggestion by pressing enter
    -- ctrl-y to select, ctrl-n/-p for next or previous suggestion
    "saghen/blink.cmp",
    optional = true,
    opts = {
      completion = {
        list = {
          selection = {
            preselect = false,
          },
        },
      },
    },
  },
}
