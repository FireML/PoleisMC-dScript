PT_SpawnerCore_Pillager:
  type: item
  debug: false
  material: pillager_spawn_egg
  display name: <&e>Pillager Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
  lore:
  - <&f>Mob Type: <&6>Pillager
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Pillager spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Pillager_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PILLAGER|PT_SpawnerCore_Pillager
    on player kills pillager:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType pillager
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Pillager:++
        - drop PT_SpawnerCore_Pillager <context.entity.location>