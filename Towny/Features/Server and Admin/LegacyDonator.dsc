## Needs Donator List
LegacyDonator_Handler:
    type: world
    events:
        after player join permission:!poleis.suffix.legacydonator:
        - if <script.data_key[data.donors].contains[<player>]>:
            - wait 5s
            - stop if:<player.is_online.not>
            - permission add poleis.suffix.legacydonator
            - narrate "<server.flag[ServerName]> <&7>» <&b>You have been awarded the <&6>Legacy Donator <&b>Suffix."
            - narrate "<&b>Equip it with <&2>/suffix<&b>!"
    data:
        donors: []