PT_SpawnerCore_Evoker:
  debug: false
  type: item
  material: evoker_spawn_egg
  display name: <&e>Evoker Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Evoker
  - <&f>Shard Tier: <&6>4
  - <empty>
  - <&f>Used to craft an Evoker spawner
  - <&f>[<&6>Legendary<&f>]

PT_SpawnerCore_Evoker_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:EVOKER|PT_SpawnerCore_Evoker
    on player kills Evoker:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[2048]>  <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType evoker
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Evoker:++
        - drop PT_SpawnerCore_Evoker <context.entity.location>