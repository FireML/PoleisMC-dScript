PT_Spawner_Enderman:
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
          - end_stone[quantity=7]
          - ender_pearl[quantity=9]
          - chorus_fruit[quanitiy=12]
          2:
          - end_stone[quantity=11]
          - ender_pearl[quantity=11]
          - chorus_fruit[quanitiy=17]
          3:
          - end_stone[quantity=15]
          - ender_pearl[quantity=14]
          - chorus_fruit[quanitiy=23]
          4:
          - end_stone[quantity=21]
          - ender_pearl[quantity=17]
          - chorus_fruit[quanitiy=30]
          5:
          - end_stone[quantity=29]
          - ender_pearl[quantity=21]
          - chorus_fruit[quanitiy=40]
          6:
          - end_stone[quantity=42]
          - ender_pearl[quantity=25]
          - chorus_fruit[quanitiy=52]
          7:
          - end_stone[quantity=59]
          - ender_pearl[quantity=30]
          - chorus_fruit[quanitiy=67]
          8:
          - end_stone[quantity=83]
          - ender_pearl[quantity=38]
          - chorus_fruit[quanitiy=85]
          9:
          - end_stone[quantity=116]
          - ender_pearl[quantity=42]
          - chorus_fruit[quanitiy=108]
          10:
          - end_stone[quantity=162]
          - ender_pearl[quantity=49]
          - chorus_fruit[quanitiy=137]
          11:
          - end_stone[quantity=227]
          - ender_pearl[quantity=57]
          - chorus_fruit[quanitiy=173]
          12:
          - end_stone[quantity=318]
          - ender_pearl[quantity=67]
          - chorus_fruit[quanitiy=218]
          13:
          - end_stone[quantity=445]
          - ender_pearl[quantity=78]
          - chorus_fruit[quanitiy=274]
          14:
          - end_stone[quantity=623]
          - ender_pearl[quantity=91]
          - chorus_fruit[quanitiy=344]
          15:
          - end_stone[quantity=872]
          - ender_pearl[quantity=105]
          - chorus_fruit[quanitiy=433]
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
          - PT_SpawnerCore_Enderman[quantity=1]
          2:
          - PT_SpawnerCore_Enderman[quantity=3]
          3:
          - PT_SpawnerCore_Enderman[quantity=7]
          4:
          - PT_SpawnerCore_Enderman[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - obsidian[quantity=64]
          2:
          - obsidian[quantity=198]
          3:
          - obsidian[quantity=406]
          4:
          - obsidian[quantity=729]
  display name: <&d>Enderman <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Enderman
  mechanisms:
    spawner_type: ENDERMAN
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Enderman|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Enderman_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:ENDERMAN|PT_Spawner_Enderman
