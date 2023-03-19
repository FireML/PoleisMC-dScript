PT_Spawner_Turtle:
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
          - seagrass[quantity=3]
          - turtle_egg[quantity=3]
          - beetroot[quanitiy=4]
          2:
          - seagrass[quantity=5]
          - turtle_egg[quantity=4]
          - beetroot[quanitiy=8]
          3:
          - seagrass[quantity=7]
          - turtle_egg[quantity=6]
          - beetroot[quanitiy=12]
          4:
          - seagrass[quantity=10]
          - turtle_egg[quantity=8]
          - beetroot[quanitiy=17]
          5:
          - seagrass[quantity=14]
          - turtle_egg[quantity=10]
          - beetroot[quanitiy=25]
          6:
          - seagrass[quantity=21]
          - turtle_egg[quantity=13]
          - beetroot[quanitiy=34]
          7:
          - seagrass[quantity=29]
          - turtle_egg[quantity=16]
          - beetroot[quanitiy=46]
          8:
          - seagrass[quantity=41]
          - turtle_egg[quantity=19]
          - beetroot[quanitiy=62]
          9:
          - seagrass[quantity=57]
          - turtle_egg[quantity=23]
          - beetroot[quanitiy=83]
          10:
          - seagrass[quantity=80]
          - turtle_egg[quantity=27]
          - beetroot[quanitiy=110]
          11:
          - seagrass[quantity=112]
          - turtle_egg[quantity=32]
          - beetroot[quanitiy=147]
          12:
          - seagrass[quantity=157]
          - turtle_egg[quantity=38]
          - beetroot[quanitiy=195]
          13:
          - seagrass[quantity=220]
          - turtle_egg[quantity=45]
          - beetroot[quanitiy=258]
          14:
          - seagrass[quantity=308]
          - turtle_egg[quantity=53]
          - beetroot[quanitiy=340]
          15:
          - seagrass[quantity=431]
          - turtle_egg[quantity=61]
          - beetroot[quanitiy=447]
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
          - PT_SpawnerCore_Turtle[quantity=1]
          2:
          - PT_SpawnerCore_Turtle[quantity=2]
          3:
          - PT_SpawnerCore_Turtle[quantity=4]
          4:
          - PT_SpawnerCore_Turtle[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - scute[quantity=43]
          2:
          - scute[quantity=133]
          3:
          - scute[quantity=273]
          4:
          - scute[quantity=490]
  display name: <&a>Turtle <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Turtle
  mechanisms:
    spawner_type: TURTLE
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Turtle|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Turtle_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:TURTLE|PT_Spawner_Turtle