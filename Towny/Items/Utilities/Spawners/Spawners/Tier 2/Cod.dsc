PT_Spawner_Cod:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_2
      CostDuration: 1d
    BaseStats:
      # How many entities can be in range before spawner stops spawning
      spawner_max_nearby_entities: 2
      # initial spawn delay|minimum spawn delay|maximum spawn delay in ticks
      spawner_delay_data: 300|300|300
      # Player must be within this distance in blocks to spawn mobs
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
          - copper_ingot[quantity=5]
          - cod[quantity=6]
          - glow_berries[quanitiy=8]
          2:
          - copper_ingot[quantity=8]
          - cod[quantity=8]
          - glow_berries[quanitiy=12]
          3:
          - copper_ingot[quantity=11]
          - cod[quantity=10]
          - glow_berries[quanitiy=17]
          4:
          - copper_ingot[quantity=15]
          - cod[quantity=13]
          - glow_berries[quanitiy=23]
          5:
          - copper_ingot[quantity=21]
          - cod[quantity=16]
          - glow_berries[quanitiy=31]
          6:
          - copper_ingot[quantity=30]
          - cod[quantity=19]
          - glow_berries[quanitiy=40]
          7:
          - copper_ingot[quantity=42]
          - cod[quantity=23]
          - glow_berries[quanitiy=52]
          8:
          - copper_ingot[quantity=59]
          - cod[quantity=27]
          - glow_berries[quanitiy=67]
          9:
          - copper_ingot[quantity=83]
          - cod[quantity=32]
          - glow_berries[quanitiy=85]
          10:
          - copper_ingot[quantity=116]
          - cod[quantity=38]
          - glow_berries[quanitiy=108]
          11:
          - copper_ingot[quantity=162]
          - cod[quantity=45]
          - glow_berries[quanitiy=137]
          12:
          - copper_ingot[quantity=227]
          - cod[quantity=53]
          - glow_berries[quanitiy=173]
          13:
          - copper_ingot[quantity=318]
          - cod[quantity=62]
          - glow_berries[quanitiy=218]
          14:
          - copper_ingot[quantity=445]
          - cod[quantity=72]
          - glow_berries[quanitiy=274]
          15:
          - copper_ingot[quantity=623]
          - cod[quantity=83]
          - glow_berries[quanitiy=345]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=1]
          - money: 1840
          2:
          - PT_SpawnerShard_2[quantity=2]
          - PT_SpawnerShard_1[quantity=1]
          - money: 2760
          3:
          - PT_SpawnerShard_2[quantity=3]
          - PT_SpawnerShard_1[quantity=2]
          - money: 4600
          4:
          - PT_SpawnerShard_2[quantity=5]
          - PT_SpawnerShard_1[quantity=3]
          - money: 7360
          5:
          - PT_SpawnerShard_2[quantity=8]
          - PT_SpawnerShard_1[quantity=5]
          - money: 11960
          6:
          - PT_SpawnerShard_2[quantity=12]
          - PT_SpawnerShard_1[quantity=6]
          - money: 19320
          7:
          - PT_SpawnerShard_2[quantity=16]
          - PT_SpawnerShard_1[quantity=9]
          - money: 31280
          8:
          - PT_SpawnerShard_2[quantity=22]
          - PT_SpawnerShard_1[quantity=14]
          - money: 50600
          9:
          - PT_SpawnerShard_2[quantity=31]
          - PT_SpawnerShard_1[quantity=21]
          - money: 81860
          10:
          - PT_SpawnerShard_2[quantity=45]
          - PT_SpawnerShard_1[quantity=32]
          - money: 132480
          11:
          - PT_SpawnerShard_2[quantity=66]
          - PT_SpawnerShard_1[quantity=48]
          - money: 214360
          12:
          - PT_SpawnerShard_2[quantity=97]
          - PT_SpawnerShard_1[quantity=72]
          - money: 346840
          13:
          - PT_SpawnerShard_2[quantity=144]
          - PT_SpawnerShard_1[quantity=108]
          - money: 561200
          14:
          - PT_SpawnerShard_2[quantity=214]
          - PT_SpawnerShard_1[quantity=162]
          - money: 908040
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Cod[quantity=1]
          2:
          - PT_SpawnerCore_Cod[quantity=3]
          3:
          - PT_SpawnerCore_Cod[quantity=6]
          4:
          - PT_SpawnerCore_Cod[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - seagrass[quantity=48]
          2:
          - seagrass[quantity=149]
          3:
          - seagrass[quantity=305]
          4:
          - seagrass[quantity=547]
  display name: <&9>Cod <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Cod
  mechanisms:
    spawner_type: COD
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Cod|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Cod_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:COD|PT_Spawner_Cod
