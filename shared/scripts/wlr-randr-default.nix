{
  writeShellApplication,
  wlr-randr,
  jq,
}:

writeShellApplication {
  name = "wlr-randr-default";

  runtimeInputs = [
    wlr-randr
    jq
  ];

  text = ''
    default_display="$(wlr-randr --json | jq -r '[.[] | select (.enabled == true)][0] | .name')"

    wlr-randr --output "$default_display" "$@"
  '';
}
