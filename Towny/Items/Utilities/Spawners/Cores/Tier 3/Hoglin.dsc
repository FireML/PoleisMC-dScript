# Hoglin drop ender pearls, but alone ender pearls aren't that useful
PT_SpawnerCore_Hoglin:
  debug: false
  type: item
  material: leather
  display name: <&e>Hoglin Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Hoglin
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft an Hoglin spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Hoglin_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:HOGLIN|PT_SpawnerCore_Hoglin
    on player kills HOGLIN:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType hoglin
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Hoglin:++
        - drop PT_SpawnerCore_Hoglin <context.entity.location>