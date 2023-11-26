Voting_Handler:
    type: world
    debug: false
    data:
        voteparty: 300
        topVoterAnnouncement:
        - <&lc>ping<&rc>
        - <empty>
        - <&co>point_right<&co> Top voter rewards <&co>point_left<&co>
        - Top voter amounts are in<server.flag[previousmonth].exists.if_true[ for <server.flag[previousmonth].to_lowercase>].if_false[]>!
        - <empty>
        - <&lc>voter-list<&rc>
        - <empty>
        - Your reward is in your inventory!
        - <&gt> Thank you for voting!
        - *A minimum of 250 Votes is required to gain the reward*
    events:
        on votifier vote:
        - define service <context.service>
        - customevent id:vote context:[service=<context.service>]
        on custom event id:vote:
        - stop if:<player.exists.not>
        # Handle Vote
        - narrate "<proc[servername]> <&a>Thank you for voting on <context.service.if_null[TestVote]>!"
        - inject applyvote_task
        # Apply Cooldown - This is visual only and doesn't actually prevent votes
        - ~run votecooldown_task defmap:[__player=<player>;service=<context.service>]
        # Handle VoteParty
        - if <server.flag[voting.voteparty].if_null[0]> >= <script.data_key[data.voteparty]>:
            - foreach <server.flag[voting.votepartyusers].if_null[<list>]> as:target:
                - give to:<[target].inventory> voting_cache quantity:1
                - narrate "<proc[servername]> <&color[#87ceeb]>You have been awarded a <item[voting_cache].display.hover_item[<item[voting_cache]>]><&color[#87ceeb]>. Thank you for voting!" targets:<[target]>
            - narrate "<proc[servername]> <&color[#87ceeb]>Vote Party amount reached! Rewards have been given to all players who voted."
            - flag server voting.voteparty:0
            - flag server voting.votepartyusers:<list>
        # Run the post-vote event for other scripts to listen to
        - customevent id:post-vote

        on custom event id:monthChange:
        - define map <server.flag[voting.monthlyVotes].if_null[<map>]>
        - flag server voting.monthlyVotes:!
        - define topVoterList <map>
        - foreach <[map].keys> as:__player:
            - define value <[map].get[<player>]>
            - if <[value]> >= 250:
                - flag <player> votepoints:+:30
                - money give quantity:25000 players:<player>
                - execute as_server "crate give p RareCrate 2 <player.name>"
                - give to:<player.inventory> pt_spawnershard_3 quantity:2
                - narrate "<proc[servername]> <&color[#87ceeb]>Congrats on being a top voter for this month! You have been given your rewards."
                - define topVoterList <[topVoterList].include[<player>=<[value]>]>
        - if <[topVoterList].is_empty.not>:
            - define voterlist <proc[createvoterlist_proc].context[<[topVoterList]>]>
            - define message <script.data_key[data.topVoterAnnouncement].separated_by[<n>].parsed>
            - define message <[message].replace[{ping}].with[<discord_role[assistant,995362137339858944,995832362858459237].mention>]>
            - define message <[message].replace[{voter-list}].with[<[voterList]>]>
            - ~discordmessage id:Assistant channel:1175681475883053106 <[message]>

        on custom event id:post-vote:
        # Vote Party Announcement
        - if <server.flag[voting.voteparty].if_null[0].mod[10]> == 0:
          - announce "<proc[servername]> <&f>Vote Party in <&6><script.data_key[data.voteparty].sub[<server.flag[voting.voteparty].if_null[0]>]> <&f>votes!"
        # Voter Title
        - if <util.random_chance[0.01]> && <player.exists> && <player.has_permission[poleis.title.voter].not>:
            - permission add poleis.title.voter
            - narrate "<proc[ServerName]> <&color[#87CEEB]>You have been awarded the <&gradient[from=#0ea4da;to=#6ec8e8]>Voter <&color[#87CEEB]>Title!" if:<player.is_online>
            - narrate "<&color[#87CEEB]>Equip it with <&f>/prefix -<&gt> Titles<&color[#87CEEB]>!" if:<player.is_online>

ApplyVote_Task:
    type: task
    debug: false
    script:
    - stop if:<player.exists.not>
    # Total Tracker
    - flag server voting.allVotes.global:++
    - flag server voting.allVotes.<player>:++
    # Monthly Tracker
    - flag server voting.monthlyVotes.<player>:++
    # Apply Points
    - flag <player> votePoints:++
    # Handle Vote Party
    - flag server voting.voteparty:++
    - flag server voting.votepartyusers:->:<player> if:<server.flag[voting.votepartyusers].if_null[<list>].contains[<player>].not>

VoteCooldown_Task:
    type: task
    debug: false
    definitions: __player|service
    script:
    - stop if:<player.exists.not>
    - stop if:<[service].exists.not>
    - define time <util.time_now>
    - define hour <[time].add[1h].hour>
    - define nextDay <[time].add[24h].start_of_day>
    # Cooldown Handler
    - choose <[service]>:
        - case TopG.org:
            # 12:00 UTC and 00:00 UTC
            - if <[hour]> > 12:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay]>
            - else:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay].sub[12h]>
        ## These four all reset at the same time
        - case PlanetMinecraft.com Minecraft-MP.com TopMinecraftServers Servers-Minecraft:
            # 05:00 UTC
            - if <[hour]> > 5:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay].add[5h]>
            - else:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay].sub[17h]>
        - case MCSL:
            # 23:00 UTC
            - if <[hour]> > 23:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay].add[23h]>
            - else:
                - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay].sub[1h]>
        ## These three all reset at the same time
        ## Best Minecraft Servers, MinecraftList, and Minecraft.Buzz all unknown, so we defaulted to midnight
        - case Minecraft.Buzz MinecraftServers.org <element[Best Minecraft Servers]> MinecraftList:
            - flag <player> voteCooldown_<[service].escaped> expire:<[nextDay]>
        ## Warn console if a site is incorrect
        - default:
            - announce to_console "<&c>Invalid vote site received: <[service]>. Potential misconfig?"

CreateVoterList_Proc:
    type: procedure
    debug: false
    definitions: map
    script:
    - determine <empty> if:<[map].exists.not>
    - foreach <[map].keys> as:__player:
        - define value <[map].get[<player>]>
        - define returnString "<[returnString].if_null[]><&gt> <player.name><&co> <[value]> Votes<n>"
    - determine <[returnString].before_last[<n>]>

GetTop5Voter_Proc:
    type: procedure
    debug: false
    script:
    - define map <server.flag[voting.monthlyVotes].if_null[<map>]>
    - if <[map].exists.not> || <[map].is_empty>:
        - determine N/A
    - define return <empty>
    - repeat 5:
        - define player <[map].sort_by_value.reverse.keys.get[<[value]>].if_null[]>
        - if <[player].exists.not> || <[player]> == <empty>:
            - define return "<[return]><&f>#<[value]> N/A<n>"
            - repeat next
        - define __player <[player]>
        - define amount <[map].get[<[player]>]>
        - define return "<[return]><&f>#<[value]> <&f><player.name><&co> <[amount]><n>"
    - determine <[return].before_last[<n>]>
