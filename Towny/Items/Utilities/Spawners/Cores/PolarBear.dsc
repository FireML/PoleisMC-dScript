# Polar bears can drop cod or salmon
PT_SpawnerCore_PolarBear:
  debug: false
  type: item
  material: snowball
  display name: <&e>Polar Bear Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Polar Bear
  - <&f>Shard Tier: <&6>1
  - <empty>
  - Used to craft a Polar Bear spawner
  - <&f>[<&a>Uncommon<&f>]
PT_SpawnerCore_PolarBePT_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:POLAR_BEAR|PT_SpawnerCore_PolarBear
      - run PT_Spawners_registerCore def:POLARBEAR|PT_SpawnerCore_PolarBear
    on player kills POLAR_BEAR:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[128]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.PolarBear:++
        - drop PT_SpawnerCore_PolarBear <context.entity.location>