PT_SpawnerShard_2:
  debug: false
  type: item
  material: prismarine_shard
  display name: <&2>Spawner Shard (<&9>Tier 2<&2>)
  lore:
  - <&f>A <&9>Tier 2<&f> spawner shard
  - <empty>
  - <&7>Used to craft and upgrade
  - <&7>rare mob spawners
  - <&f>[<&9>Rare<&f>]
  enchantments:
  - luck_of_the_sea:2
  flags:
    UpgradeSpawner: true
  mechanisms:
    hides:
    - ENCHANTS
    custom_model_data: 602
  recipes:
    1:
      type: shapeless
      input: PT_SpawnerShard_3
      output_quantity: 2
    2:
      type: shapeless
      input: PT_SpawnerShard_1|PT_SpawnerShard_1

PT_SpawnerShard_2_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerShard def:2|PT_SpawnerShard_2