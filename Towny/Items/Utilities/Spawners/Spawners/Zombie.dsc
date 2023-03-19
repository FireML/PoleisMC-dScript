PT_Spawner_Zombie:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - PT_SpawnerShard_1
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
          - rotten_flesh[quantity=3]
          - oak_log[quantity=3]
          - cooked_porkchop[quanitiy=4]
          2:
          - rotten_flesh[quantity=5]
          - oak_log[quantity=4]
          - cooked_porkchop[quanitiy=8]
          3:
          - rotten_flesh[quantity=7]
          - oak_log[quantity=6]
          - cooked_porkchop[quanitiy=12]
          4:
          - rotten_flesh[quantity=10]
          - oak_log[quantity=8]
          - cooked_porkchop[quanitiy=17]
          5:
          - rotten_flesh[quantity=14]
          - oak_log[quantity=10]
          - cooked_porkchop[quanitiy=25]
          6:
          - rotten_flesh[quantity=21]
          - oak_log[quantity=13]
          - cooked_porkchop[quanitiy=34]
          7:
          - rotten_flesh[quantity=29]
          - oak_log[quantity=16]
          - cooked_porkchop[quanitiy=46]
          8:
          - rotten_flesh[quantity=41]
          - oak_log[quantity=19]
          - cooked_porkchop[quanitiy=62]
          9:
          - rotten_flesh[quantity=57]
          - oak_log[quantity=23]
          - cooked_porkchop[quanitiy=83]
          10:
          - rotten_flesh[quantity=80]
          - oak_log[quantity=27]
          - cooked_porkchop[quanitiy=110]
          11:
          - rotten_flesh[quantity=112]
          - oak_log[quantity=32]
          - cooked_porkchop[quanitiy=147]
          12:
          - rotten_flesh[quantity=157]
          - oak_log[quantity=38]
          - cooked_porkchop[quanitiy=195]
          13:
          - rotten_flesh[quantity=220]
          - oak_log[quantity=45]
          - cooked_porkchop[quanitiy=258]
          14:
          - rotten_flesh[quantity=308]
          - oak_log[quantity=53]
          - cooked_porkchop[quanitiy=340]
          15:
          - rotten_flesh[quantity=431]
          - oak_log[quantity=61]
          - cooked_porkchop[quanitiy=447]
      # Activation range increases required player distance by one block
      ActivationRange:
        MaxLevel: 14
        Cost:
          1:
          - PT_SpawnerShard_1[quantity=1]
          - money: 1470
          2:
          - PT_SpawnerShard_1[quantity=2]
          - money: 2205
          3:
          - PT_SpawnerShard_1[quantity=3]
          - money: 3675
          4:
          - PT_SpawnerShard_1[quantity=5]
          - money: 5880
          5:
          - PT_SpawnerShard_1[quantity=8]
          - money: 9555
          6:
          - PT_SpawnerShard_1[quantity=12]
          - money: 15435
          7:
          - PT_SpawnerShard_1[quantity=18]
          - money: 24990
          8:
          - PT_SpawnerShard_1[quantity=27]
          - money: 40425
          9:
          - PT_SpawnerShard_1[quantity=41]
          - money: 65415
          10:
          - PT_SpawnerShard_1[quantity=62]
          - money: 105840
          11:
          - PT_SpawnerShard_1[quantity=93]
          - money: 171255
          12:
          - PT_SpawnerShard_1[quantity=140]
          - money: 277095
          13:
          - PT_SpawnerShard_1[quantity=210]
          - money: 448350
          14:
          - PT_SpawnerShard_1[quantity=315]
          - money: 725445
      # Allows one additional mob to be within range of the spawner before it stops
      EntityCap:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerCore_Zombie[quantity=1]
          2:
          - PT_SpawnerCore_Zombie[quantity=2]
          3:
          - PT_SpawnerCore_Zombie[quantity=4]
          4:
          - PT_SpawnerCore_Zombie[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - iron_ingot[quantity=43]
          2:
          - iron_ingot[quantity=133]
          3:
          - iron_ingot[quantity=273]
          4:
          - iron_ingot[quantity=490]
  display name: <&a>Zombie <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Zombie
  mechanisms:
    spawner_type: ZOMBIE
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Zombie|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Zombie_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:ZOMBIE|PT_Spawner_Zombie
