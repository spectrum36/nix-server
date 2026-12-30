$env.config.completions.external.completer = {|spans|
  let results = (carapace $spans.0 nushell ...$spans | from json)
  if ($results | is-empty) { null } else { $results }
}

$env.config.use_ansi_coloring = true

$env.config.color_config.shape_internalcall = "cyan_bold"
$env.config.color_config.shape_external_resolved = "green_bold"
$env.config.color_config.shape_external = "red"


$env.config.hinter.closure = {|ctx|
    let token = ($ctx.line | str substring ..<$ctx.pos | split row -r '\s+' | last)
    let hit = (ls $ctx.cwd | get name | path basename | where ($it | str starts-with $token) | sort | get -o 0)
    if ($token | is-empty) or ($hit == null) { null } else { $hit | str substring ($token | str length).. }
}


$env.config = {
  show_banner: false
  completions: {
    case_sensitive: false
    quick: true
    partial: true
    algorithm: "fuzzy"
    sort: "smart"
    external: {
      enable: true
      max_results: 100
    }
  }
}

$env.PATH = (
  $env.PATH | 
  split row (char esep ) |
  prepend /home/spec/.apps |
  append /usr/bin/env
)
