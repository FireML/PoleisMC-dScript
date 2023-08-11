InsideWorldBorder:
    type: procedure
    debug: false
    definitions: world|location
    script:
    - if <[world].exists.not> || <[location].exists.not>:
        - determine false
    - define half <[world].border_size.div[2]>
    - define center <[world].border_center>
    - define PX <[center].x.add[<[half]>]>
    - define PZ <[center].z.add[<[half]>]>
    - define NX <[center].x.sub[<[half]>]>
    - define NZ <[center].z.sub[<[half]>]>
    - define PY 5000
    - define NY -5000
    - define cuboid <cuboid[<[world].name>,<[PX]>,<[PY]>,<[PZ]>,<[NX]>,<[NY]>,<[NZ]>]>
    - determine <[location].is_within[<[cuboid]>]>