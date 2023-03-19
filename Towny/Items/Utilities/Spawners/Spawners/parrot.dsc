PT_Spawner_Parrot:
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
          - wheat_seed[quantity=3]
          - feather[quantity=3]
          - potato[quanitiy=4]
          2:
          - wheat_seed[quantity=5]
          - feather[quantity=4]
          - potato[quanitiy=8]
          3:
          - wheat_seed[quantity=7]
          - feather[quantity=6]
          - potato[quanitiy=12]
          4:
          - wheat_seed[quantity=10]
          - feather[quantity=8]
          - potato[quanitiy=17]
          5:
          - wheat_seed[quantity=14]
          - feather[quantity=10]
          - potato[quanitiy=25]
          6:
          - wheat_seed[quantity=21]
          - feather[quantity=13]
          - potato[quanitiy=34]
          7:
          - wheat_seed[quantity=29]
          - feather[quantity=16]
          - potato[quanitiy=46]
          8:
          - wheat_seed[quantity=41]
          - feather[quantity=19]
          - potato[quanitiy=62]
          9:
          - wheat_seed[quantity=57]
          - feather[quantity=23]
          - potato[quanitiy=83]
          10:
          - wheat_seed[quantity=80]
          - feather[quantity=27]
          - potato[quanitiy=110]
          11:
          - wheat_seed[quantity=112]
          - feather[quantity=32]
          - potato[quanitiy=147]
          12:
          - wheat_seed[quantity=157]
          - feather[quantity=38]
          - potato[quanitiy=195]
          13:
          - wheat_seed[quantity=220]
          - feather[quantity=45]
          - potato[quanitiy=258]
          14:
          - wheat_seed[quantity=308]
          - feather[quantity=53]
          - potato[quanitiy=340]
          15:
          - wheat_seed[quantity=431]
          - feather[quantity=61]
          - potato[quanitiy=447]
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
          - PT_SpawnerCore_Parrot[quantity=1]
          2:
          - PT_SpawnerCore_Parrot[quantity=2]
          3:
          - PT_SpawnerCore_Parrot[quantity=4]
          4:
          - PT_SpawnerCore_Parrot[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - pumpkin[quantity=43]
          2:
          - pumpkin[quantity=133]
          3:
          - pumpkin[quantity=273]
          4:
          - pumpkin[quantity=490]
  display name: <&a>Parrot <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Parrot
  mechanisms:
    spawner_type: PARROT
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Parrot|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Parrot_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:PARROT|PT_Spawner_Parrot