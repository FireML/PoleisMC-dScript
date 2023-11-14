PT_SpawnerCore_ZombifiedPiglin:
  debug: false
  type: item
  material: gold_nugget
  display name: <&e>Zombified Piglin Core
  mechanisms:
    custom_model_data: 603
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Zombified Piglin
  - <&f>Shard Tier: <&6>4
  - <empty>
  - <&f>Used to craft a Zombified Piglin spawner
  - <&f>[<&6>Legendary<&f>]

PT_SpawnerCore_ZombifiedPiglin_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
    - run PT_Spawners_registerCore def:ZombifiedPiglin|PT_SpawnerCore_ZombifiedPiglin
    on player kills Zombified_Piglin:
    - stop if:<context.entity.has_flag[from_spawner]>
    - if <util.random.int[1].to[2048]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<context.damager>]>:
      - define entityType zombified_piglin
      - inject pt_spawners_applycorecooldown
      - flag server SpawnerDrops.Cores.ZombifiedPiglin:++
      - drop PT_SpawnerCore_ZombifiedPiglin <context.entity.location>