(define (problem roverprob-parte-2-2)
  (:domain Rover-battery)
  (:objects
    general - Lander
    colour high_res low_res - Mode
    rover0 rover1 - Rover ; incluimos un nuevo rover
    rover0store - Store
    waypoint0 waypoint1 waypoint2 waypoint3 - Waypoint
    camera0 camera1 - Camera ; incluimos una nueva camara para el nuevo rover
    objective0 objective1 - Objective
    b0 b1 b2 b3 b4 b5 - Blevel
    bat0 bat1 - Battery ; incluimos una nueva bateria para el nuevo rover
    )
  (:init
    (visible waypoint1 waypoint0)
    (visible waypoint0 waypoint1)
    (visible waypoint2 waypoint0)
    (visible waypoint0 waypoint2)
    (visible waypoint2 waypoint1)
    (visible waypoint1 waypoint2)
    (visible waypoint3 waypoint0)
    (visible waypoint0 waypoint3)
    (visible waypoint3 waypoint1)
    (visible waypoint1 waypoint3)
    (visible waypoint3 waypoint2)
    (visible waypoint2 waypoint3)
    (at_soil_sample waypoint0)
    (at_rock_sample waypoint1)
    (at_soil_sample waypoint2)
    (at_rock_sample waypoint2)
    (at_soil_sample waypoint3)
    (at_rock_sample waypoint3)
    (at_lander general waypoint2)
    (channel_free general)
    (at rover0 waypoint1)
    (at rover1 waypoint1) ; posicionamos el nuevo rover en el mismo waypoint que el rover0
    (available rover0)
    (available rover1) ; hacemos que el nuevo rover este disponible
    (store_of rover0store rover0)
    (empty rover0store)
    (equipped_for_soil_analysis rover0)
    (equipped_for_rock_analysis rover0)
    (equipped_for_imaging rover0)
    (equipped_for_imaging rover1) ; hacemos que el nuevo rover este equipado para imaging
    (can_traverse rover0 waypoint3 waypoint0)
    (can_traverse rover0 waypoint0 waypoint3)
    (can_traverse rover0 waypoint3 waypoint1)
    (can_traverse rover0 waypoint1 waypoint3)
    (can_traverse rover0 waypoint1 waypoint2)
    (can_traverse rover0 waypoint2 waypoint1)
    (can_traverse rover1 waypoint3 waypoint0) ; hacemos que el nuevo rover pueda atravesar los mismos waypoints que el rover0
    (can_traverse rover1 waypoint0 waypoint3)
    (can_traverse rover1 waypoint3 waypoint1)
    (can_traverse rover1 waypoint1 waypoint3)
    (can_traverse rover1 waypoint1 waypoint2)
    (can_traverse rover1 waypoint2 waypoint1)
    (on_board camera0 rover0)
    (on_board camera1 rover1) ; hacemos que el nuevo rover tenga una camara a bordo
    (calibration_target camera0 objective1)
    (calibration_target camera1 objective1) ; permitimos que la nueva camara tenga un objetivo de calibracion
    (supports camera0 colour)
    (supports camera0 high_res)
    (supports camera1 colour) ; hacemos que la nueva camara soporte el mismo modo que la camara del rover0
    (supports camera1 high_res) ; hacemos que la nueva camara soporte el mismo modo que la camara del rover0
    (supports camera1 low_res) ; hacemos que la nueva camara soporte un modo adicional de baja resolucion
    ; Bateria cargada en rover 0
    (battery_installed rover0 bat0 b4 b2)
    ; Bateria cargada en rover 1
    (battery_installed rover1 bat1 b4 b2) ; hacemos que el nuevo rover tenga una bateria cargada
    ; Niveles de bateria
    (lower b0 b1)
    (lower b1 b2)
    (lower b2 b3)
    (lower b3 b4)
    (lower b4 b5)
    ; Visibilidad de objetivos
    (visible_from objective0 waypoint0)
    (visible_from objective0 waypoint1)
    (visible_from objective0 waypoint2)
    (visible_from objective0 waypoint3)
    (visible_from objective1 waypoint0)
    (visible_from objective1 waypoint1)
    (visible_from objective1 waypoint2)
  )

  (:goal
    (and
      (communicated_soil_data waypoint0) ; hacemos que el objetivo de comunicacion de datos de suelo incluya el waypoint0
      (communicated_soil_data waypoint2)
      (communicated_soil_data waypoint3) ; hacemos que el objetivo de comunicacion de datos de suelo incluya el waypoint3
      (communicated_rock_data waypoint1) ; hacemos que el objetivo de comunicacion de datos de roca incluya el waypoint1
      (communicated_rock_data waypoint2) ; hacemos que el objetivo de comunicacion de datos de roca incluya el waypoint2
      (communicated_rock_data waypoint3)

      (communicated_image_data objective0 colour) ; hacemos que el objetivo de comunicacion de imagen incluya el objective0 con modo colour
      (communicated_image_data objective0 high_res) ; hacemos que el objetivo de comunicacion de imagen incluya el objective0 con modo high_res
      (communicated_image_data objective0 low_res) ; hacemos que el objetivo de comunicacion de imagen incluya el objective0 con modo low_res
      (communicated_image_data objective1 colour) ; hacemos que el objetivo de comunicacion de imagen incluya el objective1 con modo colour
      (communicated_image_data objective1 high_res)
      (communicated_image_data objective1 low_res) ; hacemos que el objetivo de comunicacion de imagen incluya el objective1 con modo low_res
    )
  )
)