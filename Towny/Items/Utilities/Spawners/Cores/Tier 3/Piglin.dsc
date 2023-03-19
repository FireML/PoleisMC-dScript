PT_SpawnerCore_Piglin:
  debug: false
  type: item
  material: golden_sword
  display name: <&e>Piglin Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
    PreventAttack: true
  lore:
  - <&f>Mob Type: <&6>Piglin
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Piglin spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Piglin_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
    - run PT_Spawners_registerCore def:Piglin|PT_SpawnerCore_Piglin
    on player kills Piglin:
    - stop if:<context.entity.has_flag[from_spawner]>
    - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
      - flag server SpawnerDrops.Cores.Piglin:++
      - drop PT_SpawnerCore_Piglin <context.entity.location>