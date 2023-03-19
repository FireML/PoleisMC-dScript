PT_Spawner_Magma_Cube:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_2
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
          - basalt[quantity=5]
          - magma_cream[quantity=6]
          - pumpkin_pie[quanitiy=8]
          2:
          - basalt[quantity=8]
          - magma_cream[quantity=8]
          - pumpkin_pie[quanitiy=12]
          3:
          - basalt[quantity=11]
          - magma_cream[quantity=10]
          - pumpkin_pie[quanitiy=17]
          4:
          - basalt[quantity=15]
          - magma_cream[quantity=13]
          - pumpkin_pie[quanitiy=23]
          5:
          - basalt[quantity=21]
          - magma_cream[quantity=16]
          - pumpkin_pie[quanitiy=31]
          6:
          - basalt[quantity=30]
          - magma_cream[quantity=19]
          - pumpkin_pie[quanitiy=40]
          7:
          - basalt[quantity=42]
          - magma_cream[quantity=23]
          - pumpkin_pie[quanitiy=52]
          8:
          - basalt[quantity=59]
          - magma_cream[quantity=27]
          - pumpkin_pie[quanitiy=67]
          9:
          - basalt[quantity=83]
          - magma_cream[quantity=32]
          - pumpkin_pie[quanitiy=85]
          10:
          - basalt[quantity=116]
          - magma_cream[quantity=38]
          - pumpkin_pie[quanitiy=108]
          11:
          - basalt[quantity=162]
          - magma_cream[quantity=45]
          - pumpkin_pie[quanitiy=137]
          12:
          - basalt[quantity=227]
          - magma_cream[quantity=53]
          - pumpkin_pie[quanitiy=173]
          13:
          - basalt[quantity=318]
          - magma_cream[quantity=62]
          - pumpkin_pie[quanitiy=218]
          14:
          - basalt[quantity=445]
          - magma_cream[quantity=72]
          - pumpkin_pie[quanitiy=274]
          15:
          - basalt[quantity=623]
          - magma_cream[quantity=83]
          - pumpkin_pie[quanitiy=345]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=1]
          - money: 1840
          2:
          - PT_SpawnerShard_2[quantity=2]
          - PT_SpawnerShard_1[quantity=1]
          - money: 2760
          3:
          - PT_SpawnerShard_2[quantity=3]
          - PT_SpawnerShard_1[quantity=2]
          - money: 4600
          4:
          - PT_SpawnerShard_2[quantity=5]
          - PT_SpawnerShard_1[quantity=3]
          - money: 7360
          5:
          - PT_SpawnerShard_2[quantity=8]
          - PT_SpawnerShard_1[quantity=5]
          - money: 11960
          6:
          - PT_SpawnerShard_2[quantity=12]
          - PT_SpawnerShard_1[quantity=6]
          - money: 19320
          7:
          - PT_SpawnerShard_2[quantity=16]
          - PT_SpawnerShard_1[quantity=9]
          - money: 31280
          8:
          - PT_SpawnerShard_2[quantity=22]
          - PT_SpawnerShard_1[quantity=14]
          - money: 50600
          9:
          - PT_SpawnerShard_2[quantity=31]
          - PT_SpawnerShard_1[quantity=21]
          - money: 81860
          10:
          - PT_SpawnerShard_2[quantity=45]
          - PT_SpawnerShard_1[quantity=32]
          - money: 132480
          11:
          - PT_SpawnerShard_2[quantity=66]
          - PT_SpawnerShard_1[quantity=48]
          - money: 214360
          12:
          - PT_SpawnerShard_2[quantity=97]
          - PT_SpawnerShard_1[quantity=72]
          - money: 346840
          13:
          - PT_SpawnerShard_2[quantity=144]
          - PT_SpawnerShard_1[quantity=108]
          - money: 561200
          14:
          - PT_SpawnerShard_2[quantity=214]
          - PT_SpawnerShard_1[quantity=162]
          - money: 908040
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Magma_Cube[quantity=1]
          2:
          - PT_SpawnerCore_Magma_Cube[quantity=3]
          3:
          - PT_SpawnerCore_Magma_Cube[quantity=6]
          4:
          - PT_SpawnerCore_Magma_Cube[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - verdant_froglight[quantity=48]
          2:
          - verdant_froglight[quantity=149]
          3:
          - verdant_froglight[quantity=305]
          4:
          - verdant_froglight[quantity=547]
  display name: <&9>Magma Cube <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Magma Cube
  mechanisms:
    spawner_type: MAGMA_CUBE
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Magma_Cube|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Magma_Cube_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:MAGMA_CUBE|PT_Spawner_Magma_Cube
