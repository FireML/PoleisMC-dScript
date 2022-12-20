PT_SpawnerCore_Allay:
  debug: false
  type: item
  material: allay_spawn_egg
  display name: <&e>Allay Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
  lore:
  - <&f>Mob Type: <&6>Allay
  - <&f>Shard Tier: <&6>4
  - <empty>
  - Used to craft an Allay spawner
  - <&f>[<&6><&l>Legendary<&f>]
PT_SpawnerCore_Allay_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:ALLAY|PT_SpawnerCore_Allay
    on player kills ALLAY:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - drop PT_SpawnerCore_Allay <context.entity.location>