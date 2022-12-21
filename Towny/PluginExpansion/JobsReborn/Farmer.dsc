FarmerJobAddon:
    type: world
    debug: false
    data:
      ## Config Start ##
      # Shear Config
      shear:
        entity:
          mushroom_cow:
            income: 1
            experience: 0.4
      # Place Config
      place:
        farmland:
          income: 0.25
          experience: 0.15
        ## Config End ##C

    events:
        ## Entity Shear
        on player shears entity:
        - stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the entity can pay
        - if <script.data_key[data.shear.entity].contains[<context.entity.name>]>:
            # Define Income and EXP for easy reference
            - define income <proc[FarmerAddonIncome].context[<script.data_key[data.shear.entity.<context.entity.name.to_lowercase>.income]>|<player>]>
            - define exp <proc[FarmerAddonExperience].context[<script.data_key[data.shear.entity.<context.entity.name.to_lowercase>.experience]>|<player>]>
            # Add values
            - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
            - money give quantity:<[income]>

        ## Till Land
        on player places farmland:
        - stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.place].contains[farmland]>:
            # Define Income and EXP for easy reference
            - define income <proc[FarmerAddonIncome].context[<script.data_key[data.place.farmland.income]>|<player>]>
            - define exp <proc[FarmerAddonExperience].context[<script.data_key[data.place.farmland.experience]>|<player>]>
            # Add values
            - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
            - money give quantity:<[income]>

FarmerAddonIncome:
  type: procedure
  debug: false
  definitions: income|player
  script:
  - define afterformula <[player].job[Farmer].level.mul[<element[0.5].mul[<[income]>]>].add[0.5]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Farmer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>

FarmerAddonExperience:
  type: procedure
  debug: false
  definitions: experience|player
  script:
  - define afterformula <[experience]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Farmer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>