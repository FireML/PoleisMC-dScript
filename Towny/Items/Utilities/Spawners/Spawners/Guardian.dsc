PT_Spawner_Guardian:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_3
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
          - prismarine_shard[quantity=7]
          - cod[quantity=9]
          - pufferfish[quanitiy=12]
          2:
          - prismarine_shard[quantity=11]
          - cod[quantity=11]
          - pufferfish[quanitiy=17]
          3:
          - prismarine_shard[quantity=15]
          - cod[quantity=14]
          - pufferfish[quanitiy=24]
          4:
          - prismarine_shard[quantity=21]
          - cod[quantity=17]
          - pufferfish[quanitiy=32]
          5:
          - prismarine_shard[quantity=29]
          - cod[quantity=21]
          - pufferfish[quanitiy=43]
          6:
          - prismarine_shard[quantity=42]
          - cod[quantity=25]
          - pufferfish[quanitiy=56]
          7:
          - prismarine_shard[quantity=59]
          - cod[quantity=30]
          - pufferfish[quanitiy=72]
          8:
          - prismarine_shard[quantity=83]
          - cod[quantity=38]
          - pufferfish[quanitiy=92]
          9:
          - prismarine_shard[quantity=116]
          - cod[quantity=42]
          - pufferfish[quanitiy=117]
          10:
          - prismarine_shard[quantity=162]
          - cod[quantity=49]
          - pufferfish[quanitiy=148]
          11:
          - prismarine_shard[quantity=227]
          - cod[quantity=57]
          - pufferfish[quanitiy=186]
          12:
          - prismarine_shard[quantity=318]
          - cod[quantity=67]
          - pufferfish[quanitiy=233]
          13:
          - prismarine_shard[quantity=445]
          - cod[quantity=78]
          - pufferfish[quanitiy=291]
          14:
          - prismarine_shard[quantity=623]
          - cod[quantity=91]
          - pufferfish[quanitiy=364]
          15:
          - prismarine_shard[quantity=872]
          - cod[quantity=105]
          - pufferfish[quanitiy=454]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_3[quantity=1]
          - money: 2350
          2:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          - money: 3525
          3:
          - PT_SpawnerShard_3[quantity=4]
          - PT_SpawnerShard_2[quantity=2]
          - money: 5875
          4:
          - PT_SpawnerShard_3[quantity=7]
          - PT_SpawnerShard_2[quantity=4]
          - money: 9400
          5:
          - PT_SpawnerShard_3[quantity=11]
          - PT_SpawnerShard_2[quantity=7]
          - money: 15275
          6:
          - PT_SpawnerShard_3[quantity=17]
          - PT_SpawnerShard_2[quantity=11]
          - money: 24675
          7:
          - PT_SpawnerShard_3[quantity=22]
          - PT_SpawnerShard_2[quantity=14]
          - money: 39950
          8:
          - PT_SpawnerShard_3[quantity=29]
          - PT_SpawnerShard_2[quantity=19]
          - money: 64625
          9:
          - PT_SpawnerShard_3[quantity=40]
          - PT_SpawnerShard_2[quantity=26]
          - money: 104575
          10:
          - PT_SpawnerShard_3[quantity=57]
          - PT_SpawnerShard_2[quantity=37]
          - money: 169200
          11:
          - PT_SpawnerShard_3[quantity=83]
          - PT_SpawnerShard_2[quantity=53]
          - money: 273775
          12:
          - PT_SpawnerShard_3[quantity=122]
          - PT_SpawnerShard_2[quantity=77]
          - money: 442975
          13:
          - PT_SpawnerShard_3[quantity=182]
          - PT_SpawnerShard_2[quantity=114]
          - money: 716750
          14:
          - PT_SpawnerShard_3[quantity=274]
          - PT_SpawnerShard_2[quantity=169]
          - money: 1159725
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Guardian[quantity=1]
          2:
          - PT_SpawnerCore_Guardian[quantity=3]
          3:
          - PT_SpawnerCore_Guardian[quantity=7]
          4:
          - PT_SpawnerCore_Guardian[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - prismarine_crystal[quantity=64]
          2:
          - prismarine_crystal[quantity=198]
          3:
          - prismarine_crystal[quantity=406]
          4:
          - prismarine_crystal[quantity=729]
  display name: <&d>Guardian <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Guardian
  mechanisms:
    spawner_type: GUARDIAN
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Guardian|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Guardian_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:GUARDIAN|PT_Spawner_Guardian
