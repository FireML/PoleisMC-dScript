DateFormats_Data:
    type: data
    debug: false
    formats:
    - dd/MM/yyyy
    - yyyy/MM/dd
    - MM/dd/yyyy

GetTime:
    type: procedure
    debug: false
    definitions: time|__player
    script:
    - if <[time].exists.not> || <player.exists.not>:
        - determine "Invalid"
    - determine <[time].to_zone[<placeholder[geolocation_timezone].player[<player>]>]>

GetFormattedTime:
    type: procedure
    debug: false
    definitions: time|__player|format
    script:
    - if <[time].exists.not> || <player.exists.not> || <[format].exists.not>:
        - determine "Invalid"
    - determine <[time].to_zone[<placeholder[geolocation_timezone].player[<player>]>].format[<[format]>]>

DateFormat_Proc:
    type: procedure
    debug: false
    definitions: __player
    script:
    - if <player.exists.not>:
        - determine invalid
    - define format <player.flag[time.dateformat].if_null[dd/MM/yyyy]>
    - if <script[DateFormats_Data].data_key[formats].contains[<[format]>].not>:
        - determine dd/mm/yyyy
    - determine <[format]>

DateFormat_Command:
    type: command
    debug: false
    name: dateformat
    description: Change your date format
    usage: /dateformat
    tab completions:
      1: <script[DateFormats_Data].data_key[formats]>
    permission: poleis.user.time
    script:
    - define format <context.args.get[1].if_null[null]>
    - define formats <script[DateFormats_Data].data_key[formats]>
    - if <[formats].contains[<[format]>]>:
        - bungee <bungee.list_servers>:
            - flag <player> time.dateformat:<[formats].get[<[formats].find[<[format]>]>]> if:<player.exists>
        - narrate "<proc[ServerName]> <&color[#87ceeb]>Successfully set your date format to <&6><[format].to_uppercase>"
    - else:
        - narrate "<proc[ServerName]> <&c>Invalid Date Format Specified."