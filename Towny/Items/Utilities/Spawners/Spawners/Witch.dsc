PT_Spawner_Witch:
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
          - glowstone_dust[quantity=7]
          - spider_eye[quantity=9]
          - pumpkin_pie[quanitiy=12]
          2:
          - glowstone_dust[quantity=11]
          - spider_eye[quantity=11]
          - pumpkin_pie[quanitiy=17]
          3:
          - glowstone_dust[quantity=15]
          - spider_eye[quantity=14]
          - pumpkin_pie[quanitiy=23]
          4:
          - glowstone_dust[quantity=21]
          - spider_eye[quantity=17]
          - pumpkin_pie[quanitiy=30]
          5:
          - glowstone_dust[quantity=29]
          - spider_eye[quantity=21]
          - pumpkin_pie[quanitiy=40]
          6:
          - glowstone_dust[quantity=41]
          - spider_eye[quantity=25]
          - pumpkin_pie[quanitiy=52]
          7:
          - glowstone_dust[quantity=57]
          - spider_eye[quantity=30]
          - pumpkin_pie[quanitiy=67]
          8:
          - glowstone_dust[quantity=80]
          - spider_eye[quantity=38]
          - pumpkin_pie[quanitiy=85]
          9:
          - glowstone_dust[quantity=113]
          - spider_eye[quantity=42]
          - pumpkin_pie[quanitiy=108]
          10:
          - glowstone_dust[quantity=159]
          - spider_eye[quantity=49]
          - pumpkin_pie[quanitiy=137]
          11:
          - glowstone_dust[quantity=224]
          - spider_eye[quantity=57]
          - pumpkin_pie[quanitiy=173]
          12:
          - glowstone_dust[quantity=314]
          - spider_eye[quantity=67]
          - pumpkin_pie[quanitiy=218]
          13:
          - glowstone_dust[quantity=441]
          - spider_eye[quantity=78]
          - pumpkin_pie[quanitiy=274]
          14:
          - glowstone_dust[quantity=617]
          - spider_eye[quantity=91]
          - pumpkin_pie[quanitiy=344]
          15:
          - glowstone_dust[quantity=864]
          - spider_eye[quantity=105]
          - pumpkin_pie[quanitiy=433]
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
          - PT_SpawnerCore_Witch[quantity=1]
          2:
          - PT_SpawnerCore_Witch[quantity=3]
          3:
          - PT_SpawnerCore_Witch[quantity=7]
          4:
          - PT_SpawnerCore_Witch[quantity=11]
      # Multiply loot drops from entities spawned from this spawner - each level
      #  adds 1 to the multiplier
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - sugar[quantity=64]
          2:
          - sugar[quantity=198]
          3:
          - sugar[quantity=406]
          4:
          - sugar[quantity=729]
  display name: <&d>Witch <&2>Spawner
  lore:
  - <&f>Mob Type: <&d>Witch
  mechanisms:
    spawner_type: WITCH
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerCore_Witch|PT_SpawnerShard_3
      - PT_SpawnerShard_3|PT_SpawnerShard_3|PT_SpawnerShard_3
PT_Spawner_Witch_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:WITCH|PT_Spawner_Witch
