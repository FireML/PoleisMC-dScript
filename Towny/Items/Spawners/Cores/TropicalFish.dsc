AR_SpawnerCore_TropicalFish:
  type: item
  debug: false
  material: tropical_fish
  display name: <&e>Tropical Fish Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventEat: true
  lore:
  - <&f>Mob Type: <&6>Tropical Fish
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Tropical Fish spawner
  - <&f>[<&9>Rare<&f>]
AR_SpawnerCore_TropicalFish_Register:
  type: world
  debug: false
  events:
    on custom event id:ar_register_spawner_modules:
      - run AR_Spawners_registerCore def:TROPICALFISH|AR_SpawnerCore_TropicalFish
    on player fishes TROPICAL_FISH while CAUGHT_FISH:
      - if <util.random.int[1].to[2560]> <= <proc[AR_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.TropicalFish:++
        - determine CAUGHT:AR_SpawnerCore_TropicalFish
    on player kills tropical_fish:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[AR_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.TropicalFish:++
        - drop AR_SpawnerCore_TropicalFish <context.entity.location>