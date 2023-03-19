PT_Spawner_Ghast:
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
          - netherrack[quantity=9]
          - ghast_tear[quantity=12]
          - cooked_rabbit[quanitiy=16]
          2:
          - netherrack[quantity=14]
          - ghast_tear[quantity=15]
          - cooked_rabbit[quanitiy=22]
          3:
          - netherrack[quantity=20]
          - ghast_tear[quantity=19]
          - cooked_rabbit[quanitiy=30]
          4:
          - netherrack[quantity=28]
          - ghast_tear[quantity=22]
          - cooked_rabbit[quanitiy=40]
          5:
          - netherrack[quantity=39]
          - ghast_tear[quantity=26]
          - cooked_rabbit[quanitiy=53]
          6:
          - netherrack[quantity=56]
          - ghast_tear[quantity=31]
          - cooked_rabbit[quanitiy=68]
          7:
          - netherrack[quantity=78]
          - ghast_tear[quantity=37]
          - cooked_rabbit[quanitiy=87]
          8:
          - netherrack[quantity=109]
          - ghast_tear[quantity=44]
          - cooked_rabbit[quanitiy=110]
          9:
          - netherrack[quantity=153]
          - ghast_tear[quantity=52]
          - cooked_rabbit[quanitiy=139]
          10:
          - netherrack[quantity=214]
          - ghast_tear[quantity=61]
          - cooked_rabbit[quanitiy=175]
          11:
          - netherrack[quantity=300]
          - ghast_tear[quantity=71]
          - cooked_rabbit[quanitiy=220]
          12:
          - netherrack[quantity=420]
          - ghast_tear[quantity=83]
          - cooked_rabbit[quanitiy=275]
          13:
          - netherrack[quantity=588]
          - ghast_tear[quantity=96]
          - cooked_rabbit[quanitiy=344]
          14:
          - netherrack[quantity=823]
          - ghast_tear[quantity=111]
          - cooked_rabbit[quanitiy=430]
          15:
          - netherrack[quantity=1152]
          - ghast_tear[quantity=128]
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
          - PT_SpawnerCore_Ghast[quantity=1]
          2:
          - PT_SpawnerCore_Ghast[quantity=3]
          3:
          - PT_SpawnerCore_Ghast[quantity=7]
          4:
          - PT_SpawnerCore_Ghast[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - gunpowder[quantity=64]
          2:
          - gunpowder[quantity=198]
          3:
          - gunpowder[quantity=406]
          4:
          - gunpowder[quantity=729]
  display name: <&6>Ghast <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Ghast
  mechanisms:
    spawner_type: GHAST
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Ghast|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Ghast_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:GHAST|PT_Spawner_Ghast
