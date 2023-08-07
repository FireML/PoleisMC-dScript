Explorer100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer 100" "description:Reached Explorer Level 100" frame:challenge parent:Jobs x:5 y:1
        on reload scripts:
        - advancement create id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer 100" "description:Reached Explorer Level 100" frame:challenge parent:Jobs x:5 y:1
        on server resources reloaded:
        - advancement create id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer 100" "description:Reached Explorer Level 100" frame:challenge parent:Jobs x:5 y:1