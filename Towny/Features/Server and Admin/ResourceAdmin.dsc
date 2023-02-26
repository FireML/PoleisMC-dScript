ResourceAdmin_Command:
    type: command
    debug: false
    name: resourceadmin
    description: A command to easily set up the Resource Worlds
    usage: /resourceadmin [delete/setup/announce/setevac]
    tab completions:
        1: delete|setup|announce|setevac
    permission: poleis.admin.resource
    script:
    - if <context.args.get[1].if_null[null]> == null:
        - narrate "<&c>Correct Usage:"
        - narrate "<&b>/resourceadmin delete"
        - narrate "<&b>/resourceadmin setup"
        - narrate "<&b>/resourceadmin announce"
        - narrate "<&b>/resourceadmin setevac"
        - stop
    - choose <context.args.first>:
        - case delete:
            - if <world[Resource].exists.not>:
                - narrate "<&c>Resource doesn't exist! Did you mean <&b>/resourceadmin setup<&c>?"
                - stop
            - else:
                - narrate "<&e>Are you sure you'd like to delete the Resource Worlds?"
                - narrate "<&a><element[Click here to confirm].on_click[/resourceadmin secretconfirmationcommandthatwontbeguessed]>"
        - case announce:
            - narrate "<&e>Are you sure you'd like to announce a reset?"
            - narrate "<&a><element[Click here to confirm].on_click[/resourceadmin secretconfirmationcommandthatwontbeguessed2]>"
        - case setup:
            - if <world[Resource].exists.not>:
                - narrate "<&a>Resource Setup Starting..."
                # Set up Resource
                - createworld Resource
                - waituntil <world[Resource].exists>
                - execute as_server "mvimport Resource normal"
                - worldborder Resource size:16000
                - adjust <world[Resource]> difficulty:HARD
                - narrate "<&b>Resource has been set up!"
            - else:
                - narrate "<&c>Resource already exists!"
            - if <world[Resource_nether].exists.not>:
                # Set up Resource_nether
                - createworld Resource_nether environment:nether
                - waituntil <world[Resource_nether].exists>
                - execute as_server "mvimport Resource_nether nether"
                - adjust <world[Resource_nether]> difficulty:HARD
                - worldborder Resource_nether size:16000
                - narrate "<&b>Resource_nether has been set up!"
            - else:
                - narrate "<&c>Resource Nether already exists!"
            - if <world[Resource_the_end].exists.not>:
                # Set up Resource_the_end
                - createworld Resource_the_end environment:the_end
                - waituntil <world[Resource_the_end].exists>
                - execute as_server "mvimport Resource_the_end end"
                - worldborder Resource_the_end size:16000
                - adjust <world[Resource_the_end]> difficulty:HARD
                - narrate "<&b>Resource_the_end has been set up!"
            - else:
                - narrate "<&c>Resource End already exists!"
            # Reload CMI
            - execute as_server "cmi reload"
            - narrate "<&a>Resource Setup Complete!"
        - case setevac:
            - flag server ResourceEvacuation:<player.location>
            - narrate "<&b>Set the Resource Evacuation Location to <&e><player.location.simple>"
        - case secretconfirmationcommandthatwontbeguessed:
            - inject ResourceDeletion
        - case secretconfirmationcommandthatwontbeguessed2:
            - run ResourceAnnounce


ResourceDeletion:
    type: task
    debug: false
    script:
    - narrate "<&b>Resource Deletion Starting..."
    # Teleport all players out of the Resource Worlds
    - narrate "<&6>Resource is Resetting. You have been teleported to Spawn." targets:<world[Resource].players>
    - narrate "<&6>Resource is Resetting. You have been teleported to Spawn." targets:<world[Resource_nether].players>
    - narrate "<&6>Resource is Resetting. You have been teleported to Spawn." targets:<world[Resource_the_end].players>
    - teleport <world[Resource].players> <server.flag[ResourceEvacuation]>
    - teleport <world[Resource_nether].players> <server.flag[ResourceEvacuation]>
    - teleport <world[Resource_the_end].players> <server.flag[ResourceEvacuation]>
    - narrate "<&a>Sent all players in Resource to spawn"
    - wait 1s
    # Delete Resource
    - execute as_server "adminwarps purge Resource"
    - wait 5t
    - execute as_server "mvdelete Resource"
    - execute as_server mvconfirm
    - waituntil <world[Resource].exists.not>
    # Delete Resource_nether
    - execute as_server "adminwarps purge Resource_nether"
    - wait 5t
    - execute as_server "mvdelete Resource_nether"
    - execute as_server mvconfirm
    - waituntil <world[Resource_nether].exists.not>
    # Delete Resource_the_end
    - execute as_server "adminwarps purge Resource_the_end"
    - wait 5t
    - execute as_server "mvdelete Resource_the_end"
    - execute as_server mvconfirm
    - waituntil <world[Resource_the_end].exists.not>
    # Reload CMI
    - execute as_server "cmi reload"
    - wait 1s
    - execute as_server "cmi resetdbfields Homes -w:Resource"
    - narrate "<&c>Resource Homes Deleted"
    - execute as_server "cmi resetdbfields Homes -w:Resource_nether"
    - narrate "<&c>Resource_nether Homes Deleted"
    - execute as_server "cmi resetdbfields Homes -w:Resource_the_end"
    - narrate "<&c>Resource_the_end Homes Deleted"
    - narrate "<&a>Resource Deletion Complete!"

ResourceAnnounce:
    type: task
    debug: false
    script:
    - ~discordmessage id:Assistant channel:995811463488884767 "<discord[Assistant].group[PoleisMC].role[World Reset].mention> The resource worlds have been reset."
    - narrate "<&b>Announcement has been sent out."