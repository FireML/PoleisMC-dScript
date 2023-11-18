PT_SpawnerCore_Phantom:
  debug: false
  type: item
  material: phantom_membrane
  display name: <&e>Phantom Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Phantom
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Phantom spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Phantom_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
    - run PT_Spawners_registerCore def:Phantom|PT_SpawnerCore_Phantom
    on player kills Phantom:
    - stop if:<context.entity.has_flag[from_spawner]>
    - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
      - define entityType phantom
      - inject pt_spawners_applycorecooldown
      - flag server SpawnerDrops.Cores.Phantom:++
      - drop PT_SpawnerCore_Phantom <context.entity.location>
