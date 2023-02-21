HappyAccident_Item:
    type: item
    debug: false
    material: filled_map
    display name: <&a>Happy Accident
    mechanisms:
      custom_model_data: 1
      map: <server.flag[HappyAccident_Map]>
    flags:
      PreventClone: true

HappyAccident_Handler:
  type: world
  events:
    on server start server_flagged:!HappyAccident_Map:
    - map new:Kingdoms image:HappyAccident.png save:map
    - flag server HappyAccident_Map:<entry[map].created_map>
    on reload scripts server_flagged:!HappyAccident_Map:
    - map new:Kingdoms image:HappyAccident.png save:map
    - flag server HappyAccident_Map:<entry[map].created_map>