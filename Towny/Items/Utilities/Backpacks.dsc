WoodenBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&color[#966F33]>Wooden Backpack
    lore:
    - <&b>Has <&6>9 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODM1MWU1MDU5ODk4MzhlMjcyODdlN2FmYmM3Zjk3ZTc5NmNhYjVmMzU5OGE3NjE2MGMxMzFjOTQwZDBjNSJ9fX0=
    flags:
      backpacktype: wooden

CopperBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&color[#B87333]>Copper Backpack
    lore:
    - <&b>Has <&6>18 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTM3YTM1NTIyZjY3YjJhZjkyMzQ1NTkyODQ2YjcwMmI5YWZiOWQ3YzhkYmFkNWVhMTUwNjczYzllNDRkZTMifX19
    flags:
      backpacktype: copper
      id: <util.random.duuid>
      contents: <player.flag[backpackcontents].if_null[<list[]>]>
      PreventEquip: true

IronBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&7>Iron Backpack
    lore:
    - <&b>Has <&6>27 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWJkZjhkNTNiZGI5MzJjMjIzYzYyN2JiYjhjMWUwYzVlMzUxYTYxNmNkODA1NjkyOWM2NmU2ZGNlNDQ0MzNkYiJ9fX0=
    flags:
      backpacktype: iron
      id: <util.random.duuid>
      contents: <player.flag[backpackcontents].if_null[<list[]>]>
      PreventEquip: true

GoldBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&6>Gold Backpack
    lore:
    - <&b>Has <&6>36 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI1NGFhY2JmNjIzMTc1ZmY5OGRmN2FlMzY2ZTBiODllOTE3MTM0NDE3NTJmM2NkZjk2NWYwMzhiMTc0YjUifX19
    flags:
      backpacktype: iron
      id: <util.random.duuid>
      contents: <player.flag[backpackcontents].if_null[<list[]>]>
      PreventEquip: true

DiamondBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&b>Diamond Backpack
    lore:
    - <&b>Has <&6>45 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGY3MGZhYjMyNDZmZTAyN2NlMGJiYTg4NWE3M2M2ZTgyZDhmZjhmMzU4MjMxZTg0NjFmOTU2NTYwY2ZhNThmIn19fQ==
    flags:
      backpacktype: diamond
      id: <util.random.duuid>
      contents: <player.flag[backpackcontents].if_null[<list[]>]>
      PreventEquip: true

NetheriteBackpack:
    type: item
    debug: false
    material: player_head
    display name: <&8>Netherite Backpack
    lore:
    - <&b>Has <&6>54 Inventory Slots
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjhjMTVhYTc5MmVjOTFmYzJkYWY1N2RiZjI3ZjM3YTg4NjUzODU0MWExODBhZjg4YjE0MTVlZTM3ZDEyYTcifX19
    flags:
      backpacktype: netherite
      id: <util.random.duuid>
      contents: <player.flag[backpackcontents].if_null[<list[]>]>
      PreventEquip: true

BackpackHandler:
  type: world
  debug: false
  events:
    ## Open Events
    on player places *Backpack using:hand:
    - determine passively cancelled
    - if <context.item_in_hand.has_flag[contents]>:
        - give <context.item_in_hand.flag[contents]>
    - take iteminhand
    - narrate "<&a>Backpacks have been removed. Giving you this backpack's contents."

WoodenBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []

CopperBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []

IronBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []

GoldBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []

DiamondBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []

NetheriteBackpackInventory:
  type: inventory
  debug: false
  inventory: chest
  title: Backpack
  slots:
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []
  - [] [] [] [] [] [] [] [] []

GetContents:
  type: procedure
  debug: false
  script:
  - determine <player.flag[backpackcontents].if_null[<list[]>]>

# Wood Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODM1MWU1MDU5ODk4MzhlMjcyODdlN2FmYmM3Zjk3ZTc5NmNhYjVmMzU5OGE3NjE2MGMxMzFjOTQwZDBjNSJ9fX0=
# Copper Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTM3YTM1NTIyZjY3YjJhZjkyMzQ1NTkyODQ2YjcwMmI5YWZiOWQ3YzhkYmFkNWVhMTUwNjczYzllNDRkZTMifX19
# Iron Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWJkZjhkNTNiZGI5MzJjMjIzYzYyN2JiYjhjMWUwYzVlMzUxYTYxNmNkODA1NjkyOWM2NmU2ZGNlNDQ0MzNkYiJ9fX0=
# Gold Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI1NGFhY2JmNjIzMTc1ZmY5OGRmN2FlMzY2ZTBiODllOTE3MTM0NDE3NTJmM2NkZjk2NWYwMzhiMTc0YjUifX19
# Diamond Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGY3MGZhYjMyNDZmZTAyN2NlMGJiYTg4NWE3M2M2ZTgyZDhmZjhmMzU4MjMxZTg0NjFmOTU2NTYwY2ZhNThmIn19fQ==
# Netherite Tier: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjhjMTVhYTc5MmVjOTFmYzJkYWY1N2RiZjI3ZjM3YTg4NjUzODU0MWExODBhZjg4YjE0MTVlZTM3ZDEyYTcifX19