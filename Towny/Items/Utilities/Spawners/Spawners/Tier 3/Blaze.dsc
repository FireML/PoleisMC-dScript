PT_Spawner_Blaze:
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
          - nether_brick[quantity=7]
          - blaze_rod[quantity=9]
          - glow_berries[quanitiy=12]
          2:
          - nether_brick[quantity=11]
          - blaze_rod[quantity=11]
          - glow_berries[quanitiy=17]
          3:
          - nether_brick[quantity=15]
          - blaze_rod[quantity=14]
          - glow_berries[quanitiy=23]
          4:
          - nether_brick[quantity=21]
          - blaze_rod[quantity=17]
          - glow_berries[quanitiy=30]
          5:
          - nether_brick[quantity=29]
          - blaze_rod[quantity=21]
          - glow_berries[quanitiy=40]
          6:
          - nether_brick[quantity=42]
          - blaze_rod[quantity=25]
          - glow_berries[quanitiy=52]
          7:
          - nether_brick[quantity=59]
          - blaze_rod[quantity=30]
          - glow_berries[quanitiy=67]
          8:
          - nether_brick[quantity=83]
          - blaze_rod[quantity=38]
          - glow_berries[quanitiy=85]
          9:
          - nether_brick[quantity=116]
          - blaze_rod[quantity=42]
          - glow_berries[quanitiy=108]
          10:
          - nether_brick[quantity=162]
          - blaze_rod[quantity=49]
          - glow_berries[quanitiy=137]
          11:
          - nether_brick[quantity=227]
          - blaze_rod[quantity=57]
          - glow_berries[quanitiy=173]
          12:
          - nether_brick[quantity=318]
          - blaze_rod[quantity=67]
          - glow_berries[quanitiy=218]
          13:
          - nether_brick[quantity=445]
          - blaze_rod[quantity=78]
          - glow_berries[quanitiy=274]
          14:
          - nether_brick[quantity=623]
          - blaze_rod[quantity=91]
          - glow_berries[quanitiy=344]
          15:
          - nether_brick[quantity=872]
          - blaze_rod[quantity=105]
          - glow_berries[quanitiy=433]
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
          - PT_SpawnerCore_Blaze[quantity=1]
          2:
          - PT_SpawnerCore_Blaze[quantity=3]
          3:
          - PT_SpawnerCore_Blaze[quantity=7]
          4:
          - PT_SpawnerCore_Blaze[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - magma_block[quantity=64]
          2:
          - magma_block[quantity=198]
          3:
          - magma_block[quantity=406]
          4:
          - magma_block[quantity=729]
  display name: <&d>Blaze <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Blaze
  mechanisms:
    spawner_type: BLAZE
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Blaze|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Blaze_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:BLAZE|PT_Spawner_Blaze
