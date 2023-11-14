# Sheep can be used to obtain wool, but without awareness they won't be infinite wool
PT_SpawnerCore_Sheep:
  type: item
  debug: false
  material: white_wool
  display name: <&e>Sheep Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventPlace: true
  lore:
  - <&f>Mob Type: <&6>Sheep
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Sheep spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Sheep_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SHEEP|PT_SpawnerCore_Sheep2
    on player kills sheep:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType sheep
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Sheep:++
        - drop PT_SpawnerCore_Sheep <context.entity.location>
    on sheep spawns because BREEDING:
      - flag <context.entity> from_spawner