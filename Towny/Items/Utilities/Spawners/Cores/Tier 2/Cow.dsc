PT_SpawnerCore_Cow:
  debug: false
  type: item
  material: beef
  display name: <&e>Cow Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Cow
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Cow spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Cow_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:COW|PT_SpawnerCore_Cow
    on player kills cow:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType cow
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Cow:++
        - drop PT_SpawnerCore_Cow <context.entity.location>
    on cow spawns because BREEDING:
      - flag <context.entity> from_spawner