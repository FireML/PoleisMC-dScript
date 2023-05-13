PT_Spawner_Spider:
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
          - birch_log[quantity=3]
          - spider_eye[quantity=3]
          - cooked_chicken[quantity=4]
          2:
          - birch_log[quantity=5]
          - spider_eye[quantity=4]
          - cooked_chicken[quantity=8]
          3:
          - birch_log[quantity=7]
          - spider_eye[quantity=6]
          - cooked_chicken[quantity=12]
          4:
          - birch_log[quantity=10]
          - spider_eye[quantity=8]
          - cooked_chicken[quantity=17]
          5:
          - birch_log[quantity=14]
          - spider_eye[quantity=10]
          - cooked_chicken[quantity=25]
          6:
          - birch_log[quantity=21]
          - spider_eye[quantity=13]
          - cooked_chicken[quantity=34]
          7:
          - birch_log[quantity=29]
          - spider_eye[quantity=16]
          - cooked_chicken[quantity=46]
          8:
          - birch_log[quantity=41]
          - spider_eye[quantity=19]
          - cooked_chicken[quantity=62]
          9:
          - birch_log[quantity=57]
          - spider_eye[quantity=23]
          - cooked_chicken[quantity=83]
          10:
          - birch_log[quantity=80]
          - spider_eye[quantity=27]
          - cooked_chicken[quantity=110]
          11:
          - birch_log[quantity=112]
          - spider_eye[quantity=32]
          - cooked_chicken[quantity=147]
          12:
          - birch_log[quantity=157]
          - spider_eye[quantity=39]
          - cooked_chicken[quantity=195]
          13:
          - birch_log[quantity=220]
          - spider_eye[quantity=45]
          - cooked_chicken[quantity=258]
          14:
          - birch_log[quantity=308]
          - spider_eye[quantity=53]
          - cooked_chicken[quantity=340]
          15:
          - birch_log[quantity=431]
          - spider_eye[quantity=61]
          - cooked_chicken[quantity=447]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=1]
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
          - PT_SpawnerCore_Spider[quantity=1]
          2:
          - PT_SpawnerCore_Spider[quantity=2]
          3:
          - PT_SpawnerCore_Spider[quantity=4]
          4:
          - PT_SpawnerCore_Spider[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - string[quantity=43]
          2:
          - string[quantity=133]
          3:
          - string[quantity=273]
          4:
          - string[quantity=490]
  display name: <&a>Spider <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Spider
  mechanisms:
    spawner_type: SPIDER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Spider|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Spider_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SPIDER|PT_Spawner_Spider