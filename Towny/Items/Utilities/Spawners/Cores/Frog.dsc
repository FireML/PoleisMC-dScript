PT_SpawnerCore_Frog:
  debug: false
  type: item
  material: frogspawn
  display name: <&e>Frog Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventPlace: true
  lore:
  - <&f>Mob Type: <&6>Frog
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Frog spawner
  - <&f>[<&9>Rare<&f>]
PT_SpawnerCore_Frog_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:FROG|PT_SpawnerCore_Frog
    on player kills frog:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Frog:++
        - drop PT_SpawnerCore_Frog <context.entity.location>
    on frog spawns because BREEDING:
      - flag <context.entity> from_spawner