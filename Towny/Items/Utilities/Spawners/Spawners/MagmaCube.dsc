PT_Spawner_MagmaCube:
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
          - PT_SpawnerShard_2[quantity=2]
          2:
          - PT_SpawnerShard_2[quantity=2]
          3:
          - PT_SpawnerShard_2[quantity=2]
          - PT_SpawnerShard_1[quantity=1]
          4:
          - PT_SpawnerShard_2[quantity=2]
          - PT_SpawnerShard_1[quantity=1]
          5:
          - PT_SpawnerShard_2[quantity=3]
          6:
          - PT_SpawnerShard_2[quantity=3]
          7:
          - PT_SpawnerShard_2[quantity=3]
          - PT_SpawnerShard_1[quantity=1]
          8:
          - PT_SpawnerShard_2[quantity=3]
          - PT_SpawnerShard_1[quantity=1]
          9:
          - PT_SpawnerShard_2[quantity=4]
          10:
          - PT_SpawnerShard_2[quantity=4]
          11:
          - PT_SpawnerShard_2[quantity=5]
          12:
          - PT_SpawnerShard_2[quantity=5]
          13:
          - PT_SpawnerShard_2[quantity=6]
          14:
          - PT_SpawnerShard_2[quantity=6]
          15:
          - PT_SpawnerShard_2[quantity=8]
          16:
          - PT_SpawnerShard_3[quantity=2]
          17:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_1[quantity=2]
          18:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          19:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          - PT_SpawnerShard_1[quantity=2]
          20:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=2]
      ActivationRange:
        MaxLevel: 7
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=2]
          2:
          - PT_SpawnerShard_2[quantity=2]
          3:
          - PT_SpawnerShard_2[quantity=3]
          4:
          - PT_SpawnerShard_2[quantity=3]
          5:
          - PT_SpawnerShard_2[quantity=4]
          6:
          - PT_SpawnerShard_3[quantity=1]
          - PT_SpawnerShard_2[quantity=2]
          7:
          - PT_SpawnerShard_3[quantity=2]
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - PT_SpawnerShard_2[quantity=8]
          2:
          - PT_SpawnerShard_2[quantity=8]
          3:
          - PT_SpawnerShard_2[quantity=8]
          4:
          - PT_SpawnerShard_2[quantity=8]
      LootMultiplier:
        MaxLevel: 4
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerCore_MagmaCube
          - magma_cream[quantity=64]
          2:
          - PT_SpawnerShard_4[quantity=2]
          - PT_SpawnerCore_MagmaCube
          - magma_cream[quantity=128]
          3:
          - PT_SpawnerShard_4[quantity=4]
          - PT_SpawnerCore_MagmaCube
          - magma_cream[quantity=256]
          4:
          - PT_SpawnerShard_4[quantity=4]
          - PT_SpawnerCore_MagmaCube
          - magma_cream[quantity=512]
  display name: <&e>Magma Cube <&a>Spawner
  lore:
  - <&f>Mob Type: <&6>Magma Cube
  mechanisms:
    spawner_type: Magma_Cube
  recipes:
    1:
      type: shaped
      input:
      - PT_SpawnerShard_2|air|PT_SpawnerShard_2
      - PT_SpawnerShard_2|PT_SpawnerCore_MagmaCube|PT_SpawnerShard_2
      - PT_SpawnerShard_2|air|PT_SpawnerShard_2
    2:
      type: shaped
      input:
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
      - air|PT_SpawnerCore_MagmaCube|air
      - PT_SpawnerShard_2|PT_SpawnerShard_2|PT_SpawnerShard_2
PT_Spawner_MagmaCube_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:MAGMA_CUBE|PT_Spawner_MagmaCube
      - run PT_Spawners_registerSpawner def:MAGMACUBE|PT_Spawner_MagmaCube