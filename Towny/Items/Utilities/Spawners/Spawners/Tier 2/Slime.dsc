PT_Spawner_Slime:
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
          - oak_log[quantity=5]
          - string[quantity=6]
          - tropical_fish[quanitiy=8]
          2:
          - carrot[quantity=8]
          - string[quantity=8]
          - tropical_fish[quanitiy=12]
          3:
          - carrot[quantity=11]
          - string[quantity=10]
          - tropical_fish[quanitiy=17]
          4:
          - carrot[quantity=15]
          - string[quantity=13]
          - tropical_fish[quanitiy=24]
          5:
          - carrot[quantity=21]
          - string[quantity=16]
          - tropical_fish[quanitiy=33]
          6:
          - carrot[quantity=30]
          - string[quantity=19]
          - tropical_fish[quanitiy=43]
          7:
          - carrot[quantity=42]
          - string[quantity=23]
          - tropical_fish[quanitiy=56]
          8:
          - carrot[quantity=59]
          - string[quantity=27]
          - tropical_fish[quanitiy=72]
          9:
          - carrot[quantity=83]
          - string[quantity=32]
          - tropical_fish[quanitiy=92]
          10:
          - carrot[quantity=116]
          - string[quantity=38]
          - tropical_fish[quanitiy=117]
          11:
          - carrot[quantity=162]
          - string[quantity=45]
          - tropical_fish[quanitiy=148]
          12:
          - carrot[quantity=227]
          - string[quantity=53]
          - tropical_fish[quanitiy=186]
          13:
          - carrot[quantity=318]
          - string[quantity=62]
          - tropical_fish[quanitiy=233]
          14:
          - carrot[quantity=445]
          - string[quantity=72]
          - tropical_fish[quanitiy=292]
          15:
          - carrot[quantity=623]
          - string[quantity=83]
          - tropical_fish[quanitiy=365]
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
          - PT_SpawnerCore_Slime[quantity=1]
          2:
          - PT_SpawnerCore_Slime[quantity=3]
          3:
          - PT_SpawnerCore_Slime[quantity=6]
          4:
          - PT_SpawnerCore_Slime[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - slime_ball[quantity=48]
          2:
          - slime_ball[quantity=149]
          3:
          - slime_ball[quantity=305]
          4:
          - slime_ball[quantity=547]
  display name: <&9>Slime <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Slime
  mechanisms:
    spawner_type: SLIME
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Slime|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Slime_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SLIME|PT_Spawner_Slime
