PT_Spawner_Wither_Skeleton:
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
          - arrow[quantity=9]
          - wither_skeleton_skull[quantity=12]
          - tropical_fish[quanitiy=16]
          2:
          - arrow[quantity=14]
          - wither_skeleton_skull[quantity=15]
          - tropical_fish[quanitiy=22]
          3:
          - arrow[quantity=20]
          - wither_skeleton_skull[quantity=19]
          - tropical_fish[quanitiy=30]
          4:
          - arrow[quantity=28]
          - wither_skeleton_skull[quantity=22]
          - tropical_fish[quanitiy=40]
          5:
          - arrow[quantity=39]
          - wither_skeleton_skull[quantity=26]
          - tropical_fish[quanitiy=53]
          6:
          - arrow[quantity=56]
          - wither_skeleton_skull[quantity=31]
          - tropical_fish[quanitiy=68]
          7:
          - arrow[quantity=78]
          - wither_skeleton_skull[quantity=37]
          - tropical_fish[quanitiy=87]
          8:
          - arrow[quantity=109]
          - wither_skeleton_skull[quantity=44]
          - tropical_fish[quanitiy=110]
          9:
          - arrow[quantity=153]
          - wither_skeleton_skull[quantity=52]
          - tropical_fish[quanitiy=139]
          10:
          - arrow[quantity=214]
          - wither_skeleton_skull[quantity=61]
          - tropical_fish[quanitiy=175]
          11:
          - arrow[quantity=300]
          - wither_skeleton_skull[quantity=71]
          - tropical_fish[quanitiy=220]
          12:
          - arrow[quantity=420]
          - wither_skeleton_skull[quantity=83]
          - tropical_fish[quanitiy=275]
          13:
          - arrow[quantity=588]
          - wither_skeleton_skull[quantity=96]
          - tropical_fish[quanitiy=344]
          14:
          - arrow[quantity=823]
          - wither_skeleton_skull[quantity=111]
          - tropical_fish[quanitiy=430]
          15:
          - arrow[quantity=1152]
          - wither_skeleton_skull[quantity=128]
          - tropical_fish[quanitiy=536]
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
          - PT_SpawnerCore_Wither_Skeleton[quantity=1]
          2:
          - PT_SpawnerCore_Wither_Skeleton[quantity=3]
          3:
          - PT_SpawnerCore_Wither_Skeleton[quantity=7]
          4:
          - PT_SpawnerCore_Wither_Skeleton[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - bone[quantity=64]
          2:
          - bone[quantity=198]
          3:
          - bone[quantity=406]
          4:
          - bone[quantity=729]
  display name: <&6>Wither Skeleton <&2>Spawner
  lore:
  - <&f>Mob Type: <&6>Wither Skeleton
  mechanisms:
    spawner_type: WITHER_SKELETON
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerCore_Wither_Skeleton|PT_SpawnerShard_4
      - PT_SpawnerShard_4|PT_SpawnerShard_4|PT_SpawnerShard_4
PT_Spawner_Wither_Skeleton_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:WITHER_SKELETON|PT_Spawner_Wither_Skeleton