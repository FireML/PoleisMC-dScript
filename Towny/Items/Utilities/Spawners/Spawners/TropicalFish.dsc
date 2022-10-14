AR_Spawner_TropicalFish:
  debug: false
  type: item
  material: spawner
  data:
    Placeable: true
    Recharge:
      MaxDuration: 7d
      Cost:
      - AR_SpawnerShard_2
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
          - AR_SpawnerShard_1[quantity=2]
          2:
          - AR_SpawnerShard_1[quantity=2]
          3:
          - AR_SpawnerShard_1[quantity=3]
          4:
          - AR_SpawnerShard_1[quantity=3]
          5:
          - AR_SpawnerShard_1[quantity=4]
          6:
          - AR_SpawnerShard_1[quantity=4]
          7:
          - AR_SpawnerShard_1[quantity=4]
          8:
          - AR_SpawnerShard_1[quantity=5]
          9:
          - AR_SpawnerShard_1[quantity=5]
          10:
          - AR_SpawnerShard_1[quantity=5]
          11:
          - AR_SpawnerShard_1[quantity=6]
          12:
          - AR_SpawnerShard_2[quantity=6]
          13:
          - AR_SpawnerShard_2[quantity=6]
          14:
          - AR_SpawnerShard_2[quantity=7]
          15:
          - AR_SpawnerShard_2[quantity=8]
          16:
          - AR_SpawnerShard_2[quantity=3]
          17:
          - AR_SpawnerShard_2[quantity=4]
          18:
          - AR_SpawnerShard_2[quantity=4]
          19:
          - AR_SpawnerShard_2[quantity=4]
          20:
          - AR_SpawnerShard_2[quantity=4]
      ActivationRange:
        MaxLevel: 7
        Cost:
          1:
          - AR_SpawnerShard_1[quantity=3]
          2:
          - AR_SpawnerShard_1[quantity=3]
          3:
          - AR_SpawnerShard_1[quantity=4]
          4:
          - AR_SpawnerShard_1[quantity=4]
          5:
          - AR_SpawnerShard_1[quantity=6]
          6:
          - AR_SpawnerShard_1[quantity=6]
          7:
          - AR_SpawnerShard_1[quantity=8]
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - AR_SpawnerShard_2[quantity=4]
          2:
          - AR_SpawnerShard_2[quantity=4]
          3:
          - AR_SpawnerShard_2[quantity=4]
          4:
          - AR_SpawnerShard_3[quantity=1]
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - AR_SpawnerShard_4[quantity=1]
          - AR_SpawnerCore_TropicalFish
          - tropical_fish[quantity=64]
          2:
          - AR_SpawnerShard_4[quantity=1]
          - AR_SpawnerCore_TropicalFish
          - tropical_fish[quantity=128]
          3:
          - AR_SpawnerShard_4[quantity=2]
          - AR_SpawnerCore_TropicalFish
          - tropical_fish[quantity=256]
          4:
          - AR_SpawnerShard_4[quantity=2]
          - AR_SpawnerCore_TropicalFish
          - tropical_fish[quantity=512]
  display name: <&e>Tropical Fish <&a>Spawner
  lore:
  - <&f>Mob Type: <&6>Tropical Fish
  mechanisms:
    spawner_type: tropical_fish
  recipes:
    1:
      type: shaped
      input:
      - AR_SpawnerShard_2|air|AR_SpawnerShard_2
      - AR_SpawnerShard_2|AR_SpawnerCore_TropicalFish|AR_SpawnerShard_2
      - AR_SpawnerShard_2|air|AR_SpawnerShard_2
    2:
      type: shaped
      input:
      - AR_SpawnerShard_2|AR_SpawnerShard_2|AR_SpawnerShard_2
      - air|AR_SpawnerCore_TropicalFish|air
      - AR_SpawnerShard_2|AR_SpawnerShard_2|AR_SpawnerShard_2
AR_Spawner_TropicalFish_Register:
  type: world
  debug: false
  events:
    on custom event id:ar_register_spawner_modules:
      - run AR_Spawners_registerSpawner def:TROPICALFISH|AR_Spawner_TropicalFish