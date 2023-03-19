PT_Spawner_Cat:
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
          - cod[quantity=3]
          - string[quantity=3]
          - baked_potato[quanitiy=4]
          2:
          - cod[quantity=5]
          - string[quantity=4]
          - baked_potato[quanitiy=8]
          3:
          - cod[quantity=7]
          - string[quantity=6]
          - baked_potato[quanitiy=12]
          4:
          - cod[quantity=10]
          - string[quantity=8]
          - baked_potato[quanitiy=17]
          5:
          - cod[quantity=14]
          - string[quantity=10]
          - baked_potato[quanitiy=25]
          6:
          - cod[quantity=21]
          - string[quantity=13]
          - baked_potato[quanitiy=34]
          7:
          - cod[quantity=29]
          - string[quantity=16]
          - baked_potato[quanitiy=46]
          8:
          - cod[quantity=41]
          - string[quantity=19]
          - baked_potato[quanitiy=62]
          9:
          - cod[quantity=57]
          - string[quantity=23]
          - baked_potato[quanitiy=83]
          10:
          - cod[quantity=80]
          - string[quantity=27]
          - baked_potato[quanitiy=110]
          11:
          - cod[quantity=112]
          - string[quantity=32]
          - baked_potato[quanitiy=147]
          12:
          - cod[quantity=157]
          - string[quantity=38]
          - baked_potato[quanitiy=195]
          13:
          - cod[quantity=220]
          - string[quantity=45]
          - baked_potato[quanitiy=258]
          14:
          - cod[quantity=308]
          - string[quantity=53]
          - baked_potato[quanitiy=340]
          15:
          - cod[quantity=431]
          - string[quantity=61]
          - baked_potato[quanitiy=447]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_1[quantity=1]
          - money: 1470
          2:
          - PT_SpawnerShard_1[quantity=2]
          - money: 2205
          3:
          - PT_SpawnerShard_1[quantity=3]
          - money: 3675
          4:
          - PT_SpawnerShard_1[quantity=5]
          - money: 5880
          5:
          - PT_SpawnerShard_1[quantity=8]
          - money: 9555
          6:
          - PT_SpawnerShard_1[quantity=12]
          - money: 15435
          7:
          - PT_SpawnerShard_1[quantity=18]
          - money: 24990
          8:
          - PT_SpawnerShard_1[quantity=27]
          - money: 40425
          9:
          - PT_SpawnerShard_1[quantity=41]
          - money: 65415
          10:
          - PT_SpawnerShard_1[quantity=62]
          - money: 105840
          11:
          - PT_SpawnerShard_1[quantity=93]
          - money: 171255
          12:
          - PT_SpawnerShard_1[quantity=140]
          - money: 277095
          13:
          - PT_SpawnerShard_1[quantity=210]
          - money: 448350
          14:
          - PT_SpawnerShard_1[quantity=315]
          - money: 725445
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Cat[quantity=1]
          2:
          - PT_SpawnerCore_Cat[quantity=2]
          3:
          - PT_SpawnerCore_Cat[quantity=4]
          4:
          - PT_SpawnerCore_Cat[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - white_wool[quantity=43]
          2:
          - white_wool[quantity=133]
          3:
          - white_wool[quantity=273]
          4:
          - white_wool[quantity=490]
  display name: <&a>Cat <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Cat
  mechanisms:
    spawner_type: CAT
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Cat|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Cat_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:CAT|PT_Spawner_Cat