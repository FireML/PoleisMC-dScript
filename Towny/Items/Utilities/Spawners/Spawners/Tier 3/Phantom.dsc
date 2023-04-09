PT_Spawner_Phantom:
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
          - copper_block[quantity=7]
          - phantom_membrane[quantity=9]
          - cod[quantity=12]
          2:
          - copper_block[quantity=11]
          - phantom_membrane[quantity=11]
          - cod[quantity=18]
          3:
          - copper_block[quantity=15]
          - phantom_membrane[quantity=14]
          - cod[quantity=25]
          4:
          - copper_block[quantity=21]
          - phantom_membrane[quantity=17]
          - cod[quantity=34]
          5:
          - copper_block[quantity=29]
          - phantom_membrane[quantity=21]
          - cod[quantity=47]
          6:
          - copper_block[quantity=42]
          - phantom_membrane[quantity=25]
          - cod[quantity=63]
          7:
          - copper_block[quantity=59]
          - phantom_membrane[quantity=30]
          - cod[quantity=84]
          8:
          - copper_block[quantity=83]
          - phantom_membrane[quantity=38]
          - cod[quantity=112]
          9:
          - copper_block[quantity=116]
          - phantom_membrane[quantity=42]
          - cod[quantity=148]
          10:
          - copper_block[quantity=162]
          - phantom_membrane[quantity=49]
          - cod[quantity=195]
          11:
          - copper_block[quantity=227]
          - phantom_membrane[quantity=57]
          - cod[quantity=258]
          12:
          - copper_block[quantity=318]
          - phantom_membrane[quantity=67]
          - cod[quantity=340]
          13:
          - copper_block[quantity=445]
          - phantom_membrane[quantity=78]
          - cod[quantity=448]
          14:
          - copper_block[quantity=623]
          - phantom_membrane[quantity=91]
          - cod[quantity=589]
          15:
          - copper_block[quantity=872]
          - phantom_membrane[quantity=105]
          - cod[quantity=773]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_3[quantity=1]
          - money:2350
          2:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          - money:3525
          3:
          - PT_SpawnerShard_3[quantity=4]
          - PT_SpawnerShard_2[quantity=2]
          - money:5875
          4:
          - PT_SpawnerShard_3[quantity=7]
          - PT_SpawnerShard_2[quantity=4]
          - money:9400
          5:
          - PT_SpawnerShard_3[quantity=11]
          - PT_SpawnerShard_2[quantity=7]
          - money:15275
          6:
          - PT_SpawnerShard_3[quantity=17]
          - PT_SpawnerShard_2[quantity=11]
          - money:24675
          7:
          - PT_SpawnerShard_3[quantity=22]
          - PT_SpawnerShard_2[quantity=14]
          - money:39950
          8:
          - PT_SpawnerShard_3[quantity=29]
          - PT_SpawnerShard_2[quantity=19]
          - money:64625
          9:
          - PT_SpawnerShard_3[quantity=40]
          - PT_SpawnerShard_2[quantity=26]
          - money:104575
          10:
          - PT_SpawnerShard_3[quantity=57]
          - PT_SpawnerShard_2[quantity=37]
          - money:169200
          11:
          - PT_SpawnerShard_3[quantity=83]
          - PT_SpawnerShard_2[quantity=53]
          - money:273775
          12:
          - PT_SpawnerShard_3[quantity=122]
          - PT_SpawnerShard_2[quantity=77]
          - money:442975
          13:
          - PT_SpawnerShard_3[quantity=182]
          - PT_SpawnerShard_2[quantity=114]
          - money:716750
          14:
          - PT_SpawnerShard_3[quantity=274]
          - PT_SpawnerShard_2[quantity=169]
          - money:1159725
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Phantom[quantity=1]
          2:
          - PT_SpawnerCore_Phantom[quantity=3]
          3:
          - PT_SpawnerCore_Phantom[quantity=7]
          4:
          - PT_SpawnerCore_Phantom[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - string[quantity=64]
          2:
          - string[quantity=198]
          3:
          - string[quantity=406]
          4:
          - string[quantity=729]
  display name: <&d>Phantom <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Phantom
  mechanisms:
    spawner_type: Phantom
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Phantom|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Phantom_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:Phantom|PT_Spawner_Phantom