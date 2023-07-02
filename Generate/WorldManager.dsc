LoadWorlds:
    type: world
    debug: false
    events:
        on server prestart:
        - createworld Resource
        - createworld Resource_nether environment:NETHER
        - createworld Resource_the_end environment:THE_END

ResourceAdmin_Command:
    type: command
    debug: false
    name: resourceadmin
    description: A command to easily set up the Resource Worlds
    usage: /resourceadmin [delete|setup]
    tab completions:
        1: delete|setup
    script:
    - stop if:<context.source_type.equals[server].not>
    - if <context.args.get[1].if_null[null]> == null:
        - announce to_console "<&c>Correct Usage:"
        - announce to_console "<&color[#87CEEB]>/resourceadmin delete"
        - announce to_console "<&color[#87CEEB]>/resourceadmin setup"
        - stop
    - choose <context.args.first>:
        - case delete:
            - inject ResourceDeletion
        - case setup:
            - if <world[Resource].exists.not>:
                - announce to_console "<&a>Resource Setup Starting..."
                # Set up Resource
                - createworld Resource
                - waituntil <world[Resource].exists>
                - worldborder Resource size:16000
                - adjust <world[Resource]> difficulty:HARD
                - announce to_console "<&color[#87CEEB]>Resource has been set up!"
                - execute as_server "chunky world Resource"
                - execute as_server "chunky worldborder"
                - execute as_server "chunky start"
            - else:
                - announce to_console "<&c>Resource already exists!"
            - if <world[Resource_nether].exists.not>:
                # Set up Resource_nether
                - createworld Resource_nether environment:NETHER
                - waituntil <world[Resource_nether].exists>
                - adjust <world[Resource_nether]> difficulty:HARD
                - worldborder Resource_nether size:16000
                - announce to_console "<&color[#87CEEB]>Resource_nether has been set up!"
                - execute as_server "chunky world Resource_nether"
                - execute as_server "chunky worldborder"
                - execute as_server "chunky start"
            - else:
                - announce to_console "<&c>Resource Nether already exists!"
            - if <world[Resource_the_end].exists.not>:
                # Set up Resource_the_end
                - createworld Resource_the_end environment:THE_END
                - waituntil <world[Resource_the_end].exists>
                - worldborder Resource_the_end size:16000
                - adjust <world[Resource_the_end]> difficulty:HARD
                - announce to_console "<&color[#87CEEB]>Resource_the_end has been set up!"
                - execute as_server "chunky world Resource_the_end"
                - execute as_server "chunky worldborder"
                - execute as_server "chunky start"
            - else:
                - announce to_console "<&c>Resource End already exists!"
            - wait 1s
            - announce to_console "<&a>Resource Setup Complete!"

ResourceDeletion:
    type: task
    debug: false
    script:
    - announce to_console "<&color[#87CEEB]>Resource Deletion Starting..."
    # Delete Resource
    - if <world[Resource].exists>:
        - adjust <world[Resource]> destroy
        - waituntil <world[Resource].exists.not>
        - announce to_console "<&c>Removed Resource"
    - else:
        - announce to_console "<&c>Resource does not exist! Skipping..."
    # Delete Resource_nether
    - if <world[Resource_nether].exists>:
        - adjust <world[Resource_nether]> destroy
        - waituntil <world[Resource_nether].exists.not>
        - announce to_console "<&c>Removed Resource_nether"
    - else:
        - announce to_console "<&c>Resource_nether does not exist! Skipping..."
    # Delete Resource_the_end
    - if <world[Resource_the_end].exists>:
        - adjust <world[Resource_the_end]> destroy
        - waituntil <world[Resource_the_end].exists.not>
        - announce to_console "<&c>Removed Resource_the_end"
    - else:
        - announce to_console "<&c>Resource_nether does not exist! Skipping..."
    - wait 1s
    - announce to_console "<&a>Resource Deletion Complete!"