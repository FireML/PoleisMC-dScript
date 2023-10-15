AnnounceToggle:
    type: command
    debug: false
    name: announcement
    description: Toggles Announcements
    usage: /announcement
    aliases:
    - announcements
    permission: poleis.user.announce
    script:
    - if <player.has_flag[NoAnnounce]>:
        - flag <player> NoAnnounce:!
        - narrate "<&b>Enabled Announcements!"
    - else:
        - flag <player> NoAnnounce
        - narrate "<&b>Disabled Announcements!"

ChatAnnouncer:
    type: world
    debug: false
    events:
        on delta time minutely every:30:
        - stop if:<server.online_players.is_empty>
        - random:
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Join our Discord Server!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&e>https://discord.gg/eCTUsrgJnG" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - define PIIHover "<&color[#87CEEB]>Personally Identifiable Information<n><n>PII is any information that can be used by itself or with other similar info to identify someone."
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Revealing <&color[#87CEEB]><&l><&n>ANY<&color[#87CEEB]> unapproved <element[PII].on_hover[<[PIIHover]>]> will result in a" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&c><&l>permanent ban <&color[#87CEEB]>without the possibility of appeal." targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&a>Rule 2.11: https://www.poleismc.com/rules.php" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Remember to use the Resource Worlds" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>to gather materials!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Our jobs have quests!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&d>/jobs quests" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Remember to be kind to new players! Give them some time" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>before messaging about joining your settlement." targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Don't want to see swearing?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Toggle with <&d>/swear" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Want to learn about our job perks?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>explore with <&d>/jobs perks" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Want your question to stand out to staff?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Use <&d>/c help" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Have you found a bug and want it fixed?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Report it in our Discord as a bug!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Want to find out who's in 1st?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Leaderboards will tell you! <&d>/leaderboards" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Not sure what you can toggle?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Find out with <&d>/settings" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Our <&d>/menu <&color[#87CEEB]>is a great place" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>to see what's on Poleis!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Want to know more about a feature?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Head to our <&d>/wiki <&color[#87CEEB]>to learn more!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Not sure on a rule?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Read up on it with <&d>/rules" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
            - repeat 1:
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Want to use your Vote Points?" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate "<&6>» <&color[#87CEEB]>Head to our <&d>/vote shop" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <empty> targets:<server.online_players_flagged[!NoAnnounce]>
