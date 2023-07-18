PT_Spawners_Command:
  debug: false
  type: command
  name: spawner
  description: Does something
  usage: /spawner <&lt>parameter<&gt>
  data:
    Messages:
      Help:
      - <&6><&l>Spawners Help<&co>
      - <&3>/spawner [help] <&b>- <&f>Show this help menu
      - <&3>/spawner upgrade <&b>- <&f>Upgrade the targeted spawner
      - <&3>/spawner boost <&b>- <&f>Show the spawner related boosts
      -   <&f>currently applied to you
      - <&3>/spawner radiuscharge <&b>- <&f>Charges spawners around you
      - <&3>/spawner recipe <&b>- <&f>Shows you the spawner recipes
      HelpAdmin:
      - <&3>/spawner givespawner <&b><&lt>player<&gt> <&lt>type<&gt> [quantity] - <&f>Give a
      -   <&f>spawner to the player
      - <&3>/spawner giveshard <&b><&lt>player<&gt> [tier] [amount] - <&f>Give
      -   <&f>spawner shards to a player
      - <&3>/spawner givecore <&b><&lt>player<&gt> <&lt>type<&gt>/random [amount] - <&f>Give
      -   <&f>spawner cores to a player
      - <&3>/spawner boost <&b><&lt>player<&gt> <&lt>type<&gt>/random <&lt>amount<&gt> <&lt>duration<&gt>
      -   <&f>Give the specified player a greater drop chance to
      -   <&f>get the spawner drops specified by <&b><&lt>type<&gt><&f>. Using
      -   <&f>a boost of the same type overrides the existing one
      - <&3>/spawner boost <&b>-global <&lt>type<&gt> <&lt>amount<&gt> <&lt>duration<&gt>
      -   <&f>Give all players a greater drop chance to get the
      -   <&f>spawner drops specified by <&b><&lt>type<&gt><&f>. Activating
      -   <&f>multiple boosts will increase the duration.
      - <&b><&lt>type<&gt><&f> Can be <&b>cores<&f>, <&b>shards<&f>, or <&b>all<&f>.
    Injects:
      Help:
      - choose <context.source_type>:
        - case PLAYER:
          - foreach <script.parsed_key[data.Messages.Help]> as:msg:
            - narrate <[msg]>
          - if <player.has_permission[PoleisSpawners.Admin]>:
            - foreach <script.parsed_key[data.Messages.HelpAdmin]> as:msg:
              - narrate <[msg]>
        - default:
          - foreach <script.parsed_key[data.Messages.Help]> as:msg:
            - announce to_console <[msg]>
          - foreach <script.parsed_key[data.Messages.HelpAdmin]> as:msg:
            - announce to_console <[msg]>
      InvalidPlayer:
      - choose <context.source_type>:
        - case PLAYER:
          - narrate "<&c>The specified player is not online!"
        - default:
          - announce to_console "<&c>The specified player is not online!"
  tab completions:
    1: <proc[PT_Spawners_Command_TabComplete].context[1|<player>|<context.server>|<context.args>]>
    2: <proc[PT_Spawners_Command_TabComplete].context[2|<player>|<context.server>|<context.args>]>
    3: <proc[PT_Spawners_Command_TabComplete].context[3|<player>|<context.server>|<context.args>]>
    4: <proc[PT_Spawners_Command_TabComplete].context[4|<player>|<context.server>|<context.args>]>
    5: <proc[PT_Spawners_Command_TabComplete].context[5|<player>|<context.server>|<context.args>]>
  script:
  - choose <context.args.get[1].if_null[help]>:
    ## /spawner upgrade
    - case upgrade:
      - define upgradeBlock <player.cursor_on_solid[6]||null>
      - if <[upgradeBlock].material.name.equals[spawner].not.if_null[true]>:
        - narrate "<&c>You are not looking at a spawner"
        - stop
      - if <[upgradeBlock].has_flag[spawner].not>:
        - narrate "<&c>Natural spawners cannot be upgraded"
        - stop
      - inventory open d:<proc[PT_Spawners_getUpgradeGui].context[<[upgradeBlock]>|<player>]>
    ## /spawner givespawner <player> <type> [quantity]
    - case givespawner:
      - if <context.source_type> == PLAYER && <player.has_permission[PoleisSpawners.Admin].not>:
        - narrate "<&c>You do not have permission to perform this action"
        - stop
      # Validate arg count
      - if <context.args.size> < 3:
        - inject <script> path:data.Injects.Help
        - stop
      # Validate the player
      - define targetPlayer <server.match_player[<context.args.get[2]>]||null>
      - if <[targetPlayer]> == null:
        - inject <script> path:data.Injects.InvalidPlayer
        - stop
      # Validate the spawner type
      - if <context.args.get[3]> != random:
        - define spawnerType <server.flag[Spawners.SubModules.Spawner.<context.args.get[3].to_uppercase>]||null>
      - else:
        - define spawner <server.flag[Spawners.SubModules.Spawner].keys.random>
        - define spawnerType <server.flag[Spawners.SubModules.Spawner.<[spawner].to_uppercase>]||null>
      - if <[spawnerType]> == null:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>The specified spawner type is not valid or has not been configured correctly"
        - else:
          - announce to_console "<&c>The specified spawner type is not valid or has not been configured correctly"
        - stop
      # Set the quantity
      - define quantity <context.args.get[4].null_if_tag[<[null_if_value].is_integer.not>].if_null[1]>
      - give <[spawnerType]> to:<[targetPlayer].inventory> quantity:<[quantity]>
      - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Received <[quantity]>x <[spawnerType].as[item].display.if_null[<[spawnerType]>]><&color[#87CEEB]>!" targets:<[targetPlayer]>
      - if <context.source_type> == PLAYER:
        - if <player.equals[<[targetPlayer]>].not>:
          - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[spawnerType].as[item].display.if_null[<[spawnerType]>]>"
      - else:
        - announce to_console "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[spawnerType].as[item].display.if_null[<[spawnerType]>]>"
    ## /spawner giveshard <player> [tier] [quantity]
    - case giveshard:
      - if <context.source_type> == PLAYER && <player.has_permission[PoleisSpawners.Admin].not>:
        - narrate "<&c>You do not have permission to perform this action"
        - stop
      # Validate arg count
      - if <context.args.size> < 2:
        - inject <script> path:data.Injects.Help
        - stop
      # Validate the player
      - define targetPlayer <server.match_player[<context.args.get[2]>]||null>
      - if <[targetPlayer]> == null:
        - inject <script> path:data.Injects.InvalidPlayer
        - stop
      # Validate the shard type
      - define shardScript <server.flag[Spawners.SubModules.Shards.<context.args.get[3].if_null[1]>]||null>
      - if <[shardScript]> == null:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>The specified shard tier is not valid or has not been configured correctly"
        - else:
          - announce to_console "<&c>The specified shard tier is not valid or has not been configured correctly"
      # Set the quantity
      - define quantity <context.args.get[4].null_if_tag[<[null_if_value].is_integer.not>].if_null[1]>
      - give <[shardScript]> to:<[targetPlayer].inventory> quantity:<[quantity]>
      - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Received <[quantity]>x <[shardScript].as[item].display.if_null[<[shardScript]>]><&color[#87CEEB]>!" targets:<[targetPlayer]>
      - if <context.source_type> == PLAYER:
        - if <player.equals[<[targetPlayer]>].not>:
          - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[shardScript].as[item].display.if_null[<[shardScript]>]>"
      - else:
        - announce to_console "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[shardScript].as[item].display.if_null[<[shardScript]>]>"
    ## /spawner givecore <player> [type] [quantity]
    - case givecore:
      - if <context.source_type> == PLAYER && <player.has_permission[PoleisSpawners.Admin].not>:
        - narrate "<&c>You do not have permission to perform this action"
        - stop
      # Validate arg count
      - if <context.args.size> < 2:
        - inject <script> path:data.Injects.Help
        - stop
      # Validate the player
      - define targetPlayer <server.match_player[<context.args.get[2]>]||null>
      - if <[targetPlayer]> == null:
        - inject <script> path:data.Injects.InvalidPlayer
        - stop
      # Validate the shard type
      - if <context.args.get[3]> != random:
        - define coreScript <server.flag[Spawners.SubModules.Core.<context.args.get[3].if_null[1]>]||null>
      - else:
        - define core <server.flag[Spawners.SubModules.Core].keys.random>
        - define coreScript <server.flag[Spawners.SubModules.Core.<[core].to_uppercase>]||null>
      - if <[coreScript]> == null:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>The specified core is not valid or has not been configured correctly"
        - else:
          - announce to_console "<&c>The specified core is not valid or has not been configured correctly"
      # Set the quantity
      - define quantity <context.args.get[4].null_if_tag[<[null_if_value].is_integer.not>].if_null[1]>
      - give <[coreScript]> to:<[targetPlayer].inventory> quantity:<[quantity]>
      - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Received <[quantity]>x <[coreScript].as[item].display.if_null[<[coreScript]>]><&color[#87CEEB]>!" targets:<[targetPlayer]>
      - if <context.source_type> == PLAYER:
        - if <player.equals[<[targetPlayer]>].not>:
          - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[coreScript].as[item].display.if_null[<[coreScript]>]>"
      - else:
        - announce to_console "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Gave <[targetPlayer].name> <[quantity]>x <[coreScript].as[item].display.if_null[<[coreScript]>]>"
    ## /spawner boost [<player|-global> <all|cores|shards> <multiplier> <duration>]
    - case boost:
      # The second argument is always either a player or -global
      - if <context.args.size> >= 2 && <context.args.get[2]> != -global:
        - define targetPlayer <server.match_player[<context.args.get[2]>]||null>
        - if <[targetPlayer]> == null:
          - inject <script> path:data.Injects.InvalidPlayer
          - stop
      # If only "/spawner boost" was executed, the targeted player is the executor
      - if <context.args.size> == 1:
        - define targetPlayer <player>
      # If there are two arguments or less, we are responding with the boost info
      - if <context.args.size> <= 2:
        - if <[targetPlayer].exists.if_null[false].not>:
          - inject <script> path:data.Injects.InvalidPlayer
          - stop
        # Global boosts
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]>Global Boost Info:"
        # Shards
        - if <server.has_flag[Spawners.ActiveBoosts.Shards].not>:
          - narrate " Shard Drops: Not Active"
        - else:
          - narrate " Shard Drops: <server.flag[Spawners.ActiveBoosts.Shards]>x (<server.flag_expiration[Spawners.ActiveBoosts.Shards].from_now.formatted>)"
        # Cores
        - if <server.has_flag[Spawners.ActiveBoosts.Cores].not>:
          - narrate " Core Drops: Not Active"
        - else:
          - narrate " Core Drops: <server.flag[Spawners.ActiveBoosts.Cores]>x (<server.flag_expiration[Spawners.ActiveBoosts.Cores].from_now.formatted>)"
        # Player boosts
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]>Player Boost Info:"
        # Shards
        - if <[targetPlayer].has_flag[Spawners.Boosts.Shards]>:
          - narrate " Shard Drops: <[targetPlayer].flag[Spawners.Boosts.Shards].get[1]>x (<[targetPlayer].flag_expiration[Spawners.Boosts.Shards].from_now.formatted>)"
        - else:
          - narrate " Shard Drops: Not Active"
        # Cores
        - if <[targetPlayer].has_flag[Spawners.Boosts.Cores]>:
          - narrate " Core Drops: <[targetPlayer].flag[Spawners.Boosts.Cores].get[1]>x (<[targetPlayer].flag_expiration[Spawners.Boosts.Cores].from_now.formatted>)"
        - else:
          - narrate " Core Drops: Not Active"
        - stop
      # Perform a permissions check
      - if <context.source_type> == player && <player.has_permission[PoleisSpawners.Admin].not>:
        - narrate "<&c>You do not have permission to perform this action"
        - stop
      # All five arguments must be specified if not listing boosts
      - if <context.args.size> < 5:
        - inject <script> path:data.Injects.Help
        - stop
      # Validate the duration
      - define duration <context.args.get[5].as[duration].if_null[null]>
      - if <[duration]> == null:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>Duration is not valid"
        - else:
          - announce to_console "<&c>Duration is not valid"
      # Validate the multiplier
      - if <context.args.get[4].is_decimal.not>:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>Multiplier is not valid"
        - else:
          - announce to_console "<&c>Multiplier is not valid"
      # Validate the type
      - if <list[all|shards|cores].contains[<context.args.get[3]>].not>:
        - if <context.source_type> == PLAYER:
          - narrate "<&c>Type must be <&sq>all<&sq>, <&sq>cores<&sq>, or <&sq>shards<&sq>"
        - else:
          - announce to_console "<&c>Type must be <&sq>all<&sq>, <&sq>cores<&sq>, or <&sq>shards<&sq>"
      # Queue up the boost
      - ~run PT_Spawners_queueOrActivateBoost def:<context.args.get[3]>|<[duration]>|<context.args.get[4]>|<[targetPlayer].if_null[-global]>
    ## /spawner recipe <type>
    - case recipe:
      # This command cannot be run from the console
      - if <context.source_type> != PLAYER:
          - announce to_console "<&c>This command must be run by a player"
          - stop
      # Open the recipe gui
      - execute as_player "cmi recipe spawner"
    ## /spawner radiuscharge <radius>
    - case radiuscharge:
      - ratelimit <player> 5t
      - define radius <context.args.get[2].if_null[5]>
      - if <[radius]> > 15:
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&c>Radius is too big. (The Maximum is 15 Blocks)"
        - stop
      - define locations <player.location.find_blocks_flagged[spawner].within[<[radius]>]>
      - if <[locations].is_empty>:
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&c>No Spawners Found"
        - stop
      - foreach <[locations]> as:location:
        # Get the recharge information
        - define rechargeData <[location].flag[script].as[script].data_key[data.Recharge]>
        # See whether the player has the items to perform the recharge
        - define hasItems <proc[PT_Spawners_hasAllItems].context[<player>|<[rechargeData].get[Cost]>]>
        - define canRecharge <[location].flag_expiration[rechargeduration].from_now.if_null[<duration[0]>].add[<[rechargeData].get[CostDuration]>].is_less_than[<[rechargeData].get[MaxDuration]>]>
        - if <[canRecharge].not>:
          - foreach next
        - if <[hasItems].not>:
          - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&c>You are missing items to recharge more spawners."
          - foreach stop
        # Take the items
        - foreach <[rechargeData].get[Cost]> as:item:
          - if <[item].starts_with[money:]>:
            - money take quantity:<[item].substring[<[item].last_index_of[:].add[1]>]>
          - else:
            - define itagitem <[item].as[item]>
            - if <[itagitem].script.exists>:
              - take item:<[itagitem].script.name> quantity:<[itagitem].quantity>
            - else:
              - take raw_exact:<[itagitem]> quantity:<[itagitem].quantity>
        # Increase the duration
        - flag <[location]> rechargeduration expire:<[location].flag_expiration[rechargeduration].from_now.if_null[<duration[0]>].add[<[rechargeData].get[CostDuration]>]>
        - define charged:++
      - if <[charged].if_null[0]> >= 1:
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&color[#87CEEB]>Successfully charged <[charged]> Spawner(s) within <[radius]> Blocks"
      - else:
        - narrate "<script[PT_SpawnerConfig].parsed_key[data.Prefix]><&c>No Spawners were Charged."
    ## Default path
    - default:
      - inject <script> path:data.Injects.Help
PT_Spawners_queueOrActivateBoost:
  type: task
  debug: false
  definitions: type|duration|multiplier|player
  script:
  # If this is a global boost...
  - if <[player]> == -global:
    # And the type includes shards...
    - if <[type]> == all || <[type]> == shards:
      # And the server has an active global shard boost with the same multiplier...
      - if <server.has_flag[Spawners.ActiveBoosts.Shards]> && <server.flag[Spawners.ActiveBoosts.Shards].get[1]> == <[multiplier]>:
        # Extend the current boost
        - flag server Spawners.ActiveBoosts.Shards:<[multiplier]>|<server.flag[Spawners.ActiveBoosts.Shards].get[2].add[<[duration]>]> expire:<server.flag_expiration[Spawners.ActiveBoosts.Shards].from_now.add[<[duration]>]>
      - else:
        # Add the boost to the queue
        - flag server Spawners.QueuedBoosts.Shards.<[multiplier]>:<[duration].add[<server.flag[Spawners.QueuedBoosts.Shards.<[multiplier]>].if_null[0]>]>
    # And the type includes cores...
    - if <[type]> == all || <[type]> == cores:
      # And the server has an active global core boost with the same multiplier...
      - if <server.has_flag[Spawners.ActiveBoosts.Cores]> && <server.flag[Spawners.ActiveBoosts.Cores]> == <[multiplier]>:
        # Extend the current boost
        - flag server Spawners.ActiveBoosts.Cores:<[multiplier]> expire:<server.flag_expiration[Spawners.ActiveBoosts.Cores].from_now.add[<[duration]>]>
      - else:
        # Add the boost to the queue
        - flag server Spawners.QueuedBoosts.Cores.<[multiplier]>:<[duration].add[<server.flag[Spawners.QueuedBoosts.Cores.<[multiplier]>].if_null[0]>]>
  # If it's a player boost, write the flags straight in
  - else:
    - if <[type]> == all || <[type]> == shards:
      - flag <[player]> Spawners.Boosts.Shards:<list[<[multiplier]>|<[duration]>]> expire:<[duration]>
    - if <[type]> == all || <[type]> == cores:
      - flag <[player]> Spawners.Boosts.Cores:<list[<[multiplier]>|<[duration]>]> expire:<[duration]>
PT_Spawners_BoostWatcher:
  type: world
  debug: false
  events:
    on delta time secondly:
      # If there's no active shard boost, check for a queued one
      - if <server.has_flag[Spawners.ActiveBoosts.Shards].not> && <server.flag[Spawners.QueuedBoosts.Shards].size.if_null[0]> > 0:
        - define nextMultiplier <server.flag[Spawners.QueuedBoosts.Shards].keys.first>
        - define nextDuration <server.flag[Spawners.QueuedBoosts.Shards.<[nextMultiplier]>]>
        - flag server Spawners.QueuedBoosts.Shards.<[nextMultiplier]>:!
        - flag server Spawners.ActiveBoosts.Shards:<[nextMultiplier]> expire:<[nextDuration]>
        - run PT_Spawners_BoostBar def.players:<server.online_players> "def.message:<&b><[nextMultiplier]>x <&color[#87CEEB]>Spawner Cores for the next <&b><[nextDuration].formatted>"
      # If there's no active core boost, check for a queued one
      - if <server.has_flag[Spawners.ActiveBoosts.Cores].not> && <server.flag[Spawners.QueuedBoosts.Cores].size.if_null[0]> > 0:
        - define nextMultiplier <server.flag[Spawners.QueuedBoosts.Cores].keys.first>
        - define nextDuration <server.flag[Spawners.QueuedBoosts.Cores.<[nextMultiplier]>]>
        - flag server Spawners.QueuedBoosts.Cores.<[nextMultiplier]>:!
        - flag server Spawners.ActiveBoosts.Cores:<[nextMultiplier]> expire:<[nextDuration]>
        - run PT_Spawners_BoostBar def.players:<server.online_players> "def.message:<&b><[nextMultiplier]>x <&color[#87CEEB]>Spawner Cores for the next <&b><[nextDuration].formatted>"

PT_Spawners_BoostBar:
  type: task
  debug: false
  definitions: players|message|color
  script:
    - define bossbar <util.random_uuid>
    - bossbar create <[bossbar]> players:<[players]> title:<[message]> style:SOLID color:<[color].if_null[<list[BLUE|GREEN|PINK|PURPLE|RED|WHITE|YELLOW].random>]> progress:0
    - wait 0.1s
    - repeat 150:
      - bossbar update <[bossbar]> progress:<[value].div[150]>
      - wait 0.1s
    - bossbar remove <[bossbar]>

PT_Spawners_BoostThreshold:
  type: procedure
  debug: false
  definitions: inputChance|type|player
  script:
    - define multiplier <[player].flag[Spawners.Boosts.<[type]>].get[1].if_null[0].add[<server.flag[Spawners.ActiveBoosts.<[type]>].if_null[0]>].max[1]>
    - determine <[inputChance].mul[<[multiplier]>]>
  
PT_Spawners_Command_TabComplete:
  type: procedure
  debug: false
  definitions: arg|player|server|args
  script:
  - define result <list>
  - choose <[arg]>:
    - case 1:
      - define result:|:<list[help|upgrade|boost|recipe|radiuscharge]>
      - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
        - define result:|:<list[givespawner|givecore|giveshard]>
    - case 2:
      - choose <[args].get[1]>:
        - case givespawner giveshard givecore:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<server.online_players.parse[name]>
        - case boost:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<server.online_players.parse[name]>
            - define result:->:<element[-global]>
        - case recipe:
          - define result:|:<server.flag[Spawners.SubModules.Spawner].keys>
    - case 3:
      - choose <[args].get[1]>:
        - case givespawner:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<server.flag[Spawners.SubModules.Spawner].keys>
            - define result:->:<element[random]>
        - case giveshard:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<server.flag[Spawners.SubModules.Shards].keys>
        - case givecore:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<server.flag[Spawners.SubModules.Core].keys>
            - define result:->:<element[random]>
        - case boost:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:|:<list[cores|shards|all]>
    - case 4:
      - choose <[args].get[1]>:
        - case givespawner giveshard givecore:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:->:<element[<&lb>quantity<&rb>]>
        - case boost:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:->:<element[<&lb>multiplier<&rb>]>
    - case 5:
      - choose <[args].get[1]>:
        - case boost:
          - if <[server]> || <[player].has_permission[PoleisSpawners.Admin]>:
            - define result:->:<element[<&lb>duration<&rb>]>
  - determine <[result]>