PT_Spawner_Vindicator:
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
          - stone_bricks[quantity=7]
          - emerald[quantity=9]
          - cooked_beef[quanitiy=12]
          2:
          - stone_bricks[quantity=11]
          - emerald[quantity=11]
          - cooked_beef[quanitiy=18]
          3:
          - stone_bricks[quantity=15]
          - emerald[quantity=14]
          - cooked_beef[quanitiy=25]
          4:
          - stone_bricks[quantity=21]
          - emerald[quantity=17]
          - cooked_beef[quanitiy=34]
          5:
          - stone_bricks[quantity=29]
          - emerald[quantity=21]
          - cooked_beef[quanitiy=47]
          6:
          - stone_bricks[quantity=42]
          - emerald[quantity=25]
          - cooked_beef[quanitiy=63]
          7:
          - stone_bricks[quantity=59]
          - emerald[quantity=30]
          - cooked_beef[quanitiy=84]
          8:
          - stone_bricks[quantity=83]
          - emerald[quantity=38]
          - cooked_beef[quanitiy=112]
          9:
          - stone_bricks[quantity=116]
          - emerald[quantity=42]
          - cooked_beef[quanitiy=148]
          10:
          - stone_bricks[quantity=162]
          - emerald[quantity=49]
          - cooked_beef[quanitiy=195]
          11:
          - stone_bricks[quantity=227]
          - emerald[quantity=57]
          - cooked_beef[quanitiy=258]
          12:
          - stone_bricks[quantity=318]
          - emerald[quantity=67]
          - cooked_beef[quanitiy=340]
          13:
          - stone_bricks[quantity=445]
          - emerald[quantity=78]
          - cooked_beef[quanitiy=448]
          14:
          - stone_bricks[quantity=623]
          - emerald[quantity=91]
          - cooked_beef[quanitiy=589]
          15:
          - stone_bricks[quantity=872]
          - emerald[quantity=105]
          - cooked_beef[quanitiy=773]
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
          - PT_SpawnerCore_Vindicator[quantity=1]
          2:
          - PT_SpawnerCore_Vindicator[quantity=3]
          3:
          - PT_SpawnerCore_Vindicator[quantity=7]
          4:
          - PT_SpawnerCore_Vindicator[quantity=11]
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
  display name: <&d>Vindicator <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Vindicator
  mechanisms:
    spawner_type: VINDICATOR
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Vindicator|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Vindicator_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:VINDICATOR|PT_Spawner_Vindicator
