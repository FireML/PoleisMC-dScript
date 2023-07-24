## Toggle Command
## Written by FireML (14/03/2023)

Toggle_Data:
    type: data
    debug: false
    features:
        vanish:
            command: cmi vanish
            permission: cmi.command.vanish
        inventoryfilter:
            command: inventoryfilter
            permission: poleis.jobperk.archaeologist.1
        filter:
            command: inventoryfilter
            permission: poleis.jobperk.archaeologist.1
        refill:
            command: refill
            permission: poleis.jobperk.architect.3
        greenthumb:
            command: greenthumb
            permission: poleis.jobperk.farmer.1
        ironskin:
            command: ironskin
            permission: poleis.jobperk.agesander.3
        item_pickup:
            command: itempickup
            permission: poleis.jobperk.miner.3
        shulker_defense:
            command: shulkerdefense
            permission: poleis.jobperk.voidkhaos.2
        auto_sleep:
            command: sleep auto
            permission: poleis.jobperk.chemist.3
        breathe:
            command: breathe
            permission: poleis.jobperk.seafarer.3
        nightvision:
            command: nightvision
            permission: poleis.user.nightvision
        sturdy:
            command: sturdy
            permission: poleis.jobperk.blacksmith.3
        piglinstealth:
            command: piglinstealth
            permission: poleis.jobperk.agesander.2
        stealth:
            command: piglinstealth
            permission: poleis.jobperk.agesander.2
        chestsort:
            command: chestsort toggle
            permission: chestsort.automatic
        jobsautojoin:
            command: jobs autojoin
            permission: jobs.command.autojoin
        socialspy:
            command: sa socialspy
            permission: settlements.admin.socialspy
        messagespy:
            command: cmi options chatspy toggle
            permission: cmi.command.options.chatspy
        commandspy:
            command: cmi options cmdspy toggle
            permission: cmi.command.options.cmdspy
        signspy:
            command: cmi options signspy toggle
            permission: cmi.command.options.signspy
        announcements:
            command: announcement
            permission: poleis.user.announce
        kitunpack:
            command: kit unpack
            permission: <empty>
        shulkerunpack:
            command: shulkerunpack
            permission: poleis.user.shulkerunpack
        buriedtreasure:
            command: toggletreasure
            permission: <empty>
        autosmelt:
            command: autosmelt
            permission: <empty>
        msg:
            command: cmi options acceptingpm toggle
            permission: cmi.command.options.acceptingpm
        tpa:
            command: cmi options acceptingtpa toggle
            permission: cmi.command.options.acceptingtpa
        disposefilter:
            command: disposefilter toggle
            permission: poleis.user.disposefilter
        trashfilter:
            command: disposefilter toggle
            permission: poleis.user.disposefilter
        instabreak:
            command: instabreak
            permission: <empty>
        antidrop:
            command: antidrop
            permission: poleis.user.antidrop
        joinmessages:
            command: messages join
            permission: poleis.user.messages
        leavemessages:
            command: messages join
            permission: poleis.user.messages
        scoreboard:
            command: scoreboard
            permission: <empty>
        sidebar:
            command: scoreboard
            permission: <empty>
        resourcereminder:
            command: togglereminder
            permission: <empty>
        ablaze:
            command: ablaze
            permission: poleis.jobperk.blacksmith.2
        pickup:
            command: pickup
            permission: poleis.jobperk.miner.3
        itempickup:
            command: pickup
            permission: poleis.jobperk.miner.3
        sleep:
            command: sleep auto
            permission: poleis.jobperk.chemist.3
        amethystprotect:
            command: amethystprotect
            permission: <empty>

Toggle_Command:
    type: command
    debug: false
    name: toggle
    description: Toggles a lot of different features
    usage: /toggle
    tab completions:
      1: <proc[Toggle_TabComplete]>
    permission: poleis.user.toggle
    script:
    - define toggle <context.args.get[1]>
    - if <[toggle].exists.not> || <[toggle]> matches !<script[Toggle_Data].data_key[features].keys> || <player.has_permission[<script[Toggle_Data].data_key[features.<[toggle]>].get[permission]>].not>:
        - narrate "<&c>Please select a valid option."
        - stop
    - execute as_player <script[Toggle_Data].data_key[features.<[toggle]>].get[command]>

Toggle_TabComplete:
    type: procedure
    debug: false
    script:
    - define location <script[Toggle_Data].data_key[features]>
    - define tabcompletes <list>
    - foreach <script[Toggle_Data].data_key[features].keys> as:feature:
        - if <player.has_permission[<script[Toggle_Data].data_key[features.<[feature]>].get[permission]>]>:
            - define tabcompletes:->:<[feature]>
    - determine <[tabcompletes]>