Explorer75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Explorer75 icon:GOLD_BLOCK "title:Explorer 75" "description:Reached Explorer Level 75" frame:challenge parent:Jobs x:4 y:1
        on reload scripts:
        - advancement create id:Explorer75 icon:GOLD_BLOCK "title:Explorer 75" "description:Reached Explorer Level 75" frame:challenge parent:Jobs x:4 y:1
        on server resources reloaded:
        - advancement create id:Explorer75 icon:GOLD_BLOCK "title:Explorer 75" "description:Reached Explorer Level 75" frame:challenge parent:Jobs x:4 y:1