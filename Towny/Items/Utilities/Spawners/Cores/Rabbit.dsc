# Sheep can be used to obtain wool, but without awareness they won't be infinite wool
PT_SpawnerCore_Rabbit:
  type: item
  debug: false
  material: rabbit_foot
  display name: <&e>Rabbit Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventPlace: true
  lore:
  - <&f>Mob Type: <&6>Rabbit
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Rabbit spawner
  - <&f>[<&a>Rare<&f>]
PT_SpawnerCore_Rabbit_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:RABBIT|PT_SpawnerCore_Rabbit
    on player kills rabbit:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[310]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Rabbit:++
        - drop PT_SpawnerCore_Rabbit <context.entity.location>
    on rabbit spawns because BREEDING:
      - flag <context.entity> from_spawner