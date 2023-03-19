PT_Spawner_Spider:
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
          - birch_log[quantity=5]
          - spider_eye[quantity=6]
          - cooked_chicken[quanitiy=8]
          2:
          - birch_log[quantity=8]
          - spider_eye[quantity=8]
          - cooked_chicken[quanitiy=13]
          3:
          - birch_log[quantity=11]
          - spider_eye[quantity=10]
          - cooked_chicken[quanitiy=19]
          4:
          - birch_log[quantity=15]
          - spider_eye[quantity=13]
          - cooked_chicken[quanitiy=26]
          5:
          - birch_log[quantity=21]
          - spider_eye[quantity=16]
          - cooked_chicken[quanitiy=37]
          6:
          - birch_log[quantity=30]
          - spider_eye[quantity=19]
          - cooked_chicken[quanitiy=50]
          7:
          - birch_log[quantity=42]
          - spider_eye[quantity=23]
          - cooked_chicken[quanitiy=67]
          8:
          - birch_log[quantity=59]
          - spider_eye[quantity=27]
          - cooked_chicken[quanitiy=89]
          9:
          - birch_log[quantity=83]
          - spider_eye[quantity=32]
          - cooked_chicken[quanitiy=118]
          10:
          - birch_log[quantity=116]
          - spider_eye[quantity=38]
          - cooked_chicken[quanitiy=156]
          11:
          - birch_log[quantity=162]
          - spider_eye[quantity=45]
          - cooked_chicken[quanitiy=207]
          12:
          - birch_log[quantity=227]
          - spider_eye[quantity=53]
          - cooked_chicken[quanitiy=274]
          13:
          - birch_log[quantity=318]
          - spider_eye[quantity=62]
          - cooked_chicken[quanitiy=361]
          14:
          - birch_log[quantity=445]
          - spider_eye[quantity=72]
          - cooked_chicken[quanitiy=475]
          15:
          - birch_log[quantity=623]
          - spider_eye[quantity=83]
          - cooked_chicken[quanitiy=624]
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
          - PT_SpawnerCore_Spider[quantity=1]
          2:
          - PT_SpawnerCore_Spider[quantity=3]
          3:
          - PT_SpawnerCore_Spider[quantity=6]
          4:
          - PT_SpawnerCore_Spider[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - string[quantity=48]
          2:
          - string[quantity=149]
          3:
          - string[quantity=305]
          4:
          - string[quantity=547]
  display name: <&9>Spider <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Spider
  mechanisms:
    spawner_type: SPIDER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Spider|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Spider_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SPIDER|PT_Spawner_Spider