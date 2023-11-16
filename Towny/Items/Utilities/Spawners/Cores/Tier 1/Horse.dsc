# Horses drop leather, but you should also feel bad about killing them
PT_SpawnerCore_Horse:
  debug: false
  type: item
  material: hay_block
  display name: <&e>Horse Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventPlace: true
    PreventEntityUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Horse
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Horse spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Horse_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:HORSE|PT_SpawnerCore_Horse
    on player tames HORSE:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType horse
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Horse:++
        - drop PT_SpawnerCore_Horse <context.entity.location>
    on player kills HORSE:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType horse
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Horse:++
        - drop PT_SpawnerCore_Horse <context.entity.location>
    on HORSE spawns because BREEDING:
      - flag <context.entity> from_spawner