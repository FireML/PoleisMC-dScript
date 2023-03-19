PT_Spawner_Panda:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_1
      CostDuration: 1d
    BaseStats:
      # How many entities can be in range before spawner stops spawning
      spawner_max_nearby_entities: 2
      # initial spawn delay|minimum spawn delay|maximum spawn delay in ticks
      spawner_delay_data: 300|300|300
      # Player must be within this distance to spawn mobs
      spawner_player_range: 8
      # The number of mobs spawned by this spawner
      spawner_count: 1
      # The distance away that the spawner will attempt to spawn mobs
      # Also the distance away it looks for mobs for spawner_max_nearby_entities
      spawner_range: 12
    Upgrades:
      # Speed decreases maximum and minimum spawn time by 10 ticks
      Speed:
        MaxLevel: 15
        Cost:
          1:
          - bamboo[quantity=3]
          - melon[quantity=3]
          - cookie[quantity=4]
          2:
          - bamboo[quantity=5]
          - melon[quantity=4]
          - cookie[quantity=5]
          3:
          - bamboo[quantity=7]
          - melon[quantity=6]
          - cookie[quantity=6]
          4:
          - bamboo[quantity=10]
          - melon[quantity=8]
          - cookie[quantity=7]
          5:
          - bamboo[quantity=14]
          - melon[quantity=10]
          - cookie[quantity=8]
          6:
          - bamboo[quantity=21]
          - melon[quantity=13]
          - cookie[quantity=9]
          7:
          - bamboo[quantity=29]
          - melon[quantity=16]
          - cookie[quantity=11]
          8:
          - bamboo[quantity=41]
          - melon[quantity=19]
          - cookie[quantity=13]
          9:
          - bamboo[quantity=57]
          - melon[quantity=23]
          - cookie[quantity=15]
          10:
          - bamboo[quantity=80]
          - melon[quantity=27]
          - cookie[quantity=19]
          11:
          - bamboo[quantity=112]
          - melon[quantity=32]
          - cookie[quantity=22]
          12:
          - bamboo[quantity=157]
          - melon[quantity=38]
          - cookie[quantity=26]
          13:
          - bamboo[quantity=220]
          - melon[quantity=45]
          - cookie[quantity=31]
          14:
          - bamboo[quantity=308]
          - melon[quantity=53]
          - cookie[quantity=37]
          15:
          - bamboo[quantity=431]
          - melon[quantity=61]
          - cookie[quantity=43]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_1[quantity=1]
          - money:1470
          2:
          - PT_SpawnerShard_1[quantity=2]
          - money:2205
          3:
          - PT_SpawnerShard_1[quantity=3]
          - money:3675
          4:
          - PT_SpawnerShard_1[quantity=5]
          - money:5880
          5:
          - PT_SpawnerShard_1[quantity=8]
          - money:9555
          6:
          - PT_SpawnerShard_1[quantity=12]
          - money:15435
          7:
          - PT_SpawnerShard_1[quantity=18]
          - money:24990
          8:
          - PT_SpawnerShard_1[quantity=27]
          - money:40425
          9:
          - PT_SpawnerShard_1[quantity=41]
          - money:65415
          10:
          - PT_SpawnerShard_1[quantity=62]
          - money:105840
          11:
          - PT_SpawnerShard_1[quantity=93]
          - money:171255
          12:
          - PT_SpawnerShard_1[quantity=140]
          - money:277095
          13:
          - PT_SpawnerShard_1[quantity=210]
          - money:448350
          14:
          - PT_SpawnerShard_1[quantity=315]
          - money:725445
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Panda[quantity=1]
          2:
          - PT_SpawnerCore_Panda[quantity=2]
          3:
          - PT_SpawnerCore_Panda[quantity=4]
          4:
          - PT_SpawnerCore_Panda[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - jungle_log[quantity=43]
          2:
          - jungle_log[quantity=133]
          3:
          - jungle_log[quantity=273]
          4:
          - jungle_log[quantity=490]
  display name: <&7>Panda <&a>Spawner
  lore:
  - <&f>Mob Type: <&7>Panda
  mechanisms:
    spawner_type: Panda
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Panda|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Panda_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:PANDA|PT_Spawner_Panda