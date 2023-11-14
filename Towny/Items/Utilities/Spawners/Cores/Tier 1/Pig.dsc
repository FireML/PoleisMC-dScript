# Pigs for pork. More meat for the grinder
PT_SpawnerCore_Pig:
  debug: false
  type: item
  material: porkchop
  display name: <&e>Pig Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventConsume: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Pig
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Pig spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Pig_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PIG|PT_SpawnerCore_Pig
    on player kills PIG:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType pig
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Pig:++
        - drop PT_SpawnerCore_Pig <context.entity.location>
    on PIG spawns because BREEDING:
      - flag <context.entity> from_spawner