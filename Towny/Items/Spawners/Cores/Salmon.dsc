AR_SpawnerCore_Salmon:
  type: item
  debug: false
  material: salmon
  display name: <&e>Salmon Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventEat: true
  lore:
  - <&f>Mob Type: <&6>Salmon
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Salmon spawner
  - <&f>[<&9>Rare<&f>]
AR_SpawnerCore_Salmon_Register:
  type: world
  debug: false
  events:
    on custom event id:ar_register_spawner_modules:
      - run AR_Spawners_registerCore def:SALMON|AR_SpawnerCore_Salmon
    on player fishes SALMON while CAUGHT_FISH:
      - if <util.random.int[1].to[3840]> <= <proc[AR_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Cod:++
        - determine CAUGHT:AR_SpawnerCore_Cod
    on player kills salmon:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[384]> <= <proc[AR_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Salmon:++
        - drop AR_SpawnerCore_Salmon <context.entity.location>