PT_Spawner_Rabbit:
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
          - rabbit[quantity=5]
          - rabbit_hide[quantity=6]
          - carrot[quanitiy=8]
          2:
          - rabbit[quantity=8]
          - rabbit_hide[quantity=8]
          - carrot[quanitiy=13]
          3:
          - rabbit[quantity=11]
          - rabbit_hide[quantity=10]
          - carrot[quanitiy=19]
          4:
          - rabbit[quantity=15]
          - rabbit_hide[quantity=13]
          - carrot[quanitiy=26]
          5:
          - rabbit[quantity=21]
          - rabbit_hide[quantity=16]
          - carrot[quanitiy=37]
          6:
          - rabbit[quantity=30]
          - rabbit_hide[quantity=19]
          - carrot[quanitiy=50]
          7:
          - rabbit[quantity=42]
          - rabbit_hide[quantity=23]
          - carrot[quanitiy=67]
          8:
          - rabbit[quantity=59]
          - rabbit_hide[quantity=27]
          - carrot[quanitiy=89]
          9:
          - rabbit[quantity=83]
          - rabbit_hide[quantity=32]
          - carrot[quanitiy=118]
          10:
          - rabbit[quantity=116]
          - rabbit_hide[quantity=38]
          - carrot[quanitiy=156]
          11:
          - rabbit[quantity=162]
          - rabbit_hide[quantity=45]
          - carrot[quanitiy=207]
          12:
          - rabbit[quantity=227]
          - rabbit_hide[quantity=53]
          - carrot[quanitiy=274]
          13:
          - rabbit[quantity=318]
          - rabbit_hide[quantity=62]
          - carrot[quanitiy=361]
          14:
          - rabbit[quantity=445]
          - rabbit_hide[quantity=72]
          - carrot[quanitiy=475]
          15:
          - rabbit[quantity=623]
          - rabbit_hide[quantity=83]
          - carrot[quanitiy=624]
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
          - PT_SpawnerCore_Rabbit[quantity=1]
          2:
          - PT_SpawnerCore_Rabbit[quantity=3]
          3:
          - PT_SpawnerCore_Rabbit[quantity=6]
          4:
          - PT_SpawnerCore_Rabbit[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - rabbit_foot[quantity=48]
          2:
          - rabbit_foot[quantity=149]
          3:
          - rabbit_foot[quantity=305]
          4:
          - rabbit_foot[quantity=547]
  display name: <&9>Rabbit <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Rabbit
  mechanisms:
    spawner_type: RABBIT
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Rabbit|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Rabbit_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:RABBIT|PT_Spawner_Rabbit
