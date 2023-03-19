PT_Spawner_Bat:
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
          - deepslate_cobblestone[quantity=3]
          - bat_wing_item[quantity=3]
          - glow_berries[quanitiy=4]
          2:
          - deepslate_cobblestone[quantity=5]
          - bat_wing_item[quantity=4]
          - glow_berries[quanitiy=7]
          3:
          - deepslate_cobblestone[quantity=7]
          - bat_wing_item[quantity=6]
          - glow_berries[quanitiy=10]
          4:
          - deepslate_cobblestone[quantity=10]
          - bat_wing_item[quantity=8]
          - glow_berries[quanitiy=14]
          5:
          - deepslate_cobblestone[quantity=14]
          - bat_wing_item[quantity=10]
          - glow_berries[quanitiy=20]
          6:
          - deepslate_cobblestone[quantity=21]
          - bat_wing_item[quantity=13]
          - glow_berries[quanitiy=27]
          7:
          - deepslate_cobblestone[quantity=29]
          - bat_wing_item[quantity=16]
          - glow_berries[quanitiy=35]
          8:
          - deepslate_cobblestone[quantity=41]
          - bat_wing_item[quantity=19]
          - glow_berries[quanitiy=45]
          9:
          - deepslate_cobblestone[quantity=57]
          - bat_wing_item[quantity=23]
          - glow_berries[quanitiy=58]
          10:
          - deepslate_cobblestone[quantity=80]
          - bat_wing_item[quantity=27]
          - glow_berries[quanitiy=74]
          11:
          - deepslate_cobblestone[quantity=112]
          - bat_wing_item[quantity=32]
          - glow_berries[quanitiy=94]
          12:
          - deepslate_cobblestone[quantity=157]
          - bat_wing_item[quantity=38]
          - glow_berries[quanitiy=119]
          13:
          - deepslate_cobblestone[quantity=220]
          - bat_wing_item[quantity=45]
          - glow_berries[quanitiy=150]
          14:
          - deepslate_cobblestone[quantity=308]
          - bat_wing_item[quantity=53]
          - glow_berries[quanitiy=189]
          15:
          - deepslate_cobblestone[quantity=431]
          - bat_wing_item[quantity=61]
          - glow_berries[quanitiy=239]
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
          - PT_SpawnerCore_Bat[quantity=1]
          2:
          - PT_SpawnerCore_Bat[quantity=2]
          3:
          - PT_SpawnerCore_Bat[quantity=4]
          4:
          - PT_SpawnerCore_Bat[quantity=7]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - apple[quantity=43]
          2:
          - apple[quantity=133]
          3:
          - apple[quantity=273]
          4:
          - apple[quantity=490]
  display name: <&a>Bat <&2>Spawner
  lore:
  - <&f>Mob Type: <&a>Bat
  mechanisms:
    spawner_type: BAT
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerCore_Bat|PT_SpawnerShard_1
      - PT_SpawnerShard_1|PT_SpawnerShard_1|PT_SpawnerShard_1
PT_Spawner_Bat_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:BAT|PT_Spawner_Bat