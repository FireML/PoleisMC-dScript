PT_SpawnerCore_Witch:
  type: item
  debug: false
  material: glass_bottle
  display name: <&e>Witch Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Witch
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Witch spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Witch_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:WITCH|PT_SpawnerCore_Witch
    on player kills witch:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType witch
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Witch:++
        - drop PT_SpawnerCore_Witch <context.entity.location>