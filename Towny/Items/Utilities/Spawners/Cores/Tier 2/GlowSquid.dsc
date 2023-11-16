PT_SpawnerCore_GlowSquid:
  debug: false
  type: item
  material: glow_ink_sac
  display name: <&e>Glow Squid Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Glow Squid
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Glow Squid spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_GlowSquid_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:GLOW_SQUID|PT_SpawnerCore_GlowSquid
    on player kills glow_squid:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType glow_squid
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.GlowSquid:++
        - drop PT_SpawnerCore_GlowSquid <context.entity.location>