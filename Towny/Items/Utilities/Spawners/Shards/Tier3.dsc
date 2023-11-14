PT_SpawnerShard_3:
  debug: false
  type: item
  material: prismarine_shard
  display name: <&2>Spawner Shard (<&d>Tier 3<&2>)
  lore:
  - <&f>A <&d>Tier 3<&f> spawner shard
  - <empty>
  - <&7>Used to craft and upgrade
  - <&7>epic mob spawners
  - <&f>[<&d>Epic<&f>]
  enchantments:
  - luck_of_the_sea:2
  flags:
    UpgradeSpawner: true
  mechanisms:
    hides:
    - ENCHANTS
    custom_model_data: 603
  recipes:
    1:
      type: shapeless
      input: PT_SpawnerShard_4
      output_quantity: 2
    2:
      type: shapeless
      input: PT_SpawnerShard_2|PT_SpawnerShard_2

PT_SpawnerShard_3_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerShard def:3|PT_SpawnerShard_3