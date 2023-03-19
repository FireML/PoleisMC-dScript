PT_Spawner_Skeleton:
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
          - soul_sand[quantity=5]
          - arrow[quantity=6]
          - cooked_beef[quanitiy=8]
          2:
          - soul_sand[quantity=8]
          - arrow[quantity=8]
          - cooked_beef[quanitiy=13]
          3:
          - soul_sand[quantity=11]
          - arrow[quantity=10]
          - cooked_beef[quanitiy=19]
          4:
          - soul_sand[quantity=15]
          - arrow[quantity=13]
          - cooked_beef[quanitiy=26]
          5:
          - soul_sand[quantity=21]
          - arrow[quantity=16]
          - cooked_beef[quanitiy=37]
          6:
          - soul_sand[quantity=30]
          - arrow[quantity=19]
          - cooked_beef[quanitiy=50]
          7:
          - soul_sand[quantity=42]
          - arrow[quantity=23]
          - cooked_beef[quanitiy=67]
          8:
          - soul_sand[quantity=59]
          - arrow[quantity=27]
          - cooked_beef[quanitiy=89]
          9:
          - soul_sand[quantity=83]
          - arrow[quantity=32]
          - cooked_beef[quanitiy=118]
          10:
          - soul_sand[quantity=116]
          - arrow[quantity=38]
          - cooked_beef[quanitiy=156]
          11:
          - soul_sand[quantity=162]
          - arrow[quantity=45]
          - cooked_beef[quanitiy=207]
          12:
          - soul_sand[quantity=227]
          - arrow[quantity=53]
          - cooked_beef[quanitiy=274]
          13:
          - soul_sand[quantity=318]
          - arrow[quantity=62]
          - cooked_beef[quanitiy=361]
          14:
          - soul_sand[quantity=445]
          - arrow[quantity=72]
          - cooked_beef[quanitiy=475]
          15:
          - soul_sand[quantity=623]
          - arrow[quantity=83]
          - cooked_beef[quanitiy=624]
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
          - PT_SpawnerCore_Skeleton[quantity=1]
          2:
          - PT_SpawnerCore_Skeleton[quantity=3]
          3:
          - PT_SpawnerCore_Skeleton[quantity=6]
          4:
          - PT_SpawnerCore_Skeleton[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - bone[quantity=48]
          2:
          - bone[quantity=149]
          3:
          - bone[quantity=305]
          4:
          - bone[quantity=547]
  display name: <&9>Skeleton <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Skeleton
  mechanisms:
    spawner_type: SKELETON
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Skeleton|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Skeleton_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SKELETON|PT_Spawner_Skeleton
