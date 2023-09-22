SidebarFormat:
  type: data
  debug: false
  ## Placeholder Info
  # <[player]> - Returns the player's PlayerTag, which can be used to parse PlaceholderAPI placeholders for the player.

  plot:
  - <&a><&l>Plot
  - <&color[#87CEEB]>Owner <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_currentplot_owner|<player>]>
  - <&color[#87CEEB]>Location <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_currentplot_xy|<player>]>
  - <&color[#87CEEB]>Members <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_currentplot_members_added|<player>]>
  - <&color[#87CEEB]>Trusted <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_currentplot_members_trusted|<player>]>
  - <&color[#87CEEB]>Can Build? <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_currentplot_can_build|<player>]>
  - <empty>
  personal:
  - <&a><&l>Personal
  - <&color[#87CEEB]>Plots <&color[#dcdcdc]><proc[sidebarcontrol_placeholders].context[plotsquared_plot_count|<player>]>/<proc[sidebarcontrol_placeholders].context[plotsquared_allowed_plot_count|<player>]>
  - <&7>/scoreboard


SidebarControl:
  debug: false
  type: procedure
  definitions: player
  script:
  - define output <list>
  - define output:|:<script[SidebarFormat].parsed_key[plot]>
  - define output:|:<script[SidebarFormat].parsed_key[personal]>
  - determine <[output]>

SidebarControl_Events:
  debug: false
  type: world
  events:
    on delta time secondly every:3:
    - sidebar title:<&color[#0de2e8]><&l>Poleis<&f><&l>MC values:<proc[SidebarControl].context[<player>]> players:<server.online_players.filter[has_flag[DisableScoreboard].not]> per_player
    on jobs command:
    - stop if:<player.exists.not>
    - stop if:<player.has_flag[DisableScoreboard]>
    - if <context.args.get[1].if_null[null].to_lowercase> == top:
      - flag <player> DisableScoreboard expire:10s

SidebarControl_Command:
  type: command
  debug: false
  name: scoreboard
  description: Enable or disable the scoreboard
  usage: /scoreboard <&lt>on|off|{toggle}<&gt>
  tab completions:
    1: on|off|toggle
  script:
  - choose <context.args.get[1].if_null[toggle]>:
    - case toggle:
      - if <player.has_flag[DisableScoreboard]>:
        - flag <player> DisableScoreboard:!
        - narrate "<&a>Enabled the scoreboard!"
        - sidebar title:<&color[#0de2e8]><&l>Poleis<&f><&l>MC values:<proc[SidebarControl].context[<player>]>
      - else:
        - flag <player> DisableScoreboard
        - narrate "<&c>Disabled the scoreboard!"
        - sidebar remove players:<player>
      - stop
    - case on:
      - flag <player> DisableScoreboard:!
      - narrate "<&a>Enabled the scoreboard!"
      - sidebar title:<&color[#0de2e8]><&l>Poleis<&f><&l>MC values:<proc[SidebarControl].context[<player>]>
    - case off:
      - flag <player> DisableScoreboard
      - narrate "<&c>Disabled the scoreboard!"
      - sidebar remove players:<player>

SidebarControl_Placeholders:
  type: procedure
  debug: false
  definitions: placeholder|player
  script:
  - stop if:<[placeholder].exists.not>
  - stop if:<[player].exists.not>
  - define value <placeholder[<[placeholder]>].player[<[player]>].if_null[error].parse_color.strip_color>
  - if <[value]> == <empty>:
      - define value Unknown
  - determine <[value]>