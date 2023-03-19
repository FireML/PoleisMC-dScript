PT_Spawner_Mushroom_ Cow:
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
          - leather[quantity=6]
          - bread[quanitiy=8]
          2:
          - wheat[quantity=8]
          - leather[quantity=8]
          - bread[quanitiy=13]
          3:
          - wheat[quantity=11]
          - leather[quantity=10]
          - bread[quanitiy=19]
          4:
          - wheat[quantity=15]
          - leather[quantity=13]
          - bread[quanitiy=26]
          5:
          - wheat[quantity=21]
          - leather[quantity=16]
          - bread[quanitiy=37]
          6:
          - wheat[quantity=30]
          - leather[quantity=19]
          - bread[quanitiy=50]
          7:
          - wheat[quantity=42]
          - leather[quantity=23]
          - bread[quanitiy=67]
          8:
          - wheat[quantity=59]
          - leather[quantity=27]
          - bread[quanitiy=89]
          9:
          - wheat[quantity=83]
          - leather[quantity=32]
          - bread[quanitiy=118]
          10:
          - wheat[quantity=116]
          - leather[quantity=38]
          - bread[quanitiy=156]
          11:
          - wheat[quantity=162]
          - leather[quantity=45]
          - bread[quanitiy=207]
          12:
          - wheat[quantity=227]
          - leather[quantity=53]
          - bread[quanitiy=274]
          13:
          - wheat[quantity=318]
          - leather[quantity=62]
          - bread[quanitiy=361]
          14:
          - wheat[quantity=445]
          - leather[quantity=72]
          - bread[quanitiy=475]
          15:
          - wheat[quantity=623]
          - leather[quantity=83]
          - bread[quanitiy=624]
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
          - PT_SpawnerCore_Mushroom_ Cow[quantity=1]
          2:
          - PT_SpawnerCore_Mushroom_ Cow[quantity=3]
          3:
          - PT_SpawnerCore_Mushroom_ Cow[quantity=6]
          4:
          - PT_SpawnerCore_Mushroom_ Cow[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - beef[quantity=48]
          2:
          - beef[quantity=149]
          3:
          - beef[quantity=305]
          4:
          - beef[quantity=547]
  display name: <&9>Mooshroom Cow <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Mooshroom Cow
  mechanisms:
    spawner_type: MUSHROOM_COW
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Mushroom_ Cow|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Mushroom_ Cow_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:MUSHROOM_COW|PT_Spawner_Mushroom_ Cow
