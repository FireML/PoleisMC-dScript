Vote_Command:
    type: command
    name: vote
    description: Shows the Vote Links
    usage: /vote
    script:
    - adjust <player> show_book:Vote_Book

Vote_Book:
    type: book
    debug: false
    title: Voting Links
    author: PoleisMC
    text:
    - <&color[#87CEEB]>Vote Links<&co><&r><&n><n><n><element[Link1].on_click[https://www.spigotmc.org/].type[OPEN_URL]><n><element[Link2].on_click[https://www.spigotmc.org/].type[OPEN_URL]><n><element[Link3].on_click[https://www.spigotmc.org/].type[OPEN_URL]><n><&r>etc