FarmerJobAddon:
    type: world
    data:
      ## Config Start ##
      # Shear Config
      shear:
        #block:
          #beehive:
            #income: 1
            #experience: 1
          #bee_nest:
            #income: 1
            #experience: 1
        entity:
          #snowman:
            #income: 1
            #experience: 1
          mushroom_cow:
            income: 1
            experience: 1
      # Till Config
      till:
        grass_block:
          income: 1
          experience: 1
        dirt:
          income: 1
          experience: 1
        dirt_path:
          income: 1
          experience: 1
        ## Config End ##

    events:
        ## Block Shear
        #on player right clicks block with:shears:
        #- ratelimit <player> 5t
        #- stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the block can pay
        #- if <script.data_key[data.shear.block].contains[<context.location.material.name>]>:
            # Stop if you can't harvest the hive yet
            #- if <context.location.material.level.exists>:
                #- stop if:<context.location.material.level.is[!=].than[<context.location.material.maximum_level>]>
                # Define Income and EXP for easy reference
                #- define income <script.data_key[data.shear.block.<context.location.material.name>.income]>
                #- define exp <script.data_key[data.shear.block.<context.location.material.name>.experience]>
                # Add values
                #- adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                #- money give quantity:<[income]>
            #- else:
                # Define Income and EXP for easy reference
                #- define income <script.data_key[data.shear.block.<context.location.material.name>.income]>
                #- define exp <script.data_key[data.shear.block.<context.location.material.name>.experience]>
                # Add values
                #- adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                #- money give quantity:<[income]>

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
        on player right clicks block with:*_hoe:
        - stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.till].contains[<context.location.material.name>]>:
            # Define Income and EXP for easy reference
            - define income <proc[FarmerAddonIncome].context[<script.data_key[data.till.<context.location.material.name>.income]>|<player>]>
            - define exp <proc[FarmerAddonExperience].context[<script.data_key[data.till.<context.location.material.name>.experience]>|<player>]>
            # Add values
            - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
            - money give quantity:<[income]>

FarmerAddonIncome:
  type: procedure
  definitions: income|player
  script:
  - define afterformula <[income].add[<[income].mul[<player.job[Farmer].level.sub[1]>].mul[0.007]>]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Farmer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<player.flag[IncomeBoost].if_null[1]>]>
  - determine <[afterjobboost]>

FarmerAddonExperience:
  type: procedure
  definitions: experience|player
  script:
  - define afterformula <[experience]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Farmer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>