PT_Spawner_TropicalFish:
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
          - PT_SpawnerShard_1[quantity=2]
          2:
          - PT_SpawnerShard_1[quantity=2]
          3:
          - PT_SpawnerShard_1[quantity=3]
          4:
          - PT_SpawnerShard_1[quantity=3]
          5:
          - PT_SpawnerShard_1[quantity=4]
          6:
          - PT_SpawnerShard_1[quantity=4]
          7:
          - PT_SpawnerShard_1[quantity=4]
          8:
          - PT_SpawnerShard_1[quantity=5]
          9:
          - PT_SpawnerShard_1[quantity=5]
          10:
          - PT_SpawnerShard_1[quantity=5]
          11:
          - PT_SpawnerShard_1[quantity=6]
          12:
          - PT_SpawnerShard_2[quantity=6]
          13:
          - PT_SpawnerShard_2[quantity=6]
          14:
          - PT_SpawnerShard_2[quantity=7]
          15:
          - PT_SpawnerShard_2[quantity=8]
          16:
          - PT_SpawnerShard_2[quantity=3]
          17:
          - PT_SpawnerShard_2[quantity=4]
          18:
          - PT_SpawnerShard_2[quantity=4]
          19:
          - PT_SpawnerShard_2[quantity=4]
          20:
          - PT_SpawnerShard_2[quantity=4]
      ActivationRange:
        MaxLevel: 7
        Cost:
          1:
          - PT_SpawnerShard_1[quantity=3]
          2:
          - PT_SpawnerShard_1[quantity=3]
          3:
          - PT_SpawnerShard_1[quantity=4]
          4:
          - PT_SpawnerShard_1[quantity=4]
          5:
          - PT_SpawnerShard_1[quantity=6]
          6:
          - PT_SpawnerShard_1[quantity=6]
          7:
          - PT_SpawnerShard_1[quantity=8]
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=4]
          2:
          - PT_SpawnerShard_2[quantity=4]
          3:
          - PT_SpawnerShard_2[quantity=4]
          4:
          - PT_SpawnerShard_3[quantity=1]
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=1]
          - PT_SpawnerCore_TropicalFish
          - tropical_fish[quantity=64]
          2:
          - PT_SpawnerShard_4[quantity=1]
          - PT_SpawnerCore_TropicalFish
          - tropical_fish[quantity=128]
          3:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerCore_TropicalFish
          - tropical_fish[quantity=256]
          4:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerCore_TropicalFish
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
      - PT_SpawnerShard_2|air|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_TropicalFish|PT_SpawnerShard_2
      - PT_SpawnerShard_2|air|PT_SpawnerShard_2
    2:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - air|PT_SpawnerCore_TropicalFish|air
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_TropicalFish_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:TROPICALFISH|PT_Spawner_TropicalFish