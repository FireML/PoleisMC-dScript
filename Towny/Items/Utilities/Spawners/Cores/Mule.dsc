# Mules are similar to horses
PT_SpawnerCore_Mule:
  debug: false
  type: item
  material: mule_spawn_egg
  display name: <&e>Mule Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  flags:
    PreventUse: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Mule
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Mule spawner
  - <&f>[<&9>Rare<&f>]
PT_SpawnerCore_Mule_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:Mule|PT_SpawnerCore_Mule
    on player tames MULE:
      - if <util.random.int[1].to[128]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Mule:++
        - drop PT_SpawnerCore_Mule <context.entity.location>
    on MULE spawns because BREEDING:
      - if <util.random.int[1].to[64]> <= 1:
        - flag server SpawnerDrops.Cores.Mule:++
        - drop PT_SpawnerCore_Mule <context.entity.location>