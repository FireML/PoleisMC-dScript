AR_Spawner_Witch:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - AR_SpawnerShard_3
      CostDuration: 1d
    BaseStats:
      spawner_max_nearby_entities: 2
      spawner_delay_data: 300|300|300
      spawner_player_range: 8
      spawner_count: 2
      spawner_range: 12
    Upgrades:
      Speed:
        MaxLevel: 15
        Cost:
          1:
          - AR_SpawnerShard_2[quantity=2]
          2:
          - AR_SpawnerShard_2[quantity=2]
          3:
          - AR_SpawnerShard_2[quantity=3]
          4:
          - AR_SpawnerShard_2[quantity=3]
          5:
          - AR_SpawnerShard_3[quantity=2]
          6:
          - AR_SpawnerShard_3[quantity=2]
          7:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_2[quantity=1]
          8:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_2[quantity=1]
          9:
          - AR_SpawnerShard_3[quantity=3]
          10:
          - AR_SpawnerShard_3[quantity=3]
          11:
          - AR_SpawnerShard_3[quantity=4]
          12:
          - AR_SpawnerShard_3[quantity=4]
          13:
          - AR_SpawnerShard_3[quantity=5]
          14:
          - AR_SpawnerShard_3[quantity=5]
          15:
          - AR_SpawnerShard_3[quantity=6]
          16:
          - AR_SpawnerShard_3[quantity=2]
          17:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_1[quantity=2]
          18:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_2[quantity=1]
          19:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_2[quantity=1]
          - AR_SpawnerShard_1[quantity=2]
          20:
          - AR_SpawnerShard_3[quantity=2]
          - AR_SpawnerShard_2[quantity=2]
      ActivationRange:
        MaxLevel: 7
        Cost:
          1:
          - AR_SpawnerShard_2[quantity=2]
          2:
          - AR_SpawnerShard_2[quantity=2]
          3:
          - AR_SpawnerShard_3[quantity=1]
          4:
          - AR_SpawnerShard_3[quantity=1]
          5:
          - AR_SpawnerShard_3[quantity=1]
          - AR_SpawnerShard_2[quantity=2]
          6:
          - AR_SpawnerShard_3[quantity=1]
          - AR_SpawnerShard_2[quantity=2]
          7:
          - AR_SpawnerShard_3[quantity=2]
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - AR_SpawnerShard_3[quantity=2]
          2:
          - AR_SpawnerShard_3[quantity=3]
          3:
          - AR_SpawnerShard_3[quantity=4]
          4:
          - AR_SpawnerShard_3[quantity=4]
      LootMultiplier:
        MaxLevel: 2
        Cost:
          1:
          - AR_SpawnerShard_4[quantity=3]
          - AR_SpawnerCore_Witch
          - redstone[quantity=64]
          2:
          - AR_SpawnerShard_4[quantity=3]
          - AR_SpawnerCore_Witch
          - redstone[quantity=128]
          3:
          - AR_SpawnerShard_4[quantity=6]
          - AR_SpawnerCore_Witch
          - redstone[quantity=256]
          4:
          - AR_SpawnerShard_4[quantity=6]
          - AR_SpawnerCore_Witch
          - redstone[quantity=512]
  display name: <&e>Witch <&a>Spawner
  lore:
  - <&f>Mob Type: <&6>Witch
  mechanisms:
    spawner_type: Witch
  recipes:
    1:
      type: shaped
      input:
      - air|AR_SpawnerShard_3|air
      - AR_SpawnerShard_3|AR_SpawnerCore_Witch|AR_SpawnerShard_3
      - air|AR_SpawnerShard_3|air
AR_Spawner_Witch_Register:
  type: world
  debug: false
  events:
    on custom event id:ar_register_spawner_modules:
      - run AR_Spawners_registerSpawner def:WITCH|AR_Spawner_Witch