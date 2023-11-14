PT_SpawnerCore_Ravager:
  debug: false
  type: item
  material: ravager_spawn_egg
  display name: <&e>Ravager Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Ravager
  - <&f>Shard Tier: <&6>4
  - <empty>
  - <&f>Used to craft an Ravager spawner
  - <&f>[<&6>Legendary<&f>]

PT_SpawnerCore_Ravager_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:RAVAGER|PT_SpawnerCore_Ravager
    on player kills Ravager:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[2048]>  <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType ravager
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Ravager:++
        - drop PT_SpawnerCore_Ravager <context.entity.location>