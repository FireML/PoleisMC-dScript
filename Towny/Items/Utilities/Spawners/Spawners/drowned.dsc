PT_Spawner_Drowned:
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
          - gold_ingot[quantity=5]
          - rotten_flesh[quantity=6]
          - cooked_rotten_flesh[quanitiy=8]
          2:
          - gold_ingot[quantity=8]
          - rotten_flesh[quantity=8]
          - cooked_rotten_flesh[quanitiy=13]
          3:
          - gold_ingot[quantity=11]
          - rotten_flesh[quantity=10]
          - cooked_rotten_flesh[quanitiy=19]
          4:
          - gold_ingot[quantity=15]
          - rotten_flesh[quantity=13]
          - cooked_rotten_flesh[quanitiy=26]
          5:
          - gold_ingot[quantity=21]
          - rotten_flesh[quantity=16]
          - cooked_rotten_flesh[quanitiy=37]
          6:
          - gold_ingot[quantity=30]
          - rotten_flesh[quantity=19]
          - cooked_rotten_flesh[quanitiy=50]
          7:
          - gold_ingot[quantity=42]
          - rotten_flesh[quantity=23]
          - cooked_rotten_flesh[quanitiy=67]
          8:
          - gold_ingot[quantity=59]
          - rotten_flesh[quantity=27]
          - cooked_rotten_flesh[quanitiy=89]
          9:
          - gold_ingot[quantity=83]
          - rotten_flesh[quantity=32]
          - cooked_rotten_flesh[quanitiy=118]
          10:
          - gold_ingot[quantity=116]
          - rotten_flesh[quantity=38]
          - cooked_rotten_flesh[quanitiy=156]
          11:
          - gold_ingot[quantity=162]
          - rotten_flesh[quantity=45]
          - cooked_rotten_flesh[quanitiy=207]
          12:
          - gold_ingot[quantity=227]
          - rotten_flesh[quantity=53]
          - cooked_rotten_flesh[quanitiy=274]
          13:
          - gold_ingot[quantity=318]
          - rotten_flesh[quantity=62]
          - cooked_rotten_flesh[quanitiy=361]
          14:
          - gold_ingot[quantity=445]
          - rotten_flesh[quantity=72]
          - cooked_rotten_flesh[quanitiy=475]
          15:
          - gold_ingot[quantity=623]
          - rotten_flesh[quantity=83]
          - cooked_rotten_flesh[quanitiy=624]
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
          - PT_SpawnerCore_Drowned[quantity=1]
          2:
          - PT_SpawnerCore_Drowned[quantity=3]
          3:
          - PT_SpawnerCore_Drowned[quantity=6]
          4:
          - PT_SpawnerCore_Drowned[quantity=9]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - nautilus_shell[quantity=48]
          2:
          - nautilus_shell[quantity=149]
          3:
          - nautilus_shell[quantity=305]
          4:
          - nautilus_shell[quantity=547]
  display name: <&9>Drowned <&2>Spawner
  lore:
  - <&f>Mob Type: <&9>Drowned
  mechanisms:
    spawner_type: DROWNED
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_Drowned|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_Drowned_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:DROWNED|PT_Spawner_Drowned