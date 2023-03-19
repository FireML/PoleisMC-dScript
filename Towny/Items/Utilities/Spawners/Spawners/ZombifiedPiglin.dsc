PT_Spawner_Zombified_Piglin:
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
          - rotten_flesh[quantity=9]
          - gold_ingot[quantity=12]
          - cooked_porkchop[quanitiy=16]
          2:
          - rotten_flesh[quantity=14]
          - gold_ingot[quantity=15]
          - cooked_porkchop[quanitiy=23]
          3:
          - rotten_flesh[quantity=20]
          - gold_ingot[quantity=19]
          - cooked_porkchop[quanitiy=32]
          4:
          - rotten_flesh[quantity=28]
          - gold_ingot[quantity=22]
          - cooked_porkchop[quanitiy=43]
          5:
          - rotten_flesh[quantity=39]
          - gold_ingot[quantity=26]
          - cooked_porkchop[quanitiy=59]
          6:
          - rotten_flesh[quantity=56]
          - gold_ingot[quantity=31]
          - cooked_porkchop[quanitiy=79]
          7:
          - rotten_flesh[quantity=78]
          - gold_ingot[quantity=37]
          - cooked_porkchop[quanitiy=105]
          8:
          - rotten_flesh[quantity=109]
          - gold_ingot[quantity=44]
          - cooked_porkchop[quanitiy=139]
          9:
          - rotten_flesh[quantity=153]
          - gold_ingot[quantity=52]
          - cooked_porkchop[quanitiy=184]
          10:
          - rotten_flesh[quantity=214]
          - gold_ingot[quantity=61]
          - cooked_porkchop[quanitiy=243]
          11:
          - rotten_flesh[quantity=300]
          - gold_ingot[quantity=71]
          - cooked_porkchop[quanitiy=321]
          12:
          - rotten_flesh[quantity=420]
          - gold_ingot[quantity=83]
          - cooked_porkchop[quanitiy=423]
          13:
          - rotten_flesh[quantity=588]
          - gold_ingot[quantity=96]
          - cooked_porkchop[quanitiy=557]
          14:
          - rotten_flesh[quantity=823]
          - gold_ingot[quantity=111]
          - cooked_porkchop[quanitiy=732]
          15:
          - rotten_flesh[quantity=1152]
          - gold_ingot[quantity=128]
          - cooked_porkchop[quanitiy=960]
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
          - PT_SpawnerCore_Zombified_Piglin[quantity=1]
          2:
          - PT_SpawnerCore_Zombified_Piglin[quantity=3]
          3:
          - PT_SpawnerCore_Zombified_Piglin[quantity=7]
          4:
          - PT_SpawnerCore_Zombified_Piglin[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - gold_nugget[quantity=64]
          2:
          - gold_nugget[quantity=198]
          3:
          - gold_nugget[quantity=406]
          4:
          - gold_nugget[quantity=729]
  display name: <&6>Zombified Piglin <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Zombified Piglin
  mechanisms:
    spawner_type: ZOMBIFIED_PIGLIN
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Zombified_Piglin|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Zombified_Piglin_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:ZOMBIFIED_PIGLIN|PT_Spawner_Zombified_Piglin
