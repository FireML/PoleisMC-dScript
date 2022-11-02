AR_SidebarControl:
  debug: false
  type: procedure
  definitions: player
  script:
  - define output <list[]>
  # If the player is in an empire, include the empire data
  - define empire <placeholder[settlements_player_info_empire].player[<[player]>]>
  - if <[empire].equals[none].not>:
    - define "output:->:<&color[#d573e6]><&l>- Empire -"
    - define output:->:<&color[#81e600]>(<&e><[empire]><&color[#81e600].if_null[error]>)
    - define "output:->:<&color[#81e600]>Rank: <&e><placeholder[settlements_player_info_empirerank].player[<[player]>].if_null[error]>"
    - define "output:->:<&color[#81e600]>Bank: <&b>₲<&e><placeholder[settlements_player_empire_balance].player[<[player]>].if_null[error]>"
    - define output:->:<empty>
  # If the player is in a settlement, include settlement data
  - define settlement <placeholder[settlements_player_info_settlement].player[<[player]>]>
  - if <[settlement].equals[none].not>:
    - define "output:->:<&color[#d573e6]><&l>- Settlement -"
    - define output:->:<&color[#81e600]><placeholder[settlements_player_settlement_state].player[<[player]>].if_null[error]>
    - define output:->:<&color[#81e600]>(<&e><[settlement]><&color[#81e600]>)
    - define "output:->:<&color[#81e600]>Rank: <&e><placeholder[settlements_player_info_rank].player[<[player]>].if_null[error]>"
    - define "output:->:<&color[#81e600]>Bank: <&b>₲<&e><placeholder[settlements_player_settlement_balance].player[<[player]>].if_null[error]>"
    - define "output:->:<&color[#81e600]>Online: <&e><placeholder[settlements_player_settlement_resonlinecount].player[<[player]>].if_null[error]>/<placeholder[settlements_player_settlement_size].player[<[player]>].if_null[error]>"
    - define output:->:<empty>
  - define "output:->:<&color[#d573e6]><&l>- Personal -"
  - define balance <[player].money>
  - if <[balance]> > 1000:
    - define suffixes <list[k|m|b|t]>
    - define suffixIndex <[balance].round.length.sub[1].div[3].round_down.max[1]>
    - define shortValue <tern[<[suffixIndex].is_more_than[0]>].pass[<[balance].div[<element[1000].power[<[suffixIndex]>]>]>].fail[<[balance]>].round_down_to_precision[0.01]>
    - define shortValue <[shortValue].format_number[##0.00]><[suffixes].get[<[suffixIndex]>]>
  - else:
    - define shortValue <[balance].format_number[##0.00]>
  - define "output:->:<&color[#81e600]>Bal: <&b>₲<&e><[shortValue]>"
  - foreach <[output]> as:line:
    - if <[loop_index]> == 1:
      - define output[1]:<&chr[00A7]><&chr[<[loop_index].add[96].utf8_encode>]><&color[#b3e673]>┌<&sp><[line]>
    - else if <[loop_index]> == <[output].size>:
      - define output[<[loop_index]>]:<&chr[00A7]><&chr[<[loop_index].add[96].utf8_encode>]><&color[#b3e673]>└<&sp><[line]>
    - else if <[line]> == <empty>:
      - define output[<[loop_index]>]:<&chr[00A7]><&chr[<[loop_index].add[96].utf8_encode>]><&color[#b3e673]>│
    - else:
      - define output[<[loop_index]>]:<&chr[00A7]><&chr[<[loop_index].add[96].utf8_encode>]><&color[#b3e673]>├<&sp><[line]>
  #- define "output:->:<&7>  /scoreboard"
  #- narrate <[output]> targets:<server.match_player[MiniMuleNZ]>
  - determine <[output]>

AR_SidebarControl_Events:
  debug: false
  type: world
  events:
    on delta time secondly every:5:
    - sidebar title:<server.flag[ServerName]> values:<proc[AR_SidebarControl].context[<player>]> players:<server.online_players.filter[has_flag[DisableScoreboard].not]> per_player
    on jobs command:
    - stop if:<player.has_flag[DisableScoreboard]>
    - if <context.args.get[1].if_null[].to_lowercase> == top:
      - flag <player> DisableScoreboard expire:10s

AR_SidebarControl_Command:
  type: command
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
        - narrate "<&e>Enabled <&7>the scoreboard!"
        - sidebar title:<server.flag[ServerName]> values:<proc[AR_SidebarControl].context[<player>]>
      - else:
        - flag <player> DisableScoreboard
        - narrate "<&c>Disabled <&7>the scoreboard!"
        - sidebar remove players:<player>
      - stop
    - case on:
      - flag <player> DisableScoreboard:!
      - narrate "<&e>Enabled <&7>the scoreboard!"
      - sidebar title:<server.flag[ServerName]> values:<proc[AR_SidebarControl].context[<player>]>
    - case off:
      - flag <player> DisableScoreboard
      - narrate "<&c>Disabled <&7>the scoreboard!"
      - sidebar remove players:<player>