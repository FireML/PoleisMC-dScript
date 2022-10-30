CrossChat:
    type: world
    events:
        on player chats:
        - determine passively cancelled
        - choose <bungee.server>:
            - case Hub:
                - define server <&7><&lb><&b>H<&7><&rb>
            - case Towny:
                - define server <&7><&lb><&b>T<&7><&rb>
            - case Creative:
                - define server <&7><&lb><&b>C<&7><&rb>
        - bungee <bungee.list_servers>:
            - announce "<[server]> <player.chat_prefix.parse_color> <placeholder[cmi_user_nickname]> <&b>➦ <&f><proc[TranslateCMIHex].context[<context.message>].parse_color>"