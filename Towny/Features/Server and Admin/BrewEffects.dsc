denizenbreweryeffects:
    type: command
    name: dbrewery
    debug: false
    description: Runs custom Brewery potion effects
    usage: /dbrewery
    permission: poleis.admin.dbrewery
    permission message: You do not have access to this command.
    tab completions:
        1: give
        2: <server.online_players.parse[name]>
        3: chorusgin|birchwoodfinbrew|oakwoodfinbrew|junglewoodfinbrew|sprucewoodfinbrew|acaciawoodfinbrew|darkoakwoodfinbrew|scorchingchocolate|deepseablessing|cryogeniccoffee|potionofenhancement|reallysadbrew|accomplishmentbrew|specterpotion|endrodrum|assassinbrew|rallypotion|4shotespresso|potionofcleansing|anglerpotion|aethericspirits|deathomen
    script:
    - choose <context.args.get[3]>:
      - case chorusgin:
        - define player <server.match_player[<context.args.get[2]>]>
        - playeffect effect:PORTAL at:<[player].location> visibility:500 quantity:200
      - case birchwoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> birchwoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == birch_forest || <[player].location.biome.name> == birch_forest_hills || <[player].location.biome.name> == forest || <[player].location.biome.name> == flower_forest || <[player].location.biome.name> == old_growth_birch_forest:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[birchwoodfinbreweffect].from_now>
      - case oakwoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> oakwoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == flower_forest || <[player].location.biome.name> == forest || <[player].location.biome.name> == plains || <[player].location.biome.name> == windswept_hills || <[player].location.biome.name> == windswept_gravelly_hills || <[player].location.biome.name> == windswept_forest || <[player].location.biome.name> == sunflower_plains || <[player].location.biome.name> == swamp || <[player].location.biome.name> == meadow || <[player].location.biome.name> == windswept_savanna || <[player].location.biome.name> == wooded_badlands:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[oakwoodfinbreweffect].from_now>
      - case junglewoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> junglewoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == jungle || <[player].location.biome.name> == sparse_jungle || <[player].location.biome.name> == bamboo_jungle:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[junglewoodfinbreweffect].from_now>
      - case sprucewoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> sprucewoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == snowy_plains || <[player].location.biome.name> == snowy_taiga || <[player].location.biome.name> == grove || <[player].location.biome.name> == windswept_hills || <[player].location.biome.name> == windswept_gravelly_hills || <[player].location.biome.name> == windswept_forest || <[player].location.biome.name> == taiga || <[player].location.biome.name> == old_growth_pine_taiga || <[player].location.biome.name> == old_growth_spruce_taiga:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[sprucewoodfinbreweffect].from_now>
      - case acaciawoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> acaciawoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == savanna || <[player].location.biome.name> == savanna_plateau || <[player].location.biome.name> == windswept_savanna:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[acaciawoodfinbreweffect].from_now>
      - case darkoakwoodfinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> darkoakwoodfinbreweffect expire:20m
        - if <[player].location.biome.name> == dark_forest:
          - cast REGENERATION <[player]> amplifier:0 duration:<[player].flag_expiration[darkoakwoodfinbreweffect].from_now>
      - case scorchingchocolate:
        - define player <server.match_player[<context.args.get[2]>]>
        - if <[player].has_flag[cryogeniccoffeeeffect]>:
          - narrate "Your body temperature has returned to normal." targets:<[player]>
          - flag <[player]> cryogeniccoffeeeffect:!
          - if <[player].has_effect[speed]>:
            - cast speed remove <[player]>
          - stop
        - flag <[player]> scorchingchocolateeffect expire:30m
        - narrate "You feel your body getting warmer..." targets:<[player]>
        - if <[player].location.biome.temperature> <= 0.4:
          - cast SPEED <[player]> amplifier:1 duration:<[player].flag_expiration[scorchingchocolateeffect].from_now>
      - case deepseablessing:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> deepseablessingeffect expire:20m
        - if <[player].location.biome.name> == warm_ocean || <[player].location.biome.name> == lukewarm_ocean || <[player].location.biome.name> == deep_lukewarm_ocean || <[player].location.biome.name> == ocean || <[player].location.biome.name> == deep_ocean || <[player].location.biome.name> == cold_ocean || <[player].location.biome.name> == deep_cold_ocean || <[player].location.biome.name> == frozen_ocean || <[player].location.biome.name> == deep_frozen_ocean:
          - cast INCREASE_DAMAGE <[player]> amplifier:1 duration:<[player].flag_expiration[deepseablessingeffect].from_now>
      - case cryogeniccoffee:
        - define player <server.match_player[<context.args.get[2]>]>
        - if <[player].has_flag[scorchingchocolateeffect]>:
          - narrate "Your body temperature has returned to normal." targets:<[player]>
          - flag <[player]> scorchingchocolateeffect:!
          - if <[player].has_effect[speed]>:
            - cast speed remove <[player]>
          - stop
        - flag <[player]> cryogeniccoffeeeffect expire:30m
        - narrate "Your body begins to feel cold..." targets:<[player]>
        - if <[player].location.biome.temperature> <= 0.75:
          - cast SPEED <[player]> amplifier:1 duration:<[player].flag_expiration[cryogeniccoffeeeffect].from_now>
      - case potionofenhancement:
        - define player <server.match_player[<context.args.get[2]>]>
        - if <[player].has_flag[potionofenhancementeffect]>:
          - narrate "This effect doesn't stack. You just wasted the potion. Why would you do that?" targets:<[player]>
          - stop
        - flag <[player]> potionofenhancementeffect
        - narrate "You feel blessed!" targets:<[player]>
      - case reallysadbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - repeat 200:
          - playeffect effect:water_splash at:<[player].location.add[0,5,0]> quantity:3 offset:0.2
        - wait 1s
        - playsound sound:ENTITY_GENERIC_SPLASH <[player].location>
        - take xp quantity:10 from:<[player].inventory>
        - narrate "You lost 10 exp!" targets:<[player]>
      - case accomplishmentbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - toast "You completed the thing!!!1! CONGRATULATIONS!2!!" targets:<[player]> frame:challenge icon:diamond
        - if <[player].has_flag[accomplishmentbrewfirsttime]>:
          - stop
        - narrate "<[player].name> has completed the challenge <&5>[A Totally Legit Achievement]"
        - flag <[player]> accomplishmentbrewfirsttime
      - case specterpotion:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> specterpotioneffect
      - case endrodrum:
        - define player <server.match_player[<context.args.get[2]>]>
        - playeffect effect:END_ROD at:<[player].location> quantity:200 visibility:500 offset:1.0
      - case assassinbrew:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> assassinbreweffect expire:8s
        - cast invisibility <[player]> amplifier:0 duration:8s
        - cast night_vision <[player]> amplifier:0 duration:8s
        - cast increase_damage <[player]> amplifier:1 duration:2s
        - wait 2s
        - stop if:<[player].has_flag[assassinbreweffect].not>
        - cast increase_damage <[player]> amplifier:2 duration:2s
        - wait 2s
        - stop if:<[player].has_flag[assassinbreweffect].not>
        - cast increase_damage <[player]> amplifier:3 duration:2s
        - wait 2s
        - stop if:<[player].has_flag[assassinbreweffect].not>
        - cast increase_damage <[player]> amplifier:4 duration:2s
      - case rallypotion:
        - define player <server.match_player[<context.args.get[2]>]>
        - cast speed <[player].location.find_players_within[10]> amplifier:2 duration:90s
        - heal 12 <[player].location.find_players_within[10]>
      - case 4shotespresso:
        - define player <server.match_player[<context.args.get[2]>]>
        - cast speed <[player]> amplifier:4 duration:4m
        - wait 4m
        - define crashchance <util.random.int[1].to[3]>
        - if <[crashchance]> == 3:
          - cast slow <[player]> amplifier:3 duration:55s
      - case potionofcleansing:
        - define player <server.match_player[<context.args.get[2]>]>
        - if <player.has_effect[bad_omen]>:
          - cast bad_omen remove <[player]>
        - if <player.has_effect[blindness]>:
          - cast blindness remove <[player]>
        - if <player.has_effect[confusion]>:
          - cast confusion remove <[player]>
        - if <player.has_effect[hunger]>:
          - cast hunger remove <[player]>
        - if <player.has_effect[levitation]>:
          - cast levitation remove <[player]>
        - if <player.has_effect[poison]>:
          - cast poison remove <[player]>
        - if <player.has_effect[slow]>:
          - cast slow remove <[player]>
        - if <player.has_effect[slow_digging]>:
          - cast slow_digging remove <[player]>
        - if <player.has_effect[unluck]>:
          - cast unluck remove <[player]>
        - if <player.has_effect[weakness]>:
          - cast weakness remove <[player]>
        - if <player.has_effect[wither]>:
          - cast wither remove <[player]>
      - case anglerpotion:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> anglerpotioneffect expire:15m
      - case aethericspirits:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> aethericspiritseffect
      - case deathomen:
        - define player <server.match_player[<context.args.get[2]>]>
        - flag <[player]> deathomeneffect

woodfinbrewcooldown:
    type: world
    debug: false
    events:
      on player consumes potion:
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[birchwoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[birchwoodfinbreweffect].from_now.formatted>' targets:<player>
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[oakwoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[oakwoodfinbreweffect].from_now.formatted>' targets:<player>
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[junglewoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[junglewoodfinbreweffect].from_now.formatted>' targets:<player>
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[sprucewoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[sprucewoodfinbreweffect].from_now.formatted>' targets:<player>
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[acaciawoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[acaciawoodfinbreweffect].from_now.formatted>' targets:<player>
      - if <context.item.color.name> == 140,116,84 && <player.has_flag[darkoakwoodfinbreweffect]>:
        - determine passively cancelled
        - narrate 'You can drink another woodfin brew in <player.flag_expiration[darkoakwoodfinbreweffect].from_now.formatted>' targets:<player>


biomebrewevents:
    type: world
    debug: false
    events:
      on player enters biome:
      - if ( <context.new_biome.name> == birch_forest && <player.has_flag[birchwoodfinbreweffect]> ) || ( <context.new_biome.name> == birch_forest_hills && <player.has_flag[birchwoodfinbreweffect]> ) || ( <context.new_biome.name> == forest && <player.has_flag[birchwoodfinbreweffect]> ) || ( <context.new_biome.name> == flower_forest && <player.has_flag[birchwoodfinbreweffect]> ) || ( <context.new_biome.name> == old_growth_birch_forest && <player.has_flag[birchwoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[birchwoodfinbreweffect].from_now>
      - if <player.has_flag[birchwoodfinbreweffect]> && <context.new_biome.name> != birch_forest && <context.new_biome.name> != birch_forest_hills && <context.new_biome.name> != forest && <context.new_biome.name> != flower_forest && <context.new_biome.name> != old_growth_birch_forest:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.name> == flower_forest && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == forest && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == plains && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_hills && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_gravelly_hills && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_forest && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == sunflower_plains && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == swamp && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == meadow && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_savanna && <player.has_flag[oakwoodfinbreweffect]> ) || ( <context.new_biome.name> == wooded_badlands && <player.has_flag[oakwoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[oakwoodfinbreweffect].from_now>
      - if <player.has_flag[oakwoodfinbreweffect]> && <context.new_biome.name> != flower_forest && <context.new_biome.name> != forest && <context.new_biome.name> != plains && <context.new_biome.name> != windswept_hills && <context.new_biome.name> != windswept_gravelly_hills && <context.new_biome.name> != windswept_forest && <context.new_biome.name> != sunflower_plains && <context.new_biome.name> != swamp && <context.new_biome.name> != meadow && <context.new_biome.name> != windswept_savanna && <context.new_biome.name> != wooded_badlands:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.name> == jungle && <player.has_flag[junglewoodfinbreweffect]> ) || ( <context.new_biome.name> == sparse_jungle && <player.has_flag[junglewoodfinbreweffect]> ) || ( <context.new_biome.name> == bamboo_jungle && <player.has_flag[junglewoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[junglewoodfinbreweffect].from_now>
      - if <player.has_flag[junglewoodfinbreweffect]> && <context.new_biome.name> != jungle && <context.new_biome.name> != sparse_jungle && <context.new_biome.name> != bamboo_jungle:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.name> == snowy_plains && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == snowy_taiga && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == grove && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_hills && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_gravelly_hills && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_forest && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == taiga && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == old_growth_pine_taiga && <player.has_flag[sprucewoodfinbreweffect]> ) || ( <context.new_biome.name> == old_growth_spruce_taiga && <player.has_flag[sprucewoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[sprucewoodfinbreweffect].from_now>
      - if <player.has_flag[sprucewoodfinbreweffect]> && <context.new_biome.name> != snowy_plains && <context.new_biome.name> != snowy_taiga && <context.new_biome.name> != grove && <context.new_biome.name> != windswept_hills && <context.new_biome.name> != windswept_gravelly_hills && <context.new_biome.name> != windswept_forest && <context.new_biome.name> != taiga && <context.new_biome.name> != old_growth_pine_taiga && <context.new_biome.name> != old_growth_spruce_taiga:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.name> == savanna && <player.has_flag[acaciawoodfinbreweffect]> ) || ( <context.new_biome.name> == savanna_plateau && <player.has_flag[acaciawoodfinbreweffect]> ) || ( <context.new_biome.name> == windswept_savanna && <player.has_flag[acaciawoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[acaciawoodfinbreweffect].from_now>
      - if <player.has_flag[acaciawoodfinbreweffect]> && <context.new_biome.name> != savanna && <context.new_biome.name> != savanna_plateau && <context.new_biome.name> != windswept_savanna:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.name> == dark_forest && <player.has_flag[darkoakwoodfinbreweffect]> ):
        - cast regeneration <player> amplifier:0 duration:<player.flag_expiration[darkoakwoodfinbreweffect].from_now>
      - if <player.has_flag[darkoakwoodfinbreweffect]> && <context.new_biome.name> != dark_forest:
        - if <player.has_effect[regeneration]>:
          - cast regeneration remove <player>
      - if ( <context.new_biome.temperature> <= 0.4 && <player.has_flag[scorchingchocolateffect]> ):
        - cast speed <player> amplifier:1 duration:<player.flag_expiration[scorchingchocolateeffect].from_now>
      - if ( <context.new_biome.temperature> > 0.4 && <player.has_flag[scorchingchocolateeffect]> ):
        - if <player.has_effect[speed]>:
          - cast speed remove <player>
      - if ( <context.new_biome.name> == warm_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == lukewarm_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == deep_lukewarm_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == deep_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == cold_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == deep_cold_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == frozen_ocean && <player.has_flag[deepseablessingeffect]> ) || ( <context.new_biome.name> == deep_frozen_ocean && <player.has_flag[deepseablessingeffect]> ):
        - cast increase_damage <player> amplifier:1 duration:<player.flag_expiration[deepseablessingeffect].from_now>
      - if ( <context.new_biome.name> != warm_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != lukewarm_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != deep_lukewarm_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != deep_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != cold_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != deep_cold_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != frozen_ocean && <player.has_flag[deepseablessingeffect]> ) && ( <context.new_biome.name> != deep_frozen_ocean && <player.has_flag[deepseablessingeffect]> ):
        - if <player.has_effect[increase_damage]>:
          - cast increase_damage remove <player>
      - if ( <context.new_biome.temperature> >= 0.75 && <player.has_flag[cryogeniccoffeeeffect]> ):
        - cast speed <player> amplifier:1 duration:<player.flag_expiration[cryogeniccoffeeeffect].from_now>
      - if ( <context.new_biome.temperature> < 0.75 && <player.has_flag[cryogeniccoffeeeffect]> ):
        - if <player.has_effect[speed]>:
          - cast speed remove <player>

potionofenhancementeffect:
  type: world
  debug: false
  events:
    on player consumes potion:
      - if <player.has_flag[potionofenhancementeffect]>:
        - define potioneffect <context.item.potion_base_type>
        - choose <[potioneffect]>:
          - case NIGHT_VISION:
            - cast night_vision <player> amplifier:0 duration:12m
            - flag <player> potionofenhancementeffect:!
          - case INVISIBILITY:
            - cast invisibility <player> amplifier:0 duration:12m
            - flag <player> potionofenhancementeffect:!
          - case JUMP:
            - cast jump <player> amplifier:2 duration:2m
            - flag <player> potionofenhancementeffect:!
          - case FIRE_RESISTANCE:
            - cast fire_resistance <player> amplifier:0 duration:12m
            - flag <player> potionofenhancementeffect:!
          - case SPEED:
            - cast speed <player> amplifier:2 duration:2m
            - flag <player> potionofenhancementeffect:!
          - case TURTLE_MASTER:
            - cast damage_resistance <player> amplifier:2 duration:40s
            - cast slow <player> amplifier:3 duration:40s
            - flag <player> potionofenhancementeffect:!
          - case WATER_BREATHING:
            - cast water_breathing <player> amplifier:0 duration:12m
            - flag <player> potionofenhancementeffect:!
          - case INSTANT_HEAL:
            - heal <player> 4
            - flag <player> potionofenhancementeffect:!
          - case REGEN:
            - cast regeneration <player> amplifier:2 duration:30s
            - flag <player> potionofenhancementeffect:!
          - case STRENGTH:
            - cast increase_damage <player> amplifier:2 duration:2m
            - flag <player> potionofenhancementeffect:!
          - case SLOW_FALLING:
            - cast slow_falling <player> amplifier:0 duration:8m
            - flag <player> potionofenhancementeffect:!

playerdamagebreweryevents:
  type: world
  debug: false
  events:
    after player damaged:
      - if <context.entity.has_flag[specterpotioneffect]> && <context.entity.health> <= 6:
        - cast speed <context.entity> amplifier:0 duration:3m
        - cast increase_damage <context.entity> amplifier:0 duration:3m
        - heal <context.entity> 8
        - flag <context.entity> specterpotioneffect:!
    on player damaged:
      - if <context.entity.has_flag[assassinbreweffect]> && <context.cause> != FALL:
        - cast night_vision remove <context.entity>
        - cast invisibility remove <context.entity>
        - cast increase_damage remove <context.entity>
        - flag <context.entity> assassinbreweffect:!
      - if <context.damage> >= <context.entity.health> && <context.entity.has_flag[aethericspiritseffect]>:
        - determine passively cancelled
        - flag <context.entity> aethericspiritseffect:!
        - flag <context.entity> aethericspiritseffectcooldown expire:2h
        - playeffect effect:CLOUD at:<context.entity.location.add[0,2,0]> quantity:30 data:1 offset:0.0 targets:<server.online_players>
        - playsound sound:item_totem_use <context.entity.location>
        - cast damage_resistance <context.entity> amplifier:4 duration:5s
        - heal <context.entity> 12
    on player damages entity:
      - if <context.damager.has_flag[assassinbreweffect]>:
        - cast night_vision remove <context.damager>
        - cast invisibility remove <context.damager>
        - cast increase_damage remove <context.damager>
        - flag <context.damager> assassinbreweffect:!

anglerpotionevent:
  type: world
  debug: false
  events:
    on player fishes while CAUGHT_FISH:
      - if <player.has_flag[anglerpotioneffect]>:
        - define doublecatchchance <util.random.int[1].to[12]>
        - if <[doublecatchchance]> == 12:
          - give <context.item> quantity:1 to:<player.inventory>

aethericspiritscooldown:
  type: world
  debug: false
  events:
    on player consumes potion:
      - if <context.item.color.name> == 175,196,195 && <player.has_flag[aethericspiritseffectcooldown]>:
        - determine passively cancelled
        - narrate "You can drink another Aetheric Spirits in <player.flag_expiration[aethericspiritseffectcooldown].from_now.formatted>" targets:<player>
        - stop
      - if <context.item.color.name> == 175,196,195 && <player.has_flag[aethericspiritseffect]>:
        - determine passively cancelled
        - narrate "You already have an Aetheric Spirits in effect!" targets:<player>
        - stop

deathomeneffects:
  type: world
  debug: false
  events:
    on player damaged:
      - if <context.entity.has_flag[deathomeneffect]> && <context.cause> != FALL:
        - determine <context.final_damage.add_int[999]>
    on player dies:
      - if <player.has_flag[deathomeneffect]>:
        - determine passively NO_MESSAGE
        - narrate "<player.name> succumbed to the Omen" targets:<server.online_players>
        - flag <player> deathomeneffect:!
    on entity damaged by player:
      - if <context.damager.has_flag[deathomeneffect]>:
        - determine <context.final_damage.mul[4.0]>
