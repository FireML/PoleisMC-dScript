BackpackCommand:
  type: command
  name: backpack
  description: Gives you a backpack
  usage: /backpack [type] <&lt>player<&gt>
  tab completions:
    1: wooden|copper|iron|gold|diamond|netherite
    2: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
  permission: poleis.admin.backpack
  script:
  - if <context.args.size> == 0:
      - narrate "<&c>Usage<&co> <&e>/backpack [type] <&lt>player<&gt>"
      - stop
  - define type <context.args.get[1].if_null[null]>
  - if <[type]> == null || <list[wooden|copper|iron|gold|diamond|netherite].contains[<[type]>].not>:
      - narrate "<&c>Please specify a type"
      - stop
  - define target <server.match_offline_player[<context.args.get[2].if_null[<player.name>]>]>
  - choose <[type]>:
      - case wooden:
          - give to:<[target].inventory> WoodenBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Wooden Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Wooden Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Wooden Backpack" targets:<[target]>
      - case copper:
          - give to:<[target].inventory> CopperBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Copper Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Copper Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Copper Backpack" targets:<[target]>
      - case iron:
          - give to:<[target].inventory> IronBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Iron Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Iron Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Iron Backpack" targets:<[target]>
      - case gold:
          - give to:<[target].inventory> GoldBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Gold Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Gold Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Gold Backpack" targets:<[target]>
      - case diamond:
          - give to:<[target].inventory> DiamondBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Diamond Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Diamond Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Diamond Backpack" targets:<[target]>
      - case netherite:
          - give to:<[target].inventory> NetheriteBackpack
          - announce to_console "<&a>Successfully given <[target].name> <&b>1x Netherite Backpack" if:<context.source_type.equals[server]>
          - narrate "<&a>Successfully given <[target].name> <&b>1x Netherite Backpack" if:<context.source_type.equals[player]>
          - narrate "<&a>You have been given <&b>1x Netherite Backpack" targets:<[target]>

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
    recipes:
       1:
            type: shaped
            input:
            - string|*log|string
            - *log|chest|*log
            - leather|*log|leather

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
    # Wooden
    on player places WoodenBackpack using:hand:
    - determine passively cancelled
    - inventory open d:WoodenBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes WoodenBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>
    # Copper
    on player places CopperBackpack using:hand:
    - determine passively cancelled
    - inventory open d:CopperBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes CopperBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>
    # Iron
    on player places IronBackpack using:hand:
    - determine passively cancelled
    - inventory open d:IronBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes IronBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>
    # Gold
    on player places GoldBackpack using:hand:
    - determine passively cancelled
    - inventory open d:GoldBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes GoldBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>
    # Diamond
    on player places DiamondBackpack using:hand:
    - determine passively cancelled
    - inventory open d:DiamondBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes DiamondBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>
    # Netherite
    on player places NetheriteBackpack using:hand:
    - determine passively cancelled
    - inventory open d:NetheriteBackpackInventory
    - if <context.item_in_hand.has_flag[contents]>:
      - inventory set destination:<player.open_inventory> origin:<context.item_in_hand.flag[contents]>
    on player closes NetheriteBackpackInventory:
    - inventory flag slot:hand contents:<context.inventory.list_contents>

    ## Exploit Fixer
    on player clicks *Backpack in *BackpackInventory:
    - determine cancelled
    on player drags *Backpack in *BackpackInventory:
    - determine cancelled
    on player clicks *Shulker_Box in *BackpackInventory:
    - determine cancelled
    on player drags *Shulker_Box in *BackpackInventory:
    - determine cancelled
    on player opens inventory:
    - if <context.inventory.location.material.name.contains[Shulker_Box]>:
        - flag <player> ShulkerOpen
        - narrate ShulkerOpened
    on player closes inventory flagged:ShulkerOpen:
    - flag <player> ShulkerOpen:!
    on player quits flagged:ShulkerOpen:
    - flag <player> ShulkerOpen:!
    - narrate ShulkerClosed
    on player clicks *Shulker_Box in inventory flagged:ShulkerOpen:
    - determine cancelled
    on player drags *Shulker_Box in inventory flagged:ShulkerOpen:
    - determine cancelled

    ## Oopsie Preventer
    on player places *Backpack using:off_hand:
    - determine cancelled

    ## Upgrade Events
    # Wooden -> Copper
    on player clicks WoodenBackpack in inventory with:Copper_Block:
    - determine passively cancelled
    - flag <player> backpackcontents:<context.item.flag[contents].if_null[<list[]>]>
    - take slot:<context.slot>
    - take cursoritem
    - give copperbackpack
    - playsound sound:BLOCK_ANVIL_PLACE <player>
    - flag <player> backpackcontents:!
    # Copper -> Iron
    on player clicks CopperBackpack in inventory with:Iron_Block:
    - determine passively cancelled
    - flag <player> backpackcontents:<context.item.flag[contents].if_null[<list[]>]>
    - take slot:<context.slot>
    - take cursoritem
    - give ironbackpack
    - playsound sound:BLOCK_ANVIL_PLACE <player>
    - flag <player> backpackcontents:!
    # Iron -> Gold
    on player clicks IronBackpack in inventory with:Gold_Block:
    - determine passively cancelled
    - flag <player> backpackcontents:<context.item.flag[contents].if_null[<list[]>]>
    - take slot:<context.slot>
    - take cursoritem
    - give goldbackpack
    - playsound sound:BLOCK_ANVIL_PLACE <player>
    - flag <player> backpackcontents:!
    # Gold -> Diamond
    on player clicks GoldBackpack in inventory with:Diamond_Block:
    - determine passively cancelled
    - flag <player> backpackcontents:<context.item.flag[contents].if_null[<list[]>]>
    - take slot:<context.slot>
    - take cursoritem
    - give diamondbackpack
    - playsound sound:BLOCK_ANVIL_PLACE <player>
    - flag <player> backpackcontents:!
    # Diamond -> Netherite
    on player clicks DiamondBackpack in inventory with:Netherite_Block:
    - determine passively cancelled
    - flag <player> backpackcontents:<context.item.flag[contents].if_null[<list[]>]>
    - take slot:<context.slot>
    - take cursoritem
    - give netheritebackpack
    - playsound sound:BLOCK_ANVIL_PLACE <player>
    - flag <player> backpackcontents:!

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