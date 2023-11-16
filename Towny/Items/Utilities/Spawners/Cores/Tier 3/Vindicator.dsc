PT_SpawnerCore_Vindicator:
  type: item
  debug: false
  material: emerald
  display name: <&e>Vindicator Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Vindicator
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Vindicator spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Vindicator_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:VINDICATOR|PT_SpawnerCore_Vindicator
    on player kills Vindicator:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType vindicator
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Vindicator:++
        - drop PT_SpawnerCore_Vindicator <context.entity.location>