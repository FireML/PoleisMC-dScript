PT_Spawner_Pig:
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
          - beetroot[quantity=3]
          - porkchop[quantity=3]
          - potato[quantity=4]
          2:
          - beetroot[quantity=5]
          - porkchop[quantity=4]
          - potato[quantity=8]
          3:
          - beetroot[quantity=7]
          - porkchop[quantity=6]
          - potato[quantity=12]
          4:
          - beetroot[quantity=10]
          - porkchop[quantity=8]
          - potato[quantity=17]
          5:
          - beetroot[quantity=14]
          - porkchop[quantity=10]
          - potato[quantity=25]
          6:
          - beetroot[quantity=21]
          - porkchop[quantity=13]
          - potato[quantity=34]
          7:
          - beetroot[quantity=29]
          - porkchop[quantity=16]
          - potato[quantity=46]
          8:
          - beetroot[quantity=41]
          - porkchop[quantity=19]
          - potato[quantity=62]
          9:
          - beetroot[quantity=57]
          - porkchop[quantity=23]
          - potato[quantity=83]
          10:
          - beetroot[quantity=80]
          - porkchop[quantity=27]
          - potato[quantity=110]
          11:
          - beetroot[quantity=112]
          - porkchop[quantity=32]
          - potato[quantity=147]
          12:
          - beetroot[quantity=157]
          - porkchop[quantity=38]
          - potato[quantity=195]
          13:
          - beetroot[quantity=220]
          - porkchop[quantity=45]
          - potato[quantity=258]
          14:
          - beetroot[quantity=308]
          - porkchop[quantity=53]
          - potato[quantity=340]
          15:
          - beetroot[quantity=431]
          - porkchop[quantity=61]
          - potato[quantity=447]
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
          - PT_SpawnerCore_Pig[quantity=1]
          2:
          - PT_SpawnerCore_Pig[quantity=2]
          3:
          - PT_SpawnerCore_Pig[quantity=4]
          4:
          - PT_SpawnerCore_Pig[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - baked_potato[quantity=43]
          2:
          - baked_potato[quantity=133]
          3:
          - baked_potato[quantity=273]
          4:
          - baked_potato[quantity=490]
  display name: <&7>Pig <&a>Spawner
  lore:
  - <&f>Mob Type: <&7>Pig
  mechanisms:
    spawner_type: Pig
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Pig|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Pig_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:PIG|PT_Spawner_Pig