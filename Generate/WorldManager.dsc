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
    - if <context.args.get[1].if_null[null]> == null:
        - announce to_console "<&c>Correct Usage:"
        - announce to_console "<&b>/resourceadmin delete"
        - announce to_console "<&b>/resourceadmin setup"
        - stop
    - choose <context.args.first>:
        - case delete:
            - if <world[Resource].exists.not>:
                - announce to_console "<&c>Resource doesn't exist! Did you mean <&b>/resourceadmin setup<&c>?"
                - stop
            - else:
                - inject ResourceDeletion
        - case setup:
            - if <world[Resource].exists.not>:
                - announce to_console "<&a>Resource Setup Starting..."
                # Set up Resource
                - createworld Resource
                - waituntil <world[Resource].exists>
                - worldborder Resource size:16000
                - adjust <world[Resource]> difficulty:HARD
                - announce to_console "<&b>Resource has been set up!"
                - execute as_server "fcp fillvanilla 25 Resource"
            - else:
                - announce to_console "<&c>Resource already exists!"
            - if <world[Resource_nether].exists.not>:
                # Set up Resource_nether
                - createworld Resource_nether environment:NETHER
                - waituntil <world[Resource_nether].exists>
                - adjust <world[Resource_nether]> difficulty:HARD
                - worldborder Resource_nether size:16000
                - announce to_console "<&b>Resource_nether has been set up!"
                - execute as_server "fcp fillvanilla 25 Resource_nether"
            - else:
                - announce to_console "<&c>Resource Nether already exists!"
            - if <world[Resource_the_end].exists.not>:
                # Set up Resource_the_end
                - createworld Resource_the_end environment:THE_END
                - waituntil <world[Resource_the_end].exists>
                - worldborder Resource_the_end size:16000
                - adjust <world[Resource_the_end]> difficulty:HARD
                - announce to_console "<&b>Resource_the_end has been set up!"
                - execute as_server "fcp fillvanilla 25 Resource_the_end"
            - else:
                - announce to_console "<&c>Resource End already exists!"
            - wait 1s
            - announce to_console "<&a>Resource Setup Complete!"

ResourceDeletion:
    type: task
    debug: false
    script:
    - announce to_console "<&b>Resource Deletion Starting..."
    # Delete Resource
    - adjust <world[Resource]> destroy
    - waituntil <world[Resource].exists.not>
    - announce to_console "<&c>Removed Resource"
    # Delete Resource_nether
    - adjust <world[Resource_nether]> destroy
    - waituntil <world[Resource_nether].exists.not>
    - announce to_console "<&c>Removed Resource_nether"
    # Delete Resource_the_end
    - adjust <world[Resource_the_end]> destroy
    - waituntil <world[Resource_the_end].exists.not>
    - announce to_console "<&c>Removed Resource_the_end"
    - wait 1s
    - announce to_console "<&a>Resource Deletion Complete!"
