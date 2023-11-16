PT_SpawnerCore_Creeper:
  debug: false
  type: item
  material: gunpowder
  display name: <&e>Creeper Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Creeper
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Creeper spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Creeper_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:CREEPER|PT_SpawnerCore_Creeper
    on player kills creeper:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <context.entity.powered>:
        - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
          - define entityType creeper
          - inject pt_spawners_applycorecooldown
          - flag server SpawnerDrops.Cores.Creeper:++
          - drop PT_SpawnerCore_Creeper <context.entity.location>
      - else:
        - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
          - define entityType creeper
          - inject pt_spawners_applycorecooldown
          - flag server SpawnerDrops.Cores.Creeper:++
          - drop PT_SpawnerCore_Creeper <context.entity.location>