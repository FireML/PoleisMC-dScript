Voting_Command:
    type: command
    debug: false
    name: voting
    description: Manages player voting
    usage: /voting testvote/addpoints/removepoints/setpoints/reload [player] [points] [-s]
    tab completions:
      1: testvote|addpoints|removepoints|setpoints|reload
      2: <server.online_players.parse[name]>
    permission: poleis.admin.voting
    script:
    - stop if:<player.exists.not>
    - define target <server.match_offline_player[<context.args.get[2]>].if_null[<player>]>
    - define silent <context.args.get[4].if_null[].equals[-s]>
    - choose <context.args.first.if_null[]>:
        - case reload:
            - narrate "<proc[servername]> <&a>Reloading Voting - This will reload all Denizen Scripts"
            - reload
        - case testvote:
            - narrate "<proc[servername]> <&a>Sending a test vote for <[target].name>"
            - define __player <[target]>
            - customevent id:vote
        - case addpoints:
            - define points <context.args.get[3].if_null[]>
            - if <[points].equals[]>:
                - narrate "<proc[servername]> <&c>Invalid Points Specified"
                - stop
            - flag <[target]> votepoints:+:<[points]>
            - if <[target].flag[votepoints].if_null[0]> < 0:
                - flag <[target]> votepoints:0
            - narrate "<proc[servername]> <&a>Given <[target].name> <[points]> vote points"
            - narrate "<proc[servername]> <&a>You have been given <[points]> vote points" targets:<[target]> if:<[silent].not>
        - case removepoints:
            - define points <context.args.get[3].if_null[]>
            - if <[points].equals[]>:
                - narrate "<proc[servername]> <&c>Invalid Points Specified"
                - stop
            - flag <[target]> votepoints:-:<[points]>
            - if <[target].flag[votepoints].if_null[0]> < 0:
                - flag <[target]> votepoints:0
            - narrate "<proc[servername]> <&a>Removed <[points]> vote points from <[target].name>"
            - narrate "<proc[servername]> <&a>You have had <[points]> vote points taken away" targets:<[target]> if:<[silent].not>
        - case setpoints:
            - define points <context.args.get[3].if_null[]>
            - if <[points].equals[]>:
                - narrate "<proc[servername]> <&c>Invalid Points Specified"
                - stop
            - flag <[target]> votepoints:<[points]>
            - if <[target].flag[votepoints].if_null[0]> < 0:
                - flag <[target]> votepoints:0
            - narrate "<proc[servername]> <&a>Set <[target].name>'s vote points to <[points]>"
            - narrate "<proc[servername]> <&a>Your vote points have been set to <[points]>" targets:<[target]> if:<[silent].not>
        - default:
            - narrate "/voting testvote/addpoints/removepoints/setpoints" format:usage_format

Vote_Command:
    type: command
    debug: false
    name: vote
    description: Interact with our voting system!
    usage: /vote shop/gui/party/points/total/servertotal
    tab completions:
      1: shop|gui|party|points|total|servertotal
      2: <server.online_players.parse[name]>
    permission: poleis.user.vote
    script:
    - if <context.args.get[2].exists>:
        - define target <server.match_offline_player[<context.args.get[2]>]>
    - choose <context.args.first.if_null[]>:
        - case shop:
            - inventory open destination:VoteShop_GUI
        - case party:
            - narrate "<proc[servername]> <&a><server.flag[voting.voteparty].if_null[0]><&7>/<&c><script[Voting_Handler].data_key[data.voteparty]> <&color[#87ceeb]>Votes. <&6><script[Voting_Handler].data_key[data.voteparty].sub[<server.flag[voting.voteparty].if_null[0]>]> <&color[#87ceeb]>more votes required!"
        - case points:
            - if <[target].exists>:
                - narrate "<proc[servername]> <&a><[target].name> has <&6><[target].flag[votepoints].if_null[0]> <&a>Vote Points!"
            - else:
                - narrate "<proc[servername]> <&a>You have <&6><player.flag[votepoints].if_null[0]> <&a>Vote Points!"
        - case total:
            - if <[target].exists>:
                - narrate "<proc[servername]> <&a><[target].name>'s vote total is <&6><server.flag[voting.allVotes.<[target]>].if_null[0]><&a>!"
            - else:
                - narrate "<proc[servername]> <&a>Your vote total is <&6><server.flag[voting.allVotes.<player>].if_null[0]><&a>!"
        - case servertotal:
            - narrate "<proc[servername]> <&a>The server vote total is <&6><server.flag[voting.allVotes.global].if_null[0]><&a>!"
        - default:
            - inventory open destination:Vote_GUI
