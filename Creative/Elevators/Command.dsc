Elevator_Command:
    type: command
    debug: false
    name: elevator
    description: Allows users to manage elevators
    usage: /elevator fix|adjust|giveblock [material]
    tab completions:
      1: adjust|giveblock|fix
      2: <context.args.get[1].if_null[false].equals[adjust].if_true[<server.material_types.filter[is_solid].parse[name].exclude[dragon_egg]>].if_false[<empty>]>
    permission: poleis.admin.elevators
    script:
    - choose <context.args.first>:
        - default:
            - narrate "/elevator fix/adjust [material]" format:usage_format
            - stop

        - case adjust:
            - define possibleblocks <server.material_types.filter[is_solid].parse[name]>
            - define material <material[<context.args.get[2]>]>
            - define materialName <[material].name>
            - if <context.args.size> <= 1:
                - narrate "<&c>You must specify a block to change to!"
                - stop
            - if <server.material_types.filter[is_solid].parse[name].exclude[dragon_egg].contains[<[materialName]>].not>:
                - narrate "<&c><[materialName]> is not valid!"
                - stop
            - else if:<server.material_types.filter[is_solid].parse[name].exclude[dragon_egg].contains[<[materialName]>]>:
                - if <player.cursor_on_solid.has_flag[Elevator]>:
                    - modifyblock <player.cursor_on_solid> <[materialName]>
                    - flag <player.cursor_on> Elevator.Material:<[materialName]>
                    - narrate "<&color[#87CEEB]>Successfully modified the Elevator Block"
                - else:
                    - narrate "<&c>This block is not an elevator!"

        - case giveblock:
            - give Elevator_Block to:<player.inventory>
            - narrate "<&color[#87CEEB]>You have been given an elevator block"

        - case fix:
            # Define the location for easy reference
            - define location <player.cursor_on[5]>
            # Check if the block exists
            - if <[location].exists.not>:
                - narrate "<&c>Please look at a block"
                - stop
            # Check if the block is an elevator
            - if <[location].has_flag[Elevator].not> && <[location].chunk.flag[Elevators.<[location].x>-<[location].z>].contains[<[location].y>].not>:
                - narrate "<&c>This block is not an elevator"
                - stop
            # Remove the Elevator
            - define loc <[location]>
            - define drop true
            - inject Elevator_Remove