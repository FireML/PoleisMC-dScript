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
            # Get the material name
            #- choose <context.location.material.name>:
                # If Beehive
                #- case beehive:
                    # Stop if you can't harvest the hive yet
                    #- stop if:<context.location.material.level.is[!=].than[<context.location.material.maximum_level>]>
                    # Define Income and EXP for easy reference
                    #- define income <script.data_key[data.shear.block.beehive.income]>
                    #- define exp <script.data_key[data.shear.block.beehive.experience]>
                    # Add values
                    #- adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    #- money give quantity:<[income]>
                # If Bee Nest
                #- case bee_nest:
                    # Stop if you can't harvest the nest yet
                    #- stop if:<context.location.material.level.is[!=].than[<context.location.material.maximum_level>]>
                    # Define Income and EXP for easy reference
                    #- define income <script.data_key[data.shear.block.bee_nest.income]>
                    #- define exp <script.data_key[data.shear.block.bee_nest.experience]>
                    # Add values
                    #- adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    #- money give quantity:<[income]>

        ## Entity Shear
        on player shears entity:
        - stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the entity can pay
        - if <script.data_key[data.shear.entity].contains[<context.entity.name>]>:
            # Get the material name
            - choose <context.entity.name>:
                # If Snowman
                - case snowman:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.shear.entity.snowman.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.shear.entity.snowman.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Mushroom Cow (Mooshroom)
                - case mushroom_cow:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.shear.entity.mushroom_cow.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.shear.entity.mushroom_cow.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>

        ## Till Land
        on player right clicks block with:*_hoe:
        - stop if:<player.current_jobs.parse[name].contains[Farmer].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.till].contains[<context.location.material.name>]>:
            # Get the material name
            - choose <context.location.material.name>:
                # If Grass Block
                - case grass_block:
                    # Define Income and EXP for easy reference
                    - define income <proc[FarmerAddonIncome].context[<script.data_key[data.till.grass_block.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.till.grass_block.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Dirt
                - case dirt:
                    # Define Income and EXP for easy reference
                    - define income <proc[FarmerAddonIncome].context[<script.data_key[data.till.dirt.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.till.dirt.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Farmer]> xp:<player.job[Farmer].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Dirt Path
                - case dirt_path:
                    # Define Income and EXP for easy reference
                    - define income <proc[FarmerAddonIncome].context[<script.data_key[data.till.dirt_path.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.till.dirt_path.experience]>|<player>]>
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