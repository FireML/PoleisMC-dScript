MuteChat_Command:
    type: command
    debug: false
    name: mutechat
    description: Completely disables chat until toggled again
    usage: /mutechat
    permission: poleis.staff.mutechat
    script:
    - if <server.has_flag[chatmanager.muted]>:
        - bungee <bungee.list_servers>:
            - flag server chatmanager.muted:!
            - announce "<&nl><proc[servername]> <&color[#87ceeb]>Chat has been unmuted.<&nl>"
    - else:
        - bungee <bungee.list_servers>:
            - flag server chatmanager.muted
            - announce "<&nl><proc[servername]> <&color[#87ceeb]>Chat has been muted.<&nl>"