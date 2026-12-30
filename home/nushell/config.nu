let carapace_completer = {|spans| 
  carapace $spans.0 nushell ...$spans | from json
  }

let fish_completer = {|place|
    fish --command $"complete '--do-complete=($place.command | str replace --all "'" "\\'" | str join ' ')'"
      | from tsv --flexible --noheaders
      | rename value description
      | update value {|row|
        let value = $row.value
        let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $value}
      if ($need_quote and ($value | path exists)) {
        let expanded_path = if ($value starts-with '~') {$value | path expand --no-symlink} else {$value}
        $'"($expanded_path | str replace --all "\"" "\\\"")"'
        } else {$value}
      }
}]}
  ")"}

  $env.config = {
    show_banner: false
    completions: {
      case_sensitive: false
      quick: true
      partial: true
      algorithm: "fuzzy"
      external: {
        enable: true
        max_results: 100
        completer: $fish_completer

      }
    }
  }

  $env.PATH = (
    $env.PATH | 
    split row (char esep ) |
    prepend /home/spec/.apps |
    append /usr/bin/env
  )
