# Enderman drop ender pearls, but alone ender pearls aren't that useful
PT_SpawnerCore_Enderman:
  debug: false
  type: item
  material: ender_eye
  display name: <&e>Enderman Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
  lore:
  - <&f>Mob Type: <&6>Enderman
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft an Enderman spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Enderman_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:ENDERMAN|PT_SpawnerCore_Enderman
    on player kills ENDERMAN:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType enderman
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Enderman:++
        - drop PT_SpawnerCore_Enderman <context.entity.location>