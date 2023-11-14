# This is dropped by Cats and Ocelots because they have the same drops.

PT_SpawnerCore_Cat:
  debug: false
  type: item
  material: cat_spawn_egg
  display name: <&e>Cat Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Cat
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Cat spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Cat_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:CAT|PT_SpawnerCore_Cat
    on player kills CAT|OCELOT:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType cat
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Cat:++
        - drop PT_SpawnerCore_Cat <context.entity.location>