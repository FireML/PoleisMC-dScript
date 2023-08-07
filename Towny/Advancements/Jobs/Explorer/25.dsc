Explorer25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Explorer25 icon:COPPER_BLOCK "title:Explorer 25" "description:Reached Explorer Level 25" frame:challenge parent:Jobs x:2 y:1
        on reload scripts:
        - advancement create id:Explorer25 icon:COPPER_BLOCK "title:Explorer 25" "description:Reached Explorer Level 25" frame:challenge parent:Jobs x:2 y:1
        on server resources reloaded:
        - advancement create id:Explorer25 icon:COPPER_BLOCK "title:Explorer 25" "description:Reached Explorer Level 25" frame:challenge parent:Jobs x:2 y:1