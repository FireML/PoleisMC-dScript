PT_SpawnerCore_Stray:
  debug: false
  type: item
  material: bone
  display name: <&e>Stray Core
  mechanisms:
    custom_model_data: 602
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Stray
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Stray spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Stray_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
    - run PT_Spawners_registerCore def:Stray|PT_SpawnerCore_Stray
    on player kills Stray:
    - stop if:<context.entity.has_flag[from_spawner]>
    - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
      - define entityType stray
      - inject pt_spawners_applycorecooldown
      - flag server SpawnerDrops.Cores.Stray:++
      - drop PT_SpawnerCore_Stray <context.entity.location>
