PT_SpawnerCore_PiglinBrute:
  debug: false
  type: item
  material: golden_sword
  display name: <&e>Piglin Brute Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Piglin Brute
  - <&f>Shard Tier: <&6>4
  - <empty>
  - Used to craft a Piglin Brute spawner
  - <&f>[<&6>Legendary<&f>]
PT_SpawnerCore_PiglinBrute_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
    - run PT_Spawners_registerCore def:PiglinBrute|PT_SpawnerCore_PiglinBrute
    on player kills Piglin_Brute:
    - stop if:<context.entity.has_flag[from_spawner]>
    - if <util.random.int[1].to[192]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<context.damager>]>:
      - flag server SpawnerDrops.Cores.PiglinBrute:++
      - drop PT_SpawnerCore_PiglinBrute <context.entity.location>