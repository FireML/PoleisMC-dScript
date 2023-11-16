PT_SpawnerCore_Salmon:
  type: item
  debug: false
  material: salmon
  display name: <&e>Salmon Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Salmon
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Salmon spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Salmon_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SALMON|PT_SpawnerCore_Salmon
    on player fishes SALMON while CAUGHT_FISH:
      - if <util.random.int[1].to[768]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType salmon
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Cod:++
        - determine CAUGHT:PT_SpawnerCore_Cod
    on player kills salmon:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType salmon
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Salmon:++
        - drop PT_SpawnerCore_Salmon <context.entity.location>