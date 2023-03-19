PT_Spawner_PolarBear:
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
      # initial spawn delay|minimum spawn delay|maximum spawn delay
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
          - packed_ice[quantity=3]
          - cod[quantity=3]
          - tropical_fish[quantity=3]
          2:
          - packed_ice[quantity=5]
          - cod[quantity=4]
          - tropical_fish[quantity=7]
          3:
          - packed_ice[quantity=7]
          - cod[quantity=6]
          - tropical_fish[quantity=11]
          4:
          - packed_ice[quantity=10]
          - cod[quantity=8]
          - tropical_fish[quantity=16]
          5:
          - packed_ice[quantity=14]
          - cod[quantity=10]
          - tropical_fish[quantity=23]
          6:
          - packed_ice[quantity=21]
          - cod[quantity=13]
          - tropical_fish[quantity=31]
          7:
          - packed_ice[quantity=29]
          - cod[quantity=16]
          - tropical_fish[quantity=41]
          8:
          - packed_ice[quantity=41]
          - cod[quantity=19]
          - tropical_fish[quantity=53]
          9:
          - packed_ice[quantity=57]
          - cod[quantity=23]
          - tropical_fish[quantity=68]
          10:
          - packed_ice[quantity=80]
          - cod[quantity=27]
          - tropical_fish[quantity=87]
          11:
          - packed_ice[quantity=112]
          - cod[quantity=32]
          - tropical_fish[quantity=110]
          12:
          - packed_ice[quantity=157]
          - cod[quantity=38]
          - tropical_fish[quantity=139]
          13:
          - packed_ice[quantity=220]
          - cod[quantity=45]
          - tropical_fish[quantity=175]
          14:
          - packed_ice[quantity=308]
          - cod[quantity=53]
          - tropical_fish[quantity=221]
          15:
          - packed_ice[quantity=431]
          - cod[quantity=61]
          - tropical_fish[quantity=277]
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
          - PT_SpawnerCore_PolarBear[quantity=1]
          2:
          - PT_SpawnerCore_PolarBear[quantity=2]
          3:
          - PT_SpawnerCore_PolarBear[quantity=4]
          4:
          - PT_SpawnerCore_PolarBear[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - salmon[quantity=43]
          2:
          - salmon[quantity=133]
          3:
          - salmon[quantity=273]
          4:
          - salmon[quantity=490]
  display name: <&7>Polar Bear <&a>Spawner
  lore:
  - <&f>Mob Type: <&7>Polar Bear
  mechanisms:
    spawner_type: POLAR_BEAR
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_PolarBear|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_PolarBear_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:POLAR_BEAR|PT_Spawner_PolarBear