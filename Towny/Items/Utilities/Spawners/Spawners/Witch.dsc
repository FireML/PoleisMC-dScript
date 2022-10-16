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
          - PT_SpawnerShard_2[quantity=3]
          4:
          - PT_SpawnerShard_2[quantity=3]
          5:
          - PT_SpawnerShard_3[quantity=2]
          6:
          - PT_SpawnerShard_3[quantity=2]
          7:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          8:
          - PT_SpawnerShard_3[quantity=2]
          - PT_SpawnerShard_2[quantity=1]
          9:
          - PT_SpawnerShard_3[quantity=3]
          10:
          - PT_SpawnerShard_3[quantity=3]
          11:
          - PT_SpawnerShard_3[quantity=4]
          12:
          - PT_SpawnerShard_3[quantity=4]
          13:
          - PT_SpawnerShard_3[quantity=5]
          14:
          - PT_SpawnerShard_3[quantity=5]
          15:
          - PT_SpawnerShard_3[quantity=6]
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
          - PT_SpawnerShard_3[quantity=1]
          4:
          - PT_SpawnerShard_3[quantity=1]
          5:
          - PT_SpawnerShard_3[quantity=1]
          - PT_SpawnerShard_2[quantity=2]
          6:
          - PT_SpawnerShard_3[quantity=1]
          - PT_SpawnerShard_2[quantity=2]
          7:
          - PT_SpawnerShard_3[quantity=2]
      EntityCap:
        MaxLevel: 3
        Cost:
          1:
          - PT_SpawnerShard_3[quantity=2]
          2:
          - PT_SpawnerShard_3[quantity=3]
          3:
          - PT_SpawnerShard_3[quantity=4]
          4:
          - PT_SpawnerShard_3[quantity=4]
      LootMultiplier:
        MaxLevel: 2
        Cost:
          1:
          - PT_SpawnerShard_4[quantity=3]
          - PT_SpawnerCore_Witch
          - redstone[quantity=64]
          2:
          - PT_SpawnerShard_4[quantity=3]
          - PT_SpawnerCore_Witch
          - redstone[quantity=128]
          3:
          - PT_SpawnerShard_4[quantity=6]
          - PT_SpawnerCore_Witch
          - redstone[quantity=256]
          4:
          - PT_SpawnerShard_4[quantity=6]
          - PT_SpawnerCore_Witch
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
      - air|PT_SpawnerShard_3|air
      - PT_SpawnerShard_3|PT_SpawnerCore_Witch|PT_SpawnerShard_3
      - air|PT_SpawnerShard_3|air
PT_Spawner_Witch_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerSpawner def:WITCH|PT_Spawner_Witch