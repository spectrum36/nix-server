$env.config.completions.external.completer = {|spans|
  let results = (carapace $spans.0 nushell ...$spans | from json)
  if ($results | is-empty) { null } else { $results }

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
