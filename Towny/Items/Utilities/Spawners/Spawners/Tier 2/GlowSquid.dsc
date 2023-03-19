PT_Spawner_Glow_Squid:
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
          - kelp[quantity=5]
          - glow_ink_sac[quantity=6]
          - cooked_mutton[quanitiy=8]
          2:
          - kelp[quantity=8]
          - glow_ink_sac[quantity=8]
          - cooked_mutton[quanitiy=13]
          3:
          - kelp[quantity=11]
          - glow_ink_sac[quantity=10]
          - cooked_mutton[quanitiy=19]
          4:
          - kelp[quantity=15]
          - glow_ink_sac[quantity=13]
          - cooked_mutton[quanitiy=26]
          5:
          - kelp[quantity=21]
          - glow_ink_sac[quantity=16]
          - cooked_mutton[quanitiy=37]
          6:
          - kelp[quantity=30]
          - glow_ink_sac[quantity=19]
          - cooked_mutton[quanitiy=50]
          7:
          - kelp[quantity=42]
          - glow_ink_sac[quantity=23]
          - cooked_mutton[quanitiy=67]
          8:
          - kelp[quantity=59]
          - glow_ink_sac[quantity=27]
          - cooked_mutton[quanitiy=89]
          9:
          - kelp[quantity=83]
          - glow_ink_sac[quantity=32]
          - cooked_mutton[quanitiy=118]
          10:
          - kelp[quantity=116]
          - glow_ink_sac[quantity=38]
          - cooked_mutton[quanitiy=156]
          11:
          - kelp[quantity=162]
          - glow_ink_sac[quantity=45]
          - cooked_mutton[quanitiy=207]
          12:
          - kelp[quantity=227]
          - glow_ink_sac[quantity=53]
          - cooked_mutton[quanitiy=274]
          13:
          - kelp[quantity=318]
          - glow_ink_sac[quantity=62]
          - cooked_mutton[quanitiy=361]
          14:
          - kelp[quantity=445]
          - glow_ink_sac[quantity=72]
          - cooked_mutton[quanitiy=475]
          15:
          - kelp[quantity=623]
          - glow_ink_sac[quantity=83]
          - cooked_mutton[quanitiy=624]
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
          - PT_SpawnerCore_Glow_Squid[quantity=1]
          2:
          - PT_SpawnerCore_Glow_Squid[quantity=3]
          3:
          - PT_SpawnerCore_Glow_Squid[quantity=6]
          4:
          - PT_SpawnerCore_Glow_Squid[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - sea_pickle[quantity=48]
          2:
          - sea_pickle[quantity=149]
          3:
          - sea_pickle[quantity=305]
          4:
          - sea_pickle[quantity=547]
  display name: <&9>Glow Squid <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Glow Squid
  mechanisms:
    spawner_type: GLOW_SQUID
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Glow_Squid|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Glow_Squid_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:GLOW_SQUID|PT_Spawner_Glow_Squid