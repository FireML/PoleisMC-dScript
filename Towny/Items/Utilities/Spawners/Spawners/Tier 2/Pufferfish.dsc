PT_Spawner_Pufferfish:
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
          - beetroot_seeds[quantity=5]
          - kelp[quantity=6]
          - baked_potato[quanitiy=8]
          2:
          - beetroot_seeds[quantity=8]
          - kelp[quantity=8]
          - baked_potato[quanitiy=13]
          3:
          - beetroot_seeds[quantity=11]
          - kelp[quantity=10]
          - baked_potato[quanitiy=19]
          4:
          - beetroot_seeds[quantity=15]
          - kelp[quantity=13]
          - baked_potato[quanitiy=26]
          5:
          - beetroot_seeds[quantity=21]
          - kelp[quantity=16]
          - baked_potato[quanitiy=37]
          6:
          - beetroot_seeds[quantity=30]
          - kelp[quantity=19]
          - baked_potato[quanitiy=50]
          7:
          - beetroot_seeds[quantity=42]
          - kelp[quantity=23]
          - baked_potato[quanitiy=67]
          8:
          - beetroot_seeds[quantity=59]
          - kelp[quantity=27]
          - baked_potato[quanitiy=89]
          9:
          - beetroot_seeds[quantity=83]
          - kelp[quantity=32]
          - baked_potato[quanitiy=118]
          10:
          - beetroot_seeds[quantity=116]
          - kelp[quantity=38]
          - baked_potato[quanitiy=156]
          11:
          - beetroot_seeds[quantity=162]
          - kelp[quantity=45]
          - baked_potato[quanitiy=207]
          12:
          - beetroot_seeds[quantity=227]
          - kelp[quantity=53]
          - baked_potato[quanitiy=274]
          13:
          - beetroot_seeds[quantity=318]
          - kelp[quantity=62]
          - baked_potato[quanitiy=361]
          14:
          - beetroot_seeds[quantity=445]
          - kelp[quantity=72]
          - baked_potato[quanitiy=475]
          15:
          - beetroot_seeds[quantity=623]
          - kelp[quantity=83]
          - baked_potato[quanitiy=624]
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
          - PT_SpawnerCore_Pufferfish[quantity=1]
          2:
          - PT_SpawnerCore_Pufferfish[quantity=3]
          3:
          - PT_SpawnerCore_Pufferfish[quantity=6]
          4:
          - PT_SpawnerCore_Pufferfish[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - pufferfish[quantity=48]
          2:
          - pufferfish[quantity=149]
          3:
          - pufferfish[quantity=305]
          4:
          - pufferfish[quantity=547]
  display name: <&9>Pufferfish <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Pufferfish
  mechanisms:
    spawner_type: PUFFERFISH
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Pufferfish|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Pufferfish_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:PUFFERFISH|PT_Spawner_Pufferfish
