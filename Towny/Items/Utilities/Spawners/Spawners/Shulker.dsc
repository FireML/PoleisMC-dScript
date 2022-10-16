PT_Spawner_Shulker:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_4
      CostDuration: 1d
    BaseStats:
      # How many entities can be in range before spawner stops spawning
      spawner_max_nearby_entities: 2
      # initial spawn delay|minimum spawn delay|maximum spawn delay
      spawner_delay_data: 300|300|300
      # Player must be within this distance to spawn mobs
      spawner_player_range: 8
      # The number of mobs spawned by this spawner
      spawner_count: 2
      # The distance away that the spawner will attempt to spawn mobs
      # Also the distance away it looks for mobs for spawner_max_nearby_entities
      spawner_range: 12
    Upgrades:
      # Speed decreases maximum and minimum spawn time by 10 ticks
      Speed:
        # 20 levels are defined, but only 10 are obtainable right now
        MaxLevel: 15
        Cost:
          1:
          - PT_SpawnerShard_3[quantity=2]
          2:
          - PT_SpawnerShard_3[quantity=2]
          3:
          - PT_SpawnerShard_3[quantity=3]
          4:
          - PT_SpawnerShard_3[quantity=3]
          5:
          - PT_SpawnerShard_4[quantity=2]
          6:
          - PT_SpawnerShard_4[quantity=2]
          7:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerShard_3[quantity=1]
          8:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerShard_3[quantity=1]
          9:
          - PT_SpawnerShard_4[quantity=3]
          10:
          - PT_SpawnerShard_4[quantity=3]
          11:
          - PT_SpawnerShard_4[quantity=4]
          12:
          - PT_SpawnerShard_4[quantity=4]
          13:
          - PT_SpawnerShard_4[quantity=5]
          14:
          - PT_SpawnerShard_4[quantity=5]
          15:
          - PT_SpawnerShard_4[quantity=6]
          16:
          - PT_SpawnerShard_3[quantity=2]
          17:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_1[quantity=2]
          18:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          19:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          - PT_SpawnerShard_1[quantity=2]
          20:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=2]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 7
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=2]
          2:
          - PT_SpawnerShard_2[quantity=2]
          3:
          - PT_SpawnerShard_3[quantity=1]
          4:
          - PT_SpawnerShard_3[quantity=1]
          5:
          - PT_SpawnerShard_3[quantity=1]
          - PT_SpawnerShard_2[quantity=2]
          6:
          - PT_SpawnerShard_3[quantity=1]
          - PT_SpawnerShard_2[quantity=2]
          7:
          - PT_SpawnerShard_3[quantity=2]
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=2]
          2:
          - PT_SpawnerShard_4[quantity=3]
          3:
          - PT_SpawnerShard_4[quantity=4]
          4:
          - PT_SpawnerShard_4[quantity=4]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=15]
          - PT_SpawnerCore_Shulker
          - shulker_shell[quantity=64]
          2:
          - PT_SpawnerShard_4[quantity=15]
          - PT_SpawnerCore_Shulker
          - shulker_shell[quantity=128]
          3:
          - PT_SpawnerShard_4[quantity=30]
          - PT_SpawnerCore_Shulker
          - shulker_shell[quantity=256]
          4:
          - PT_SpawnerShard_4[quantity=30]
          - PT_SpawnerCore_Shulker
          - shulker_shell[quantity=512]
  display name: <&e>Shulker <&a>Spawner
  lore:
  - <&f>Mob Type: <&6>Shulker
  mechanisms:
    spawner_type: Shulker
  recipes:
    1:
      type: shaped
      input:
      - air|air|air
      - PT_SpawnerShard_4|PT_SpawnerCore_Shulker|PT_SpawnerShard_4
      - air|air|air
    2:
      type: shaped
      input:
      - air|PT_SpawnerShard_4|air
      - air|PT_SpawnerCore_Shulker|air
      - air|PT_SpawnerShard_4|air
PT_Spawner_Shulker_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SHULKER|PT_Spawner_Shulker