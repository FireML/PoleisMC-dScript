PT_SpawnerCore_WitherSkeleton:
  type: item
  debug: false
  material: coal
  display name: <&e>Wither Skeleton Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventFuel: true
  lore:
  - <&f>Mob Type: <&6>Wither Skeleton
  - <&f>Shard Tier: <&6>4
  - <empty>
  - <&f>Used to craft a Wither Skeleton spawner
  - <&f>[<&6>Legendary<&f>]

PT_SpawnerCore_WitherSkeleton_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:Wither_Skeleton|PT_SpawnerCore_WitherSkeleton
    on player kills Wither_Skeleton:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[2048]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType wither_skeleton
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Wither_Skeleton:++
        - drop PT_SpawnerCore_WitherSkeleton <context.entity.location>