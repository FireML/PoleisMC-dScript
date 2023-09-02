SidebarFormat:
  type: data
  debug: false
  ## Placeholder Info
  # <[empire]> - Returns the name of the player's empire
  # <[settlement]> - Returns the name of the player's settlement
  # <[shortValue]> - Returns a short version of the player's balance
  # <[player]> - Returns the player's PlayerTag, which can be used to parse PlaceholderAPI placeholders for the player.

  empire:
  - <&a><&l>Empire
  - <&color[#87CEEB]>(<&color[#dcdcdc]><[empire]><&color[#81e600].if_null[error]>)
  - <&color[#87CEEB]>Bank <&6>☧ <&color[#dcdcdc]><placeholder[settlements_player_empire_balance].player[<[player]>].if_null[error]>
  - <&color[#87CEEB]>Rank <&color[#dcdcdc]><placeholder[settlements_player_info_empirerank].player[<[player]>].if_null[error]>
  - <empty>
  settlement:
  - <&a><&l><placeholder[settlements_player_settlement_state].player[<[player]>].if_null[error]>
  - <&color[#87CEEB]>(<&color[#dcdcdc]><[settlement]><&color[#87CEEB]>)
  - <&color[#87CEEB]>Bank <&6>☧ <&color[#dcdcdc]><placeholder[settlements_player_settlement_balance].player[<[player]>].if_null[error]>
  - <&color[#87CEEB]>Rank <&color[#dcdcdc]><placeholder[settlements_player_info_rank].player[<[player]>].if_null[error]>
  - <&color[#87CEEB]>Online <&color[#dcdcdc]><placeholder[settlements_player_settlement_resonlinecount].player[<[player]>].if_null[error]>/<placeholder[settlements_player_settlement_size].player[<[player]>].if_null[error]>
  - <empty>
  personal:
  - <&a><&l>Personal
  - <&color[#87CEEB]>Bal <&6>☧ <&color[#dcdcdc]><[shortValue]>
  - <&color[#87CEEB]>Chat <&color[#dcdcdc]><placeholder[settlements_player_info_activechannel].player[<[player]>]>
  - <&7>/scoreboard
  
SidebarControl:
  debug: false
  type: procedure
  definitions: player
  script:
  - define output <list>
  # If the player is in an empire, include the empire data
  - define empire <placeholder[settlements_player_info_empire].player[<[player]>]>
  - if <[empire].equals[none].not>:
    - define "output:|:<script[SidebarFormat].parsed_key[empire]>
  # If the player is in a settlement, include settlement data
  - define settlement <placeholder[settlements_player_info_settlement].player[<[player]>]>
  - if <[settlement].equals[none].not>:
    - define "output:|:<script[SidebarFormat].parsed_key[settlement]>
  - define balance <[player].money>
  - if <[balance]> > 1000:
    - define suffixes <list[k|M|B|T]>
    - define suffixIndex <[balance].round.length.sub[1].div[3].round_down.max[1]>
    - define shortValue <tern[<[suffixIndex].is_more_than[0]>].pass[<[balance].div[<element[1000].power[<[suffixIndex]>]>]>].fail[<[balance]>].round_down_to_precision[0.01]>
    - define shortValue <[shortValue].format_number[##0.00]><[suffixes].get[<[suffixIndex]>]>
  - else:
    - define shortValue <[balance].format_number[##0.00]>
  - define "output:|:<script[SidebarFormat].parsed_key[personal]>
  - determine <[output]>

SidebarControl_Events:
  debug: false
  type: world
  events:
    on delta time secondly every:3:
    - stop if:<server.plugins.parse[name].contains[Settlements].not>
    - sidebar title:<&color[#0de2e8]><&l>Poleis<&f><&l>MC values:<proc[SidebarControl].context[<player>]> players:<server.online_players.filter[has_flag[DisableScoreboard].not]> per_player
    on jobs command:
    - stop if:<server.plugins.parse[name].contains[Settlements].not>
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
  - if <server.plugins.parse[name].contains[Settlements].not>:
    - narrate "<&c>This command has been disabled."
    - narrate "<&c>Reason: <&e>Settlements Disabled"
    - stop
  - choose <context.args.get[1].if_null[toggle]>:
    - case toggle:
      - if <player.has_flag[DisableScoreboard]>:
        - flag <player> DisableScoreboard:!
        - narrate "<&a>Enabled the scoreboard!"
        - sidebar title:<proc[ServerName]> values:<proc[SidebarControl].context[<player>]>
      - else:
        - flag <player> DisableScoreboard
        - narrate "<&c>Disabled the scoreboard!"
        - sidebar remove players:<player>
      - stop
    - case on:
      - flag <player> DisableScoreboard:!
      - narrate "<&a>Enabled the scoreboard!"
      - sidebar title:<proc[ServerName]> values:<proc[SidebarControl].context[<player>]>
    - case off:
      - flag <player> DisableScoreboard
      - narrate "<&c>Disabled the scoreboard!"
      - sidebar remove players:<player>