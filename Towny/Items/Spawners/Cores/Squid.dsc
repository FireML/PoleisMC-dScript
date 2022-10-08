AR_SpawnerCore_Squid:
  type: item
  debug: false
  material: ink_sac
  display name: <&e>Squid Essence
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Squid
  - <&f>Shard Tier: <&6>2
  - <empty>
  - Used to craft a Squid spawner
  - <&f>[<&9>Rare<&f>]
AR_SpawnerCore_Squid_Register:
  type: world
  debug: false
  events:
    on custom event id:ar_register_spawner_modules:
      - run AR_Spawners_registerCore def:SQUID|AR_SpawnerCore_Squid
    on player kills squid:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[AR_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - flag server SpawnerDrops.Cores.Squid:++
        - drop AR_SpawnerCore_Squid <context.entity.location>