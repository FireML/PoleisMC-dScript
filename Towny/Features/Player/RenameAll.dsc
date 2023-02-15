# RenameAll Command
# Written by FireML (23/09/2022)

RenameAllCommand:
    type: command
    debug: false
    name: renameall
    description: Renames all matching items in the player's inventory
    usage: /renameall [remove/<&lt>name<&gt>]
    tab completions:
      1: remove|<&lt>name<&gt>
    permission: poleis.user.renameall
    script:
    # Stop if the Player is holding nothing
    - if <player.item_in_hand.material.name> == air:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Please hold the item(s) you would like to rename!"
        - stop
    # Stop if no args are present
    - if <context.args.size> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must provide a new name for the item(s)!"
        - stop
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Define the item to mass-rename
    - define Item <player.item_in_hand>
    # Define the slot of the item
    - define Slot <player.held_item_slot>
    # Define the name with CMI color codes translated
    - define NewName <proc[TranslateCMIHex].context[<context.raw_args>].parse_color>
    # Stop if the new name is the same as the current name
    - if <player.item_in_hand.has_display> && <[NewName]> == <player.item_in_hand.display>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>The new name is the same as the current one!"
        - stop
    # Stop if we're removing an item's name when it doesn't have one
    - if <player.item_in_hand.has_display.not> && <context.raw_args> == remove:
        - narrate "<server.flag[ServerName]> <&7>» <&c>This item is not named!"
        - stop
    # Stop if the player's held item is a custom item
    - if <player.item_in_hand.script.exists>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You cannot mass-rename custom items!"
        - stop
    # Start the checked slot count at 0
    - define Renamed 0
    # Start checking inventory slots
    - foreach <player.inventory.find_all_items[<[Item].material.name>]> as:RenameSlot:
        - define Renamed:++
        # Remove the name if remove was chosen
        - if <context.raw_args> == remove:
            - inventory adjust slot:<[RenameSlot]> raw_nbt:<map.with[display].as[<map>]>
        # Rename the item if a name was set
        - else:
            - inventory adjust slot:<[RenameSlot]> display:<&r><[NewName]>
    # Stop if nothing was changed
    - if <[Renamed]> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Failed. Please contact an admin"
        - stop
    # Success messages
    - if <context.raw_args> == remove:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully removed the name of <[Renamed]> inventory slots of items!"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully renamed <&b><[Renamed]> <&a>inventory slots of items to <&r><[NewName]><&a>!"
