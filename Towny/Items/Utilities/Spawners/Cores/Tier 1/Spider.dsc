# Drops from Spider & Cave Spider - Same Drops

PT_SpawnerCore_Spider:
  type: item
  debug: false
  material: spider_eye
  display name: <&e>Spider Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Spider
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Spider spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Spider_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SPIDER|PT_SpawnerCore_Spider
    on player kills SPIDER:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType spider
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Spider:++
        - drop PT_SpawnerCore_Spider <context.entity.location>
    on player breaks spawner:
      - stop if:<context.location.has_flag[spawner]>
      - stop if:<context.location.spawner_type.advanced_matches[SPIDER|CAVE_SPIDER].not>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType spider
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Spider:++
        - drop PT_SpawnerCore_Spider <context.location>