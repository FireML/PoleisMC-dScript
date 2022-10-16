PT_SpawnerCore_Axolotl:
  debug: false
  type: item
  material: axolotl_bucket
  display name: <&e>Axolotl Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventUse: true
  lore:
  - <&f>Mob Type: <&6>Axolotl
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft an Axolotl spawner
  - <&f>[<&9>Rare<&f>]
PT_SpawnerCore_Axolotl_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:AXOLOTL|PT_SpawnerCore_Axolotl
    on player kills axolotl:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Axolotl:++
        - drop PT_SpawnerCore_Axolotl <context.entity.location>
    on axolotl spawns because BREEDING:
      - flag <context.entity> from_spawner