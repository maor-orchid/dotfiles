-- Resolve a working dir to its GitHub repo name (owner/repo) from the origin
-- remote. Cached per session since remotes rarely change. Falls back to the
-- directory basename if there's no git remote.
local name_cache = {}
local function repo_name(dir)
  if name_cache[dir] then return name_cache[dir] end
  local url = vim.trim(vim.fn.system({ 'git', '-C', dir, 'remote', 'get-url', 'origin' }))
  local name
  if vim.v.shell_error == 0 and url ~= '' then
    name = url:gsub('%.git$', ''):match('[:/]([^/]+/[^/]+)$')
  end
  name = name or vim.fn.fnamemodify(dir, ':t')
  name_cache[dir] = name
  return name
end

-- Colored devicon representing a repo's leading programming language, as
-- detected by GitHub (`gh api .language`). Fetched asynchronously and cached on
-- disk so later sessions are instant and work offline. While unknown, a neutral
-- git icon is shown and upgraded in-place once the language is resolved.
local devicons = require('nvim-web-devicons')

-- GitHub language name (lowercased) -> vim filetype, for the cases where the
-- name doesn't already match a filetype devicons knows.
local lang_ft = {
  ['go template'] = 'go',
  ['shell'] = 'sh',
  ['c++'] = 'cpp',
  ['c#'] = 'cs',
  ['jupyter notebook'] = 'python',
  ['vim script'] = 'vim',
  ['makefile'] = 'make',
}

local function lang_icon(lang)
  if not lang or lang == '' or lang == 'null' then return nil end
  local ft = lang_ft[lang:lower()] or lang:lower()
  local glyph, hl = devicons.get_icon_by_filetype(ft, { default = false })
  if glyph then return { glyph, hl } end
  return nil
end

local git_icon = { devicons.get_icon('.gitignore', 'gitignore', { default = true }) }

-- disk cache: { ["owner/repo"] = "Language" }
local lang_cache_file = vim.fn.stdpath('cache') .. '/snacks_dash_langs.json'
local lang_cache = {}
do
  local fd = io.open(lang_cache_file, 'r')
  if fd then
    local ok, data = pcall(vim.json.decode, fd:read('*a'))
    if ok and type(data) == 'table' then lang_cache = data end
    fd:close()
  end
end

local icon_cache = {}      -- dir -> { glyph, hl }
local pending = {}         -- "owner/repo" -> true (fetch in flight)
local update_scheduled = false

local function schedule_update()
  if update_scheduled then return end
  update_scheduled = true
  vim.defer_fn(function()
    update_scheduled = false
    pcall(Snacks.dashboard.update)
  end, 100)
end

local function dev_icon(dir)
  if icon_cache[dir] then return icon_cache[dir] end
  local repo = repo_name(dir)

  -- known language (from disk cache) -> language icon
  local lang = lang_cache[repo]
  if lang ~= nil then
    icon_cache[dir] = lang_icon(lang) or git_icon
    return icon_cache[dir]
  end

  -- unknown: fetch async, show git icon for now
  if not pending[repo] then
    pending[repo] = true
    vim.system({ 'gh', 'api', 'repos/' .. repo, '--jq', '.language' }, { text = true }, function(res)
      vim.schedule(function()
        pending[repo] = nil
        local out = vim.trim(res.stdout or '')
        local lang_name = (res.code == 0 and out ~= '' and out ~= 'null') and out or false
        lang_cache[repo] = lang_name            -- cache result (false = no language)
        icon_cache[dir] = nil                   -- recompute on next render
        local fd = io.open(lang_cache_file, 'w')
        if fd then fd:write(vim.json.encode(lang_cache)); fd:close() end
        schedule_update()
      end)
    end)
  end
  return git_icon
end

-- Switch project: change cwd, re-render now (cold), then a single settle
-- re-render ~1.5s later when the new project's commands have cached (clean
-- output, no [Process exited 0]). Layout is fixed so this is a pure content swap.
local function switch_to(dir)
  vim.fn.chdir(dir)
  vim.schedule(function() Snacks.dashboard.update() end)
  vim.defer_fn(function() pcall(Snacks.dashboard.update) end, 1500)
end

-- Build a titled project list showing repo names (not paths) in pane 1.
local function project_list(opts)
  local list = {}
  for _, dir in ipairs(opts.dirs) do
    local di = dev_icon(dir)
    table.insert(list, {
      icon    = di[1],
      icon_hl = di[2],
      desc    = repo_name(dir),
      action  = function() switch_to(dir) end,
      autokey = true,
    })
  end
  list.title   = opts.title
  list.icon    = opts.icon
  list.pane    = 1
  list.indent  = 2
  list.padding = opts.padding or 1
  return list
end

-- Shell suffix: suppress empty output (no [Process exited 0]) and show a dim
-- fallback message instead.
local function fallback(msg)
  return ' 2>/dev/null | grep . || printf "  \\033[2m' .. msg .. '\\033[0m\\n"'
end

-- jq fragment formatting one PR row: "<color><glyph> #N title".
-- `cp` is the marker glyph codepoint; `color` an ANSI SGR code.
local function pr_row(color, cp)
  local g = vim.fn.nr2char(cp)
  return '"\\u001b[' .. color .. 'm' .. g .. ' #" + (.number|tostring) + "\\u001b[0m "'
    .. ' + (if .isDraft then "\\u001b[2m[draft]\\u001b[0m " else "" end) + (.title | .[0:45])'
end


return {
  enabled = true,
  -- Compact keymaps: only the ones that match the actual workflow.
  preset = {
    keys = {
      { icon = ' ', key = 'f', desc = 'Find File', action = function() Snacks.picker.files() end },
      { icon = ' ', key = 'r', desc = 'Recent',    action = function() Snacks.picker.smart() end },
      { icon = ' ', key = 'g', desc = 'Grep',      action = function() Snacks.picker.grep() end },
      { icon = ' ', key = 'e', desc = 'Explorer',  action = function() Snacks.picker.explorer() end },
      { icon = ' ', key = 'q', desc = 'Quit',      action = ':qa' },
    },
  },
  -- Render colored devicons for project items (which carry an icon_hl);
  -- everything else uses its plain icon with the default highlight.
  formats = {
    icon = function(item)
      if item.icon_hl then
        return { item.icon, width = 2, hl = item.icon_hl }
      end
      return { item.icon, width = 2, hl = 'icon' }
    end,
  },
  sections = {
    { section = 'header' },
    { icon = ' ', title = 'Keymaps', section = 'keys', indent = 2, padding = 1 },
    function()
      return project_list({
        title = 'Projects',
        icon  = ' ',
        dirs  = {
          '/Users/maor/work/helm',
          '/Users/maor/work/research/agentic-analysis-poc',
        },
      })
    end,
    function()
      local watched_repos = {
        'tzachar/conf',
        'langfuse/langfuse-k8s',
        'langchain-ai/langgraph',
      }
      local rel_time = [[(now - (.pushed_at | fromdateiso8601)) as $d | if $d < 3600 then (($d/60)|floor|tostring)+"m" elif $d < 86400 then (($d/3600)|floor|tostring)+"h" elif $d < 604800 then (($d/86400)|floor|tostring)+"d" elif $d < 2592000 then (($d/604800)|floor|tostring)+"w" else (($d/2592000)|floor|tostring)+"mo" end]]
      local cmd = 'for repo in '
        .. table.concat(watched_repos, ' ')
        .. ' ; do gh api repos/$repo --jq \'((.pushed_at|fromdateiso8601)|floor|tostring) + "\\t\\u001b[33m" + .full_name + "\\u001b[0m · " + ('
        .. rel_time
        .. ') + " ago"\' 2>/dev/null; done | sort -rn | cut -f2-'
      return {
        pane    = 1,
        section = 'terminal',
        icon    = ' ',
        title   = 'Repos',
        key     = 'S',
        action  = function()
          local user = vim.trim(vim.fn.system({ 'gh', 'api', 'user', '-q', '.login' }))
          if vim.v.shell_error == 0 and user ~= '' then
            vim.ui.open('https://github.com/' .. user .. '?tab=stars')
          end
        end,
        cmd     = cmd,
        height  = #watched_repos + 2,
        padding = { 1, 0 },
        ttl     = 30 * 60,
        indent  = 5,
      }
    end,
    function()
      return project_list({
        title   = 'Archived',
        icon    = ' ',
        padding = { 1, 0 },
        dirs    = {
          '/Users/maor/work/analysis-engine',
        },
      })
    end,
    { section = 'startup' },
    {
      pane    = 2,
      icon    = ' ',
      desc    = 'Browse Repo',
      padding = 1,
      key     = 'b',
      action  = function()
        vim.fn.jobstart({ 'gh', 'repo', 'view', '--web' }, { detach = true, cwd = vim.fn.getcwd() })
      end,
    },
    -- git-dependent sections (cwd embedded in cmd for per-project caching)
    function()
      local in_git = Snacks.git.get_root() ~= nil
      local cwd    = vim.fn.getcwd()
      local repo   = vim.fn.fnamemodify(cwd, ':t')
      local ttl    = 5 * 60
      local none   = fallback('✓ none')

      local cmds = {
        {
          icon    = ' ',
          title   = 'To Review · ' .. repo,
          cmd     = 'cd ' .. cwd .. ' && me=$(gh api user -q .login 2>/dev/null); ( '
            .. 'gh pr list --search "review-requested:@me" -L 10 --json number,title,isDraft 2>/dev/null; '
            .. 'gh pr list -L 30 --json number,title,isDraft,reviewRequests 2>/dev/null | jq -c --arg me "$me" \'[.[] | select(any(.reviewRequests[]?; .login==$me)) | {number,title,isDraft}]\' '
            .. ') | jq -s -r \'add | unique_by(.number) | .[0:3][] | ' .. pr_row('35', 0xF441) .. '\''
            .. none,
          height  = 4,
          padding = 0,
        },
        {
          icon    = ' ',
          title   = 'Submitted · ' .. repo,
          cmd     = 'cd ' .. cwd
            .. ' && gh pr list --author "@me" -L 3 --json title,number,isDraft --jq \'.[] | '
            .. pr_row('34', 0xF407) .. '\''
            .. none,
          key     = 'P',
          action  = function()
            vim.fn.jobstart('cd ' .. cwd .. ' && gh pr list --web', { detach = true })
          end,
          height  = 4,
          padding = 0,
        },
        {
          icon    = ' ',
          title   = 'Commits · ' .. repo,
          cmd     = 'git -c color.ui=always -C ' .. cwd
            .. [[ log -5 --format='%C(yellow)%h%Creset %C(green)%<(14,trunc)%an%Creset %C(white)%<(38,trunc)%s%Creset %C(dim)%cr%Creset']],
          height  = 7,
        },
        {
          icon    = '󰝔 ',
          title   = 'Changes · ' .. repo,
          cmd     = 'git -C ' .. cwd .. ' -c color.ui=always --no-pager diff --stat -B -M -C'
            .. fallback('✓ no changes'),
          height  = 9,
        },
      }

      return vim.tbl_map(function(item)
        return vim.tbl_extend('force', {
          pane    = 2,
          section = 'terminal',
          enabled = in_git,
          padding = { 0, 1 },
          ttl     = ttl,
          indent  = 3,
        }, item)
      end, cmds)
    end,
  },
}
