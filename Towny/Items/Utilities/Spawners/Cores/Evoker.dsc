PT_SpawnerCore_Evoker:
  debug: false
  type: item
  material: emerald
  display name: <&e>Evoker Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Evoker
  - <&f>Shard Tier: <&6>3
  - <empty>
  - Used to craft an Evoker spawner
  - <&f>[<&d>Epic<&f>]
PT_SpawnerCore_Evoker_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:EVOKER|PT_SpawnerCore_Evoker
    on player kills Evoker:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]>  <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Evoker:++
        - drop PT_SpawnerCore_Evoker <context.entity.location>