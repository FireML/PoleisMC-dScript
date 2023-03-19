PT_SpawnerCore_Zoglin:
  type: item
  debug: false
  material: rotten_flesh
  display name: <&e>Zoglin Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  flags:
    PreventConsume: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Zoglin
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Zoglin spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Zoglin_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:ZOGLIN|PT_SpawnerCore_Zoglin
    on player kills zoglin:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Zoglin:++
        - drop PT_SpawnerCore_Zoglin <context.entity.location>