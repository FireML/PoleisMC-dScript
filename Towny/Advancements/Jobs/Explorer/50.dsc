Explorer50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Explorer50 icon:IRON_BLOCK "title:Explorer 50" "description:Reached Explorer Level 50" frame:challenge parent:Jobs x:3 y:1
        on reload scripts:
        - advancement create id:Explorer50 icon:IRON_BLOCK "title:Explorer 50" "description:Reached Explorer Level 50" frame:challenge parent:Jobs x:3 y:1
        on server resources reloaded:
        - advancement create id:Explorer50 icon:IRON_BLOCK "title:Explorer 50" "description:Reached Explorer Level 50" frame:challenge parent:Jobs x:3 y:1