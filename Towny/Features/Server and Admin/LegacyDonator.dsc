LegacyDonator_Handler:
    type: world
    debug: false
    events:
        after player join permission:!poleis.suffix.legacydonator:
        - if <server.flag[LegacyDonators].if_null[<list>].contains[<player.uuid>]>:
            - wait 5s
            - stop if:<player.is_online.not>
            - permission add poleis.suffix.legacydonator
            - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>You have been awarded the <&f>Legacy Donator <&color[#87CEEB]>Suffix. (<&a>✵<&color[#87CEEB]>)"
            - narrate "<&color[#87CEEB]>Equip it with <&f>/suffix<&color[#87CEEB]>!"
        on server prestart:
        - ~fileread path:data/donors.yml save:read
        - define yaml <entry[read].data.utf8_decode.parse_yaml>
        - flag server LegacyDonators:<[yaml].get[donors]>
        on script reload:
        - ~fileread path:data/donors.yml save:read
        - define yaml <entry[read].data.utf8_decode.parse_yaml>
        - announce to_console <[yaml]>
        - flag server LegacyDonators:<[yaml].get[donors]>