PT_Spawner_Stray:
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
          - arrow[quantity=7]
          - bone[quantity=9]
          - cooked_chicken[quanitiy=12]
          2:
          - arrow[quantity=11]
          - bone[quantity=11]
          - cooked_chicken[quanitiy=18]
          3:
          - arrow[quantity=15]
          - bone[quantity=14]
          - cooked_chicken[quanitiy=25]
          4:
          - arrow[quantity=21]
          - bone[quantity=17]
          - cooked_chicken[quanitiy=34]
          5:
          - arrow[quantity=29]
          - bone[quantity=21]
          - cooked_chicken[quanitiy=47]
          6:
          - arrow[quantity=42]
          - bone[quantity=25]
          - cooked_chicken[quanitiy=63]
          7:
          - arrow[quantity=59]
          - bone[quantity=30]
          - cooked_chicken[quanitiy=84]
          8:
          - arrow[quantity=83]
          - bone[quantity=38]
          - cooked_chicken[quanitiy=112]
          9:
          - arrow[quantity=116]
          - bone[quantity=42]
          - cooked_chicken[quanitiy=148]
          10:
          - arrow[quantity=162]
          - bone[quantity=49]
          - cooked_chicken[quanitiy=195]
          11:
          - arrow[quantity=227]
          - bone[quantity=57]
          - cooked_chicken[quanitiy=258]
          12:
          - arrow[quantity=318]
          - bone[quantity=67]
          - cooked_chicken[quanitiy=340]
          13:
          - arrow[quantity=445]
          - bone[quantity=78]
          - cooked_chicken[quanitiy=448]
          14:
          - arrow[quantity=623]
          - bone[quantity=91]
          - cooked_chicken[quanitiy=589]
          15:
          - arrow[quantity=872]
          - bone[quantity=105]
          - cooked_chicken[quanitiy=773]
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
          - PT_SpawnerCore_Stray[quantity=1]
          2:
          - PT_SpawnerCore_Stray[quantity=3]
          3:
          - PT_SpawnerCore_Stray[quantity=7]
          4:
          - PT_SpawnerCore_Stray[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - tipped_arrow[potion_effects=[type=slowness];quantity=64]
          2:
          - tipped_arrow[potion_effects=[type=slowness];quantity=198]
          3:
          - tipped_arrow[potion_effects=[type=slowness];quantity=406]
          4:
          - tipped_arrow[potion_effects=[type=slowness];quantity=729]
  display name: <&d>Stray <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Stray
  mechanisms:
    spawner_type: STRAY
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Stray|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Stray_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:STRAY|PT_Spawner_Stray