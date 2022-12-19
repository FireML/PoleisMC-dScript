# Slimes drop slimeballs which are useful in redstone machines
PT_SpawnerCore_Slime:
  debug: false
  type: item
  material: slime_ball
  display name: <&e>Slime Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Slime
  - <&f>Shard Tier: <&6>3
  - <empty>
  - Used to craft a Slime spawner
  - <&f>[<&d>Epic<&f>]
PT_SpawnerCore_Slime_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SLIME|PT_SpawnerCore_Slime
    on SLIME spawns because SLIME_SPLIT:
      - flag <context.entity> from_spawner
    on SLIME dies by:player:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<context.damager>]>:
        - flag server SpawnerDrops.Cores.Slime:++
        - determine <context.drops.include_single[PT_SpawnerCore_Slime]>
    on loot generates:
      - stop if:<context.loot_table_id.equals[minecraft:chests/abandoned_mineshaft].not>
      - stop if:<player.exists.not>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Slime:++
        - determine LOOT:<context.items.include_single[PT_SpawnerCore_Slime]>