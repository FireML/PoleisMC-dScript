# Guardians allow renewable generation of prismarine shards and crystals
PT_SpawnerCore_Guardian:
  debug: false
  type: item
  material: prismarine_crystals
  display name: <&e>Guardian Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Guardian
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Guardian spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Guardian_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:GUARDIAN|PT_SpawnerCore_Guardian
    on player kills ELDER_GUARDIAN:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]>  <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType guardian
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Guardian:++
        - drop PT_SpawnerCore_Guardian <context.entity.location>
    on player kills GUARDIAN:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]>  <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType guardian
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Guardian:++
        - drop PT_SpawnerCore_Guardian <context.entity.location>