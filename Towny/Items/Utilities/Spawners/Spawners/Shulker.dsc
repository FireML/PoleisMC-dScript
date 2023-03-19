PT_Spawner_Shulker:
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
          - stone_button[quantity=9]
          - wither_rose[quantity=12]
          - chorus_fruit[quanitiy=16]
          2:
          - stone_button[quantity=14]
          - wither_rose[quantity=15]
          - chorus_fruit[quanitiy=22]
          3:
          - stone_button[quantity=20]
          - wither_rose[quantity=19]
          - chorus_fruit[quanitiy=29]
          4:
          - stone_button[quantity=28]
          - wither_rose[quantity=22]
          - chorus_fruit[quanitiy=38]
          5:
          - stone_button[quantity=39]
          - wither_rose[quantity=26]
          - chorus_fruit[quanitiy=50]
          6:
          - stone_button[quantity=56]
          - wither_rose[quantity=31]
          - chorus_fruit[quanitiy=64]
          7:
          - stone_button[quantity=78]
          - wither_rose[quantity=37]
          - chorus_fruit[quanitiy=82]
          8:
          - stone_button[quantity=109]
          - wither_rose[quantity=44]
          - chorus_fruit[quanitiy=104]
          9:
          - stone_button[quantity=153]
          - wither_rose[quantity=52]
          - chorus_fruit[quanitiy=132]
          10:
          - stone_button[quantity=214]
          - wither_rose[quantity=61]
          - chorus_fruit[quanitiy=167]
          11:
          - stone_button[quantity=300]
          - wither_rose[quantity=71]
          - chorus_fruit[quanitiy=210]
          12:
          - stone_button[quantity=420]
          - wither_rose[quantity=83]
          - chorus_fruit[quanitiy=264]
          13:
          - stone_button[quantity=588]
          - wither_rose[quantity=96]
          - chorus_fruit[quanitiy=332]
          14:
          - stone_button[quantity=823]
          - wither_rose[quantity=111]
          - chorus_fruit[quanitiy=417]
          15:
          - stone_button[quantity=1152]
          - wither_rose[quantity=128]
          - chorus_fruit[quanitiy=524]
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
          - PT_SpawnerCore_Shulker[quantity=1]
          2:
          - PT_SpawnerCore_Shulker[quantity=3]
          3:
          - PT_SpawnerCore_Shulker[quantity=7]
          4:
          - PT_SpawnerCore_Shulker[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - shulker_shell[quantity=64]
          2:
          - shulker_shell[quantity=198]
          3:
          - shulker_shell[quantity=406]
          4:
          - shulker_shell[quantity=729]
  display name: <&6>Shulker <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Shulker
  mechanisms:
    spawner_type: SHULKER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Shulker|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Shulker_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:SHULKER|PT_Spawner_Shulker
