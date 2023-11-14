PT_SpawnerCore_Skeleton:
  debug: false
  type: item
  material: bone
  display name: <&e>Skeleton Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Skeleton
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Skeleton spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Skeleton_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SKELETON|PT_SpawnerCore_Skeleton
    on player kills SKELETON:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType skeleton
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Skeleton:++
        - drop PT_SpawnerCore_Skeleton <context.entity.location>
    on player breaks spawner:
      - stop if:<context.location.has_flag[spawner]>
      - stop if:<context.location.spawner_type.advanced_matches[SKELETON].not>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType skeleton
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Skeleton:++
        - drop PT_SpawnerCore_Skeleton <context.location>