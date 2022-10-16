# Pigs for pork. More meat for the grinder
PT_SpawnerCore_Pig:
  debug: false
  type: item
  material: porkchop
  display name: <&e>Pig Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  flags:
    PreventEat: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Pig
  - <&f>Shard Tier: <&6>1
  - <empty>
  - Used to craft a Pig spawner
  - <&f>[<&a>Uncommon<&f>]
  recipes:
    1:
      type: shapeless
      input: PT_SpawnerCore_Pig
PT_SpawnerCore_Pig_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PIG|PT_SpawnerCore_Pig
    on player kills PIG:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Pig:++
        - drop PT_SpawnerCore_Pig <context.entity.location>
    on PIG spawns because BREEDING:
      - flag <context.entity> from_spawner