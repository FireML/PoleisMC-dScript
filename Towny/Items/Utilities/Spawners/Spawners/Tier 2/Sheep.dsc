PT_Spawner_Sheep:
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
          - wheat[quantity=5]
          - mutton[quantity=6]
          - beetroot[quanitiy=8]
          2:
          - wheat[quantity=8]
          - mutton[quantity=8]
          - beetroot[quanitiy=13]
          3:
          - wheat[quantity=11]
          - mutton[quantity=10]
          - beetroot[quanitiy=19]
          4:
          - wheat[quantity=15]
          - mutton[quantity=13]
          - beetroot[quanitiy=26]
          5:
          - wheat[quantity=21]
          - mutton[quantity=16]
          - beetroot[quanitiy=37]
          6:
          - wheat[quantity=30]
          - mutton[quantity=19]
          - beetroot[quanitiy=50]
          7:
          - wheat[quantity=42]
          - mutton[quantity=23]
          - beetroot[quanitiy=67]
          8:
          - wheat[quantity=59]
          - mutton[quantity=27]
          - beetroot[quanitiy=89]
          9:
          - wheat[quantity=83]
          - mutton[quantity=32]
          - beetroot[quanitiy=118]
          10:
          - wheat[quantity=116]
          - mutton[quantity=38]
          - beetroot[quanitiy=156]
          11:
          - wheat[quantity=162]
          - mutton[quantity=45]
          - beetroot[quanitiy=207]
          12:
          - wheat[quantity=227]
          - mutton[quantity=53]
          - beetroot[quanitiy=274]
          13:
          - wheat[quantity=318]
          - mutton[quantity=62]
          - beetroot[quanitiy=361]
          14:
          - wheat[quantity=445]
          - mutton[quantity=72]
          - beetroot[quanitiy=475]
          15:
          - wheat[quantity=623]
          - mutton[quantity=83]
          - beetroot[quanitiy=624]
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
          - PT_SpawnerCore_Sheep[quantity=1]
          2:
          - PT_SpawnerCore_Sheep[quantity=3]
          3:
          - PT_SpawnerCore_Sheep[quantity=6]
          4:
          - PT_SpawnerCore_Sheep[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - cyan_wool[quantity=48]
          2:
          - cyan_wool[quantity=149]
          3:
          - cyan_wool[quantity=305]
          4:
          - cyan_wool[quantity=547]
  display name: <&9>Sheep <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Sheep
  mechanisms:
    spawner_type: SHEEP
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Sheep|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Sheep_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SHEEP|PT_Spawner_Sheep
