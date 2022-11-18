Pointy_Advancement:
    type: world
    events:
        on server prestart:
        - advancement create id:Pointy icon:CACTUS title:Pointy! "description:<&b>Be pricked by a Cactus" parent:PoleisMC x:1 y:1
        on reload scripts:
        - advancement create id:Pointy icon:CACTUS title:Pointy! "description:<&b>Be pricked by a Cactus" parent:PoleisMC x:1 y:1
        on server resources reloaded:
        - advancement create id:Pointy icon:CACTUS title:Pointy! "description:<&b>Be pricked by a Cactus" parent:PoleisMC x:1 y:1
        on player damaged:
        - stop if:<context.cause.equals[contact].not>
        - if <context.damager_block.material> matches cactus && <player.has_advancement[denizen:pointy].not>:
            - advancement grant:<player> id:Pointy