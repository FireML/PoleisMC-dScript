PT_SpawnerShard_4:
  debug: false
  type: item
  material: prismarine_shard
  display name: <&2>Spawner Shard (<&6>Tier 4<&2>)
  lore:
  - <&f>A <&6>Tier 4<&f> spawner shard
  - <empty>
  - <&7>Used to craft and upgrade
  - <&7>legendary mob spawners
  - <&f>[<&6>Legendary<&f>]
  enchantments:
  - luck_of_the_sea:2
  flags:
    UpgradeSpawner: true
  mechanisms:
    hides:
    - ENCHANTS
    custom_model_data: 604
  recipes:
    1:
      type: shapeless
      input: PT_SpawnerShard_3|PT_SpawnerShard_3

PT_SpawnerShard_4_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerShard def:4|PT_SpawnerShard_4