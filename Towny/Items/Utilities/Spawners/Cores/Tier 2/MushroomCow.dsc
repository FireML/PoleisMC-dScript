# Mooshrooms can provide unlimited food
#  renewable mushrooms, and leather
PT_SpawnerCore_MushroomCow:
  debug: false
  type: item
  material: mooshroom_spawn_egg
  display name: <&e>Mooshroom Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Mooshroom
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Mooshroom spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_MushroomCow_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:MUSHROOM_COW|PT_SpawnerCore_MushroomCow
    on player shears MUSHROOM_COW:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType mushroom_cow
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.MushroomCow:++
        - drop PT_SpawnerCore_MushroomCow <context.entity.location>
    on player kills MUSHROOM_COW:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType mushroom_cow
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.MushroomCow:++
        - drop PT_SpawnerCore_MushroomCow <context.entity.location>
    on MUSHROOM_COW spawns because BREEDING:
      - flag <context.entity> from_spawner