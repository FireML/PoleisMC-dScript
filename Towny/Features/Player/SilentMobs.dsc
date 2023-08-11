Silent_Command:
    type: command
    debug: false
    name: silent
    description: Makes the mob you are looking at silent
    usage: /silent
    permission: poleis.user.silent
    script:
    - define target <player.target.within[5].if_null[null]>
    - if <[target]> == null:
        - narrate "<proc[ServerName]> <&c>You must be looking at an entity"
        - stop
    - if <[target].silent>:
        - adjust <[target]> silent:false
        - narrate "<proc[ServerName]> <&a>Unsilenced this Entity"
    - else:
        - adjust <[target]> silent:true
        - narrate "<proc[ServerName]> <&a>Silenced this Entity"