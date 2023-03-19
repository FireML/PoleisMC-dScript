PT_Spawner_Piglin_Brute:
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
          - glowstone[quantity=7]
          - gold_ingot[quantity=9]
          - cooked_rabbit[quanitiy=12]
          2:
          - glowstone[quantity=11]
          - gold_ingot[quantity=11]
          - cooked_rabbit[quanitiy=17]
          3:
          - glowstone[quantity=15]
          - gold_ingot[quantity=14]
          - cooked_rabbit[quanitiy=24]
          4:
          - glowstone[quantity=21]
          - gold_ingot[quantity=17]
          - cooked_rabbit[quanitiy=32]
          5:
          - glowstone[quantity=29]
          - gold_ingot[quantity=21]
          - cooked_rabbit[quanitiy=43]
          6:
          - glowstone[quantity=42]
          - gold_ingot[quantity=25]
          - cooked_rabbit[quanitiy=56]
          7:
          - glowstone[quantity=59]
          - gold_ingot[quantity=30]
          - cooked_rabbit[quanitiy=72]
          8:
          - glowstone[quantity=83]
          - gold_ingot[quantity=38]
          - cooked_rabbit[quanitiy=92]
          9:
          - glowstone[quantity=116]
          - gold_ingot[quantity=42]
          - cooked_rabbit[quanitiy=117]
          10:
          - glowstone[quantity=162]
          - gold_ingot[quantity=49]
          - cooked_rabbit[quanitiy=148]
          11:
          - glowstone[quantity=227]
          - gold_ingot[quantity=57]
          - cooked_rabbit[quanitiy=186]
          12:
          - glowstone[quantity=318]
          - gold_ingot[quantity=67]
          - cooked_rabbit[quanitiy=233]
          13:
          - glowstone[quantity=445]
          - gold_ingot[quantity=78]
          - cooked_rabbit[quanitiy=291]
          14:
          - glowstone[quantity=623]
          - gold_ingot[quantity=91]
          - cooked_rabbit[quanitiy=364]
          15:
          - glowstone[quantity=872]
          - gold_ingot[quantity=105]
          - cooked_rabbit[quanitiy=454]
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
          - PT_SpawnerCore_Piglin_Brute[quantity=1]
          2:
          - PT_SpawnerCore_Piglin_Brute[quantity=3]
          3:
          - PT_SpawnerCore_Piglin_Brute[quantity=7]
          4:
          - PT_SpawnerCore_Piglin_Brute[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - nether_gold_ore[quantity=64]
          2:
          - nether_gold_ore[quantity=198]
          3:
          - nether_gold_ore[quantity=406]
          4:
          - nether_gold_ore[quantity=729]
  display name: <&d>Piglin Brute <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Piglin Brute
  mechanisms:
    spawner_type: PIGLIN_BRUTE
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Piglin_Brute|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Piglin_Brute_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:PIGLIN_BRUTE|PT_Spawner_Piglin_Brute
