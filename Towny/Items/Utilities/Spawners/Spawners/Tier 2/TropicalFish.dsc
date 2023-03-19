PT_Spawner_Tropical_Fish:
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
          - cocoa_beans[quantity=5]
          - dried_kelp[quantity=6]
          - cookie[quanitiy=8]
          2:
          - cocoa_beans[quantity=8]
          - dried_kelp[quantity=8]
          - cookie[quanitiy=9]
          3:
          - cocoa_beans[quantity=11]
          - dried_kelp[quantity=10]
          - cookie[quanitiy=11]
          4:
          - cocoa_beans[quantity=15]
          - dried_kelp[quantity=13]
          - cookie[quanitiy=13]
          5:
          - cocoa_beans[quantity=21]
          - dried_kelp[quantity=16]
          - cookie[quanitiy=15]
          6:
          - cocoa_beans[quantity=30]
          - dried_kelp[quantity=19]
          - cookie[quanitiy=18]
          7:
          - cocoa_beans[quantity=42]
          - dried_kelp[quantity=23]
          - cookie[quanitiy=21]
          8:
          - cocoa_beans[quantity=59]
          - dried_kelp[quantity=27]
          - cookie[quanitiy=25]
          9:
          - cocoa_beans[quantity=83]
          - dried_kelp[quantity=32]
          - cookie[quanitiy=29]
          10:
          - cocoa_beans[quantity=116]
          - dried_kelp[quantity=38]
          - cookie[quanitiy=35]
          11:
          - cocoa_beans[quantity=162]
          - dried_kelp[quantity=45]
          - cookie[quanitiy=41]
          12:
          - cocoa_beans[quantity=227]
          - dried_kelp[quantity=53]
          - cookie[quanitiy=48]
          13:
          - cocoa_beans[quantity=318]
          - dried_kelp[quantity=62]
          - cookie[quanitiy=57]
          14:
          - cocoa_beans[quantity=445]
          - dried_kelp[quantity=72]
          - cookie[quanitiy=68]
          15:
          - cocoa_beans[quantity=623]
          - dried_kelp[quantity=83]
          - cookie[quanitiy=80]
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
          - PT_SpawnerCore_Tropical_Fish[quantity=1]
          2:
          - PT_SpawnerCore_Tropical_Fish[quantity=3]
          3:
          - PT_SpawnerCore_Tropical_Fish[quantity=6]
          4:
          - PT_SpawnerCore_Tropical_Fish[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - tropical_fish[quantity=48]
          2:
          - tropical_fish[quantity=149]
          3:
          - tropical_fish[quantity=305]
          4:
          - tropical_fish[quantity=547]
  display name: <&9>Tropical Fish <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Tropical Fish
  mechanisms:
    spawner_type: TROPICAL_FISH
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Tropical_Fish|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Tropical_Fish_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:TROPICAL_FISH|PT_Spawner_Tropical_Fish