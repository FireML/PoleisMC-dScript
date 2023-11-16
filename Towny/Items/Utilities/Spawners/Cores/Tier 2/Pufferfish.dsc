PT_SpawnerCore_Pufferfish:
  type: item
  debug: false
  material: pufferfish
  display name: <&e>Pufferfish Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Pufferfish
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Pufferfish spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Pufferfish_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PUFFERFISH|PT_SpawnerCore_Pufferfish
    on player fishes PUFFERFISH while CAUGHT_FISH:
      - if <util.random.int[1].to[768]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType pufferfish
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Pufferfish:++
        - determine CAUGHT:PT_SpawnerCore_Pufferfish
    on player kills pufferfish:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType pufferfish
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Pufferfish:++
        - drop PT_SpawnerCore_Pufferfish <context.entity.location>