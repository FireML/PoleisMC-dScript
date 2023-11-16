PT_SpawnerCore_TropicalFish:
  type: item
  debug: false
  material: tropical_fish
  display name: <&e>Tropical Fish Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Tropical Fish
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Tropical Fish spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_TropicalFish_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:TROPICALFISH|PT_SpawnerCore_TropicalFish
    on player fishes TROPICAL_FISH while CAUGHT_FISH:
      - if <util.random.int[1].to[768]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType tropical_fish
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.TropicalFish:++
        - determine CAUGHT:PT_SpawnerCore_TropicalFish
    on player kills tropical_fish:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType tropical_fish
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.TropicalFish:++
        - drop PT_SpawnerCore_TropicalFish <context.entity.location>