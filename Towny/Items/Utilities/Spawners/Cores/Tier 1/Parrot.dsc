# Parrots can drop feathers
PT_SpawnerCore_Parrot:
  debug: false
  type: item
  material: cookie
  display name: <&e>Parrot Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventConsume: true
    PreventEntityUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Parrot
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Parrot spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Parrot_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PARROT|PT_SpawnerCore_Parrot
    on player right clicks PARROT with:COOKIE:
      - flag <context.entity> cookied:<player>
    on player kills PARROT:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType parrot
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Parrot:++
        - drop PT_SpawnerCore_Parrot <context.entity.location>
    on player tames PARROT:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType parrot
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Parrot:++
        - drop PT_SpawnerCore_Parrot <context.entity.location>