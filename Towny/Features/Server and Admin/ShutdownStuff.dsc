Restart_Command:
    type: command
    debug: false
    name: stop
    description: Stops the server
    usage: /stop timer
    tab completions:
      1: timer|vote
    aliases:
    - restart
    permission: poleis.admin.stop
    script:
    - if <server.has_flag[norestart]>:
        - narrate "<proc[ServerName]> <&c>A restart is scheduled."
        - stop
    - choose <context.args.get[1].if_null[null]>:
        - case timer:
            - flag server norestart
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server is restarting in 1 Minute"
            - wait 55s
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Seconds"
            - wait 1s
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 4 Seconds"
            - wait 1s
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 3 Seconds"
            - wait 1s
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 2 Seconds"
            - wait 1s
            - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Seconds"
            - wait 1s
            - run shutdown_handler def.auto:false
        - case vote:
            - if <server.has_flag[restart]>:
                - narrate "<proc[servername]> <&c>A vote is active!"
                - stop
            - flag server restart.votes:<list>
            - flag server restart.required:<server.online_players.size.div[3].mul[2].round_down>
            - announce "<proc[servername]> <&6><player.name> <&color[#87ceeb]>would like to restart the server.<&nl>Please let us know if this is okay by using <&6><element[/restartvote].on_click[/restartvote].on_hover[<&6>/restartvote]><&color[#87ceeb]>! (<server.flag[restart.required]> Votes Needed.)"
            - waituntil <server.flag[restart.votes].size> >= <server.flag[restart.required]> max:120
            - if <server.flag[restart.votes].size> >= <server.flag[restart.required]>:
                - announce "<proc[servername]> <&color[#87ceeb]>The players have decided! The server will now restart."
                - flag server restart:!
                - execute as_server "restart timer"
            - else:
                - announce "<proc[servername]> <&color[#87ceeb]>The players have decided! The server will not be restarting."
                - flag server restart:!
        - default:
            - run shutdown_handler def.auto:false

RestartVote_Command:
    type: command
    debug: false
    name: restartvote
    description: Vote on a restart!
    usage: /restartvote
    script:
    - if <server.has_flag[restart].not>:
        - narrate "<proc[servername]> <&c>There is currently no restart vote active!"
        - stop
    - if <server.flag[restart.votes].contains[<player>]>:
        - narrate "<proc[servername]> <&c>You have already voted!"
        - stop
    - flag server restart.votes:->:<player>
    - narrate "<proc[servername]> <&color[#87ceeb]>Thank you for voting!"

ShutDownRedirect_Handler:
    type: world
    debug: false
    events:
        after server start:
        - flag server norestart:!
        - wait 10s
        - define players <server.flag[ReturnPlayers]>
        - bungee hub:
            - foreach <[players]> as:player:
                - adjust <[player]> send_to:towny if:<[player].is_online>
        - flag server ReturnPlayers:!
        - wait 3s
        - if <server.has_flag[startEMF]>:
            - flag server startEMF:!
            - if <server.online_players.size> >= 5:
                - execute as_server "emf admin competition start 600"

DailyRestart_Handler:
    type: world
    debug: false
    events:
        on system time 05:30:
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 30 Minutes"
        - wait 25m
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Minutes"
        - wait 4m
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Minute"
        - wait 55s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 4 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 3 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 2 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Seconds"
        - wait 1s
        - run shutdown_handler def.auto:true

Shutdown_Handler:
    type: task
    debug: false
    definitions: auto
    script:
    - if <[auto].exists.not> || <[auto].is_boolean.not>:
        - define auto false
    - define players <server.online_players>
    - flag server ReturnPlayers:<[players]>
    - announce "<proc[ServerName]> <&c>The Towny Server is restarting"
    - wait 1t
    - flag server norestart:!
    - adjust <[players]> send_to:hub
    - if <[auto]>:
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&gt> Towny Server Offline - Automatic Restart"
        - flag server startEMF
    - else:
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&gt> Towny Server Offline"
    - customevent id:serverShutdown
    - wait 5t
    - if <server.has_flag[bungeeRestart]>:
        - bungeeexecute "end The proxy server is restarting. You should be able to rejoin after a few seconds!"
        - flag server bungeeRestart:!
    - adjust server shutdown