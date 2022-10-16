PT_SpawnerCore_Wolf:
  debug: false
  type: item
  material: wolf_spawn_egg
  display name: <&e>Wolf Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
  lore:
  - <&f>Mob Type: <&6>Wolf
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft an Wolf spawner
  - <&f>[<&9>Rare<&f>]
PT_SpawnerCore_Wolf_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:WOLF|PT_SpawnerCore_Wolf
    on player kills wolf:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Wolf:++
        - drop PT_SpawnerCore_Wolf <context.entity.location>
    on wolf spawns because BREEDING:
      - flag <context.entity> from_spawner