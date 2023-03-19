PT_Spawner_Evoker:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_4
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
          - dark_oak_log[quantity=9]
          - emerald[quantity=12]
          - pufferfish[quanitiy=16]
          2:
          - dark_oak_log[quantity=14]
          - emerald[quantity=15]
          - pufferfish[quanitiy=22]
          3:
          - dark_oak_log[quantity=20]
          - emerald[quantity=19]
          - pufferfish[quanitiy=30]
          4:
          - dark_oak_log[quantity=28]
          - emerald[quantity=22]
          - pufferfish[quanitiy=40]
          5:
          - dark_oak_log[quantity=39]
          - emerald[quantity=26]
          - pufferfish[quanitiy=53]
          6:
          - dark_oak_log[quantity=56]
          - emerald[quantity=31]
          - pufferfish[quanitiy=68]
          7:
          - dark_oak_log[quantity=78]
          - emerald[quantity=37]
          - pufferfish[quanitiy=87]
          8:
          - dark_oak_log[quantity=109]
          - emerald[quantity=44]
          - pufferfish[quanitiy=110]
          9:
          - dark_oak_log[quantity=153]
          - emerald[quantity=52]
          - pufferfish[quanitiy=139]
          10:
          - dark_oak_log[quantity=214]
          - emerald[quantity=61]
          - pufferfish[quanitiy=175]
          11:
          - dark_oak_log[quantity=300]
          - emerald[quantity=71]
          - pufferfish[quanitiy=220]
          12:
          - dark_oak_log[quantity=420]
          - emerald[quantity=83]
          - pufferfish[quanitiy=275]
          13:
          - dark_oak_log[quantity=588]
          - emerald[quantity=96]
          - pufferfish[quanitiy=344]
          14:
          - dark_oak_log[quantity=823]
          - emerald[quantity=111]
          - pufferfish[quanitiy=430]
          15:
          - dark_oak_log[quantity=1152]
          - emerald[quantity=128]
          - pufferfish[quanitiy=536]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=1]
          - money: 3500
          2:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerShard_3[quantity=1]
          - money: 5250
          3:
          - PT_SpawnerShard_4[quantity=4]
          - PT_SpawnerShard_3[quantity=2]
          - money: 8750
          4:
          - PT_SpawnerShard_4[quantity=7]
          - PT_SpawnerShard_3[quantity=4]
          - money: 14000
          5:
          - PT_SpawnerShard_4[quantity=11]
          - PT_SpawnerShard_3[quantity=7]
          - money: 22750
          6:
          - PT_SpawnerShard_4[quantity=18]
          - PT_SpawnerShard_3[quantity=11]
          - money: 36750
          7:
          - PT_SpawnerShard_4[quantity=28]
          - PT_SpawnerShard_3[quantity=17]
          - money: 59500
          8:
          - PT_SpawnerShard_4[quantity=44]
          - PT_SpawnerShard_3[quantity=26]
          - money: 96250
          9:
          - PT_SpawnerShard_4[quantity=69]
          - PT_SpawnerShard_3[quantity=40]
          - money: 155750
          10:
          - PT_SpawnerShard_4[quantity=107]
          - PT_SpawnerShard_3[quantity=61]
          - money: 252000
          11:
          - PT_SpawnerShard_4[quantity=166]
          - PT_SpawnerShard_3[quantity=93]
          - money: 407750
          12:
          - PT_SpawnerShard_4[quantity=258]
          - PT_SpawnerShard_3[quantity=141]
          - money: 659750
          13:
          - PT_SpawnerShard_4[quantity=400]
          - PT_SpawnerShard_3[quantity=213]
          - money: 1067500
          14:
          - PT_SpawnerShard_4[quantity=620]
          - PT_SpawnerShard_3[quantity=320]
          - money: 1727250
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Evoker[quantity=1]
          2:
          - PT_SpawnerCore_Evoker[quantity=3]
          3:
          - PT_SpawnerCore_Evoker[quantity=7]
          4:
          - PT_SpawnerCore_Evoker[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - copper_block[quantity=64]
          2:
          - copper_block[quantity=198]
          3:
          - copper_block[quantity=406]
          4:
          - copper_block[quantity=729]
  display name: <&6>Evoker <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Evoker
  mechanisms:
    spawner_type: EVOKER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Evoker|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Evoker_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:EVOKER|PT_Spawner_Evoker
