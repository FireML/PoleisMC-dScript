# Cave spiders can be used to obtain string and spider eyes
# They are not in themselves that useful, but cave spider spawners are
# rare and cave spiders do not spawn naturally
PT_SpawnerCore_CaveSpider:
  type: item
  debug: false
  material: cobweb
  display name: <&e>Cave Spider Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventPlace: true
  lore:
  - <&f>Mob Type: <&6>Cave Spider
  - <&f>Shard Tier: <&6>3
  - <empty>
  - Used to craft a Cave Spider spawner
  - <&f>[<&d>Epic<&f>]
PT_SpawnerCore_CaveSpider_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:CAVE_SPIDER|PT_SpawnerCore_CaveSpider
      - run PT_Spawners_registerCore def:CAVESPIDER|PT_SpawnerCore_CaveSpider
    on player breaks spawner:
      - stop if:<context.location.has_flag[spawner]>
      - stop if:<context.location.spawner_type.advanced_matches[CAVE_SPIDER].not>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.CaveSpider:++
        - drop PT_SpawnerCore_CaveSpider <context.location>