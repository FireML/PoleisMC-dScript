PT_Spawner_Ravager:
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
          - beetroot_seeds[quantity=9]
          - beetroot[quantity=12]
          - cooked_rabbit[quanitiy=16]
          2:
          - beetroot_seeds[quantity=14]
          - beetroot[quantity=15]
          - cooked_rabbit[quanitiy=22]
          3:
          - beetroot_seeds[quantity=20]
          - beetroot[quantity=19]
          - cooked_rabbit[quanitiy=30]
          4:
          - beetroot_seeds[quantity=28]
          - beetroot[quantity=22]
          - cooked_rabbit[quanitiy=40]
          5:
          - beetroot_seeds[quantity=39]
          - beetroot[quantity=26]
          - cooked_rabbit[quanitiy=53]
          6:
          - beetroot_seeds[quantity=56]
          - beetroot[quantity=31]
          - cooked_rabbit[quanitiy=68]
          7:
          - beetroot_seeds[quantity=78]
          - beetroot[quantity=37]
          - cooked_rabbit[quanitiy=87]
          8:
          - beetroot_seeds[quantity=109]
          - beetroot[quantity=44]
          - cooked_rabbit[quanitiy=110]
          9:
          - beetroot_seeds[quantity=153]
          - beetroot[quantity=52]
          - cooked_rabbit[quanitiy=139]
          10:
          - beetroot_seeds[quantity=214]
          - beetroot[quantity=61]
          - cooked_rabbit[quanitiy=175]
          11:
          - beetroot_seeds[quantity=300]
          - beetroot[quantity=71]
          - cooked_rabbit[quanitiy=220]
          12:
          - beetroot_seeds[quantity=420]
          - beetroot[quantity=83]
          - cooked_rabbit[quanitiy=275]
          13:
          - beetroot_seeds[quantity=588]
          - beetroot[quantity=96]
          - cooked_rabbit[quanitiy=344]
          14:
          - beetroot_seeds[quantity=823]
          - beetroot[quantity=111]
          - cooked_rabbit[quanitiy=430]
          15:
          - beetroot_seeds[quantity=1152]
          - beetroot[quantity=128]
          - cooked_rabbit[quanitiy=536]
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
          - PT_SpawnerCore_Ravager[quantity=1]
          2:
          - PT_SpawnerCore_Ravager[quantity=3]
          3:
          - PT_SpawnerCore_Ravager[quantity=7]
          4:
          - PT_SpawnerCore_Ravager[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - redstone[quantity=64]
          2:
          - redstone[quantity=198]
          3:
          - redstone[quantity=406]
          4:
          - redstone[quantity=729]
  display name: <&6>Ravager <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Ravager
  mechanisms:
    spawner_type: RAVAGER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Ravager|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Ravager_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:RAVAGER|PT_Spawner_Ravager