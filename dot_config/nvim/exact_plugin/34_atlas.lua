-- GitHub auth is handled by the gh CLI (`gh auth login`), no token needed here.
require("atlas").setup({
  providers = {
    github = {},
  },
  pulls = {
    git_transport = "ssh",
    github = {
      views = {
        { name = "Authored",  key = "1", search = "is:pr is:open author:@me archived:false sort:updated-desc" },
        { name = "Reviewing", key = "2", search = "is:pr is:open review-requested:@me archived:false" },
        { name = "Assigned",  key = "3", search = "is:pr is:open assignee:@me archived:false" },
      },
    },
  },
  issues = {
    github = {
      views = {
        { name = "Assigned", key = "1", search = "is:open assignee:@me archived:false" },
        { name = "Created",  key = "2", search = "is:open author:@me archived:false" },
        { name = "Mentions", key = "3", search = "is:open mentions:@me archived:false" },
      },
    },
  },
})

local wk = require("which-key")
wk.add({
  -- Current repository
  { "<leader>ghi", "<cmd>Atlas browse . issues<CR>",           desc = "GitHub Issues" },
  { "<leader>ghp", "<cmd>Atlas browse . pulls<CR>",            desc = "GitHub Pull Requests" },
  { "<leader>ghb", "<cmd>Atlas browse .<CR>",                  desc = "GitHub browse repository" },
  { "<leader>ghs", "<cmd>Atlas search .<CR>",                  desc = "GitHub search repository" },

  -- Mine, across repositories
  { "<leader>ghm", "<cmd>Atlas pulls github<CR>",              desc = "GitHub my Pull Requests" },
  { "<leader>ghM", "<cmd>Atlas issues github<CR>",             desc = "GitHub my Issues" },

  -- Current branch
  { "<leader>gho", "<cmd>Atlas open .<CR>",                    desc = "GitHub open PR of branch" },
  { "<leader>ghR", "<cmd>Atlas review .<CR>",                  desc = "GitHub review PR of branch" },
  { "<leader>ghl", "<cmd>Atlas pipelines .<CR>",               desc = "GitHub pipelines of branch" },

  -- Actions
  { "<leader>ghr", "<cmd>Atlas review<CR>",                    desc = "GitHub review Pull Request" },
  { "<leader>ghc", "<cmd>Atlas create pr<CR>",                 desc = "GitHub create Pull Request" },
  { "<leader>ghC", "<cmd>Atlas create issue github<CR>",       desc = "GitHub create Issue" },
  { "<leader>gha", "<cmd>Atlas<CR>",                           desc = "GitHub all commands" },
})
