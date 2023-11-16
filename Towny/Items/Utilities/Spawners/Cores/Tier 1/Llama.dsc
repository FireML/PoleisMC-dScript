# Llamas drop leather, but you should also feel bad about killing them
PT_SpawnerCore_Llama:
  debug: false
  type: item
  material: llama_spawn_egg
  display name: <&e>Llama Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Llama
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Llama spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Llama_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:LLAMA|PT_SpawnerCore_Llama
    on player tames LLAMA:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType llama
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Llama:++
        - drop PT_SpawnerCore_Llama <context.entity.location>
    on player kills LLAMA|TRADER_LLAMA:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType llama
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Llama:++
        - drop PT_SpawnerCore_Llama <context.entity.location>
    on LLAMA spawns because BREEDING:
      - flag <context.entity> from_spawner