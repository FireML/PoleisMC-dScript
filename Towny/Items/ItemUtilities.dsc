# PoleisMC Item Utilities
# Created by MiniMuleNZ
# Updated by FireML [06/08/2022] [dd/mm/yyyy]

# 08/10/2022 - FireML
# Replace all Prefixes with "<server.flag[ServerName]>"
# Update Permissions to the new server name

ItemUtilities_Handler:
    type: world
    debug: false
    events:
        on player drops item permission:poleis.user.antidrop:
        # If the item has the AntiDrop flag, deny the drop
        - if <context.item.has_flag[AntiDrop]>:
            # If there's no inventory space, then we're really sorry...
            - if <player.inventory.can_fit[<context.item>].not>:
                - narrate "<server.flag[ServerName]> <&e>»<&c> Could not prevent dropping this item because your inventory is full!"
                - stop
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is protected from accidental drops! Do <&c><element[/antidrop disable hand].on_click[/antidrop disable hand].on_hover[<&color[#87CEEB]>Toggle AntiDrop for the item in hand]><&color[#87CEEB]> to disable protection."
            - determine cancelled
            - stop
        # If the player has disabled the anti-drop, exit
        - if <player.has_flag[AntiDropOff]>:
            - stop
        # If this item doesn't have durability, exit
        - if <context.item.max_durability> < 1:
            - stop
        # If this item has been flagged as temporarily droppable, exit
        - if <player.has_flag[AntiDropRepeat]> && <player.flag[AntiDropRepeat].as[item]> == <context.item>:
            - flag <player> AntiDropRepeat:!
            - stop
        # If there is no inventory space, we can't prevent the drop
        - if <player.inventory.can_fit[<context.item>].not>:
            - narrate "<server.flag[ServerName]> <&e>»<&c> Could not prevent dropping this item because your inventory is full!"
            - stop
        # Otherwise, flag this item for 5 seconds on the player, and notify them of the prevention
        - flag <player> AntiDropRepeat:<context.item> duration:5s
        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Prevented dropping this item. Press <&c><&keybind[key.drop]><&color[#87CEEB]> to confirm dropping, or do <&c><element[/antidrop].on_click[/antidrop].on_hover[<&color[#87CEEB]>Toggle AntiDrop]><&color[#87CEEB]> to disable automatic antidrop."
        - determine cancelled
        on player places block:
        # If the item has the AntiPlace flag, block placement
        - if <context.item_in_hand.has_flag[AntiPlace]>:
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is protected from accidental placement! Do <&c><element[/antiplace disable].on_click[/antiplace disable].on_hover[<&color[#87CEEB]>Disable AntiPlace for the item in hand]><&color[#87CEEB]> to disable protection."
            - determine cancelled
        on player item takes damage permission:poleis.user.durability:
        # If the player has notifications disabled, exit
        - if <player.has_flag[DurabilityAlert]> && <player.flag[DurabilityAlert].is_integer.not>:
            - stop
        # Determine whether the item is in the danger zone
        - define threshold <player.flag[DurabilityAlert].if_null[10]>
        - define durability <context.item.max_durability.sub_int[<context.item.durability>]>
        - define percent <[durability].div[<context.item.max_durability>].mul[100]>
        - if <[percent]> < <[threshold]> && <player.has_flag[DurabilityAlertCooldown.<context.slot>].not>:
            # Add a flag on this slot limiting notifications to 5 minute intervals so we don't spam the player with notifications
            - flag <player> DurabilityAlertCooldown.<context.slot>:true duration:5m
            # Get the name of the item - if it has a display name, use it, otherwise use the material name
            - if <context.item.has_display>:
                - define itemName <context.item.display>
            - else:
                - define itemName <context.item.material.translated_name>
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Your [<element[<[itemName]>].hover_item[<context.item>]>] is below <[threshold]><&pc> durability (<[percent].round_down_to_precision[1]><&pc>). You should consider repairing it, or crafting a replacement!"

AntiDrop_Command:
    type: command
    debug: false
    name: antidrop
    description: Manage how, when, and which items you can drop
    usage: /antidrop [enable/disable] [hand]
    permission: poleis.user.antidrop
    tab completions:
        1: enable|disable
        2: hand
    script:
        # If there are no arguments, just toggle the general antidrop
        - if <context.args.size> == 0:
            # If the player has the flag, remove it
            - if <player.has_flag[AntiDropOff]>:
                - flag <player> AntiDropOff:!
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> All armor and tools are now protected from accidental drops."
                - stop
            # Otherwise, add it
            - else:
                - flag <player> AntiDropOff:true
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Armor and tools are no longer protected from accidental drops unless you manually protected them."
                - stop
        # Otherwise switch on the first argument
        - choose <context.args.get[1].to_lowercase>:
            # If the player chose enable...
            - case enable:
                # And there is a second argument...
                - if <context.args.size> > 1:
                    - define handItem <player.item_in_hand.material.name>
                    # If the second arugment isn't 'hand', error out
                    - if <context.args.get[2].to_lowercase> != hand:
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Second argument must be 'hand' or omitted."
                        - stop
                    # If there is no item in the player's hand, error out
                    - else if <[handItem]> == air:
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You must be holding an item in hand to set hand protection."
                        - stop
                    # Otherwise, flag the item as antidrop
                    - else:
                        - inventory flag slot:hand AntiDrop:true
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is now protected against accidental drops."
                        - stop
                # And there isn't a second argument...
                - else:
                    # Turn the player's generic anti-drop on
                    - flag <player> AntiDropOff:!
                    - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> All armor and tools are now protected from accidental drops."
                    - stop
            # If the player chose disable...
            - case disable:
                # And there is a second argument...
                - if <context.args.size> > 1:
                    - define handItem <player.item_in_hand.material.name>
                    # If the second argument isn't 'hand', error out
                    - if <context.args.get[2].to_lowercase> != hand:
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Second argument must be 'hand' or omitted."
                        - stop
                    # If there is no item in the player's hand, error out
                    - else if <[handItem]> == air:
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You must be holding an item in hand to set hand protection"
                        - stop
                    # Otherwise, unflag the item as antidrop
                    - else:
                        - inventory flag slot:hand AntiDrop:!
                        - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is no longer protected against accidental drops."
                        - stop
                # And there isn't a second argument...
                - else:
                    # Turn the player's generic anti-drop off
                    - flag <player> AntiDropOff:true
                    - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Armor and tools are no longer protected from accidental drops unless you manually protected them."
                    - stop
            # If the player didn't type 'disable' or 'enable', error out
            - default:
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> First argument must be 'enable' or 'disable'."

AntiPlace_Command:
    type: command
    debug: false
    name: antiplace
    description: Manage whether items in your hand can be placed on the ground
    usage: /antiplace [enable/disable]
    permission: poleis.user.antiplace
    tab completions:
        1: enable|disable
    script:
        # Get the item in hand
        - define handItem <player.item_in_hand.material.name>
        # If there isn't an item, that's an error
        - if <[handItem]> == air:
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Must be holding an item in your hand to set protection"
            - stop
        # If there is an item, check which operation we're performing
        - if <context.args.is_empty>:
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> First argument must be 'enable' or 'disable'."
            - stop
        - choose <context.args.get[1].to_lowercase>:
            - case enable:
                # Flag the item in the held slot as unplaceable, and notify the player
                - inventory flag slot:<player.held_item_slot> AntiPlace:true
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is now protected against accidental placement"
            - case disable:
                # Delete the flag on the item and notify the player
                - inventory flag slot:<player.held_item_slot> AntiPlace:!
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> This item is no longer protected against accidental placement"
            - default:
                # The input was bad, ask the player to try again
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> First argument must be 'enable' or 'disable'."

Durability_Command:
    type: command
    debug: false
    name: durability
    description: Toggle and set durability warnings for your equipment
    usage: /durability [off/percent]
    permission: poleis.user.durability
    tab completions:
        1: off
    script:
        # If there are no arguments, return the current status of the durability protection
        - if <context.args.size> == 0:
            - if <player.has_flag[DurabilityAlert].not>:
                # If the player hasn't set a custom durability warning or disabled it, notifications are at 10%
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You will be notified if damage to your equipment reduces it below 10<&pc>."
            - else if <player.flag[DurabilityAlert].is_integer.not>:
                # If the durability flag is set to a non-integer, the player has disabled the alerts
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Equipment durability alerts are disabled. Use <&c>/durability <&lt>#<&gt> <&color[#87CEEB]>to enable them."
            - else:
                # Otherwise, show the player the percentage they've set their alert at
                - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You will be notified if damage to your equipment reduces it below <player.flag[DurabilityAlert]><&pc>"
        # If the first argument is 'off'
        - else if <context.args.get[1].to_lowercase> == off:
            # Turn the alerts off for the player and let them know
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You will no longer be notified if your equipment durability gets low."
            - flag <player> DurabilityAlert:false
        # If the first argument wasn't off, but also isn't a whole number between 1 and 100
        - else if <context.args.get[1].is_integer.not> || <context.args.get[1]> < 1 || <context.args.get[1]> > 100:
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> Please specify an integer percentage between 1 and 100 to set your durability warning level"
        # Otherwise, set the players durability alert to their chosen number
        - else:
            - flag <player> DurabilityAlert:<context.args.get[1]>
            - narrate "<server.flag[ServerName]> <&e>»<&color[#87CEEB]> You will be notified if damage to your equipment reduces it below <context.args.get[1]><&pc>"