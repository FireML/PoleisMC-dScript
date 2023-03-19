PT_Spawner_Creeper:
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
          - dirt[quantity=7]
          - gunpowder[quantity=9]
          - baked_potato[quanitiy=12]
          2:
          - dirt[quantity=11]
          - gunpowder[quantity=11]
          - baked_potato[quanitiy=18]
          3:
          - dirt[quantity=15]
          - gunpowder[quantity=14]
          - baked_potato[quanitiy=25]
          4:
          - dirt[quantity=21]
          - gunpowder[quantity=17]
          - baked_potato[quanitiy=34]
          5:
          - dirt[quantity=29]
          - gunpowder[quantity=21]
          - baked_potato[quanitiy=47]
          6:
          - dirt[quantity=42]
          - gunpowder[quantity=25]
          - baked_potato[quanitiy=63]
          7:
          - dirt[quantity=59]
          - gunpowder[quantity=30]
          - baked_potato[quanitiy=84]
          8:
          - dirt[quantity=83]
          - gunpowder[quantity=38]
          - baked_potato[quanitiy=112]
          9:
          - dirt[quantity=116]
          - gunpowder[quantity=42]
          - baked_potato[quanitiy=148]
          10:
          - dirt[quantity=162]
          - gunpowder[quantity=49]
          - baked_potato[quanitiy=195]
          11:
          - dirt[quantity=227]
          - gunpowder[quantity=57]
          - baked_potato[quanitiy=258]
          12:
          - dirt[quantity=318]
          - gunpowder[quantity=67]
          - baked_potato[quanitiy=340]
          13:
          - dirt[quantity=445]
          - gunpowder[quantity=78]
          - baked_potato[quanitiy=448]
          14:
          - dirt[quantity=623]
          - gunpowder[quantity=91]
          - baked_potato[quanitiy=589]
          15:
          - dirt[quantity=872]
          - gunpowder[quantity=105]
          - baked_potato[quanitiy=773]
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
          - PT_SpawnerCore_Creeper[quantity=1]
          2:
          - PT_SpawnerCore_Creeper[quantity=3]
          3:
          - PT_SpawnerCore_Creeper[quantity=7]
          4:
          - PT_SpawnerCore_Creeper[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - grass_block[quantity=64]
          2:
          - grass_block[quantity=198]
          3:
          - grass_block[quantity=406]
          4:
          - grass_block[quantity=729]
  display name: <&d>Creeper <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Creeper
  mechanisms:
    spawner_type: CREEPER
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Creeper|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Creeper_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:CREEPER|PT_Spawner_Creeper
