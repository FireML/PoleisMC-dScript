PT_SpawnerCore_Chicken:
  debug: false
  type: item
  material: feather
  display name: <&e>Chicken Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Chicken
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Chicken spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Chicken_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:CHICKEN|PT_SpawnerCore_Chicken
    on player kills CHICKEN:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType chicken
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Chicken:++
        - drop PT_SpawnerCore_Chicken <context.entity.location>
    on CHICKEN spawns because EGG|BREEDING:
      - flag <context.entity> from_spawner