PT_SpawnerShard_1:
  debug: false
  type: item
  material: prismarine_shard
  display name: <&2>Spawner Shard (<&a>Tier 1<&2>)
  lore:
  - <&f>A <&a>Tier 1<&f> spawner shard
  - <empty>
  - <&7>Used to craft and upgrade
  - <&7>uncommon mob spawners
  - <&f>[<&a>Uncommon<&f>]
  enchantments:
  - luck_of_the_sea:2
  flags:
    UpgradeSpawner: true
  mechanisms:
    hides:
    - ENCHANTS
    custom_model_data: 601
  recipes:
    1:
      type: shapeless
      input: PT_SpawnerShard_2
      output_quantity: 2

PT_SpawnerShard_1_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerShard def:1|PT_SpawnerShard_1
    on loot generates for:chest:
      - define id <context.loot_table_id.substring[<context.loot_table_id.last_index_of[/].add[1]>]>
      - stop if:<[id].equals[jungle_temple_dispenser]>
      - stop if:<player.exists.not>
      - if <[id].starts_with[village_]>:
        # Village chests are much more common so the shards should be rarer and drop in lower quantities
        - if <util.random.int[1].to[70]> <= <proc[PT_Spawners_BoostThreshold].context[1|Shards|<player>]>:
          - determine LOOT:<context.items.include_single[PT_SpawnerShard_1[quantity=<util.random.int[1].to[2]>]]>
        - stop
      - if <[id].equals[bastion_treasure]>:
        # Bastion treasure chests will always contain shards
        - determine LOOT:<context.items.include_single[PT_SpawnerShard_1[quantity=<util.random.int[1].to[5]>]]>
        - stop
      - if <util.random.int[1].to[60]> <= <proc[PT_Spawners_BoostThreshold].context[1|Shards|<player>]>:
        - determine LOOT:<context.items.include_single[PT_SpawnerShard_1[quantity=3]]>
        - stop
      - if <util.random.int[1].to[40]> <= <proc[PT_Spawners_BoostThreshold].context[1|Shards|<player>]>:
        - determine LOOT:<context.items.include_single[PT_SpawnerShard_1[quantity=2]]>
        - stop
      - if <util.random.int[1].to[20]> <= <proc[PT_Spawners_BoostThreshold].context[1|Shards|<player>]>:
        - determine LOOT:<context.items.include_single[PT_SpawnerShard_1]>
        - stop
    on loot generates:
      - stop if:<player.exists.not>
      - if <context.loot_table_id.starts_with[minecraft:gameplay/hero_of_the_village]>:
        - if <util.random.int[1].to[64]> <= <proc[PT_Spawners_BoostThreshold].context[1|Shards|<player>]>:
          - determine LOOT:PT_SpawnerShard_1[quantity=<util.random.int[1].to[4]>]