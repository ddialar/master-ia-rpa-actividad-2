(define (problem roverpro-part-4) ; definimos el problema para la parte 4
  (:domain Rover-battery-part-4) ; asignamos el dominio actualizado para la parte 4
  (:objects
    general - Lander
    colour high_res low_res - Mode
    rover0 rover1 - Rover ; incluimos un nuevo rover
    rover0store - Store
    waypoint0 waypoint1 waypoint2 waypoint3 - Waypoint
    camera0 - Camera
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
    (channel_free general)
    (at rover0 waypoint1)
    (available rover0)
    (at rover1 waypoint1) ; ubicamos el nuevo rover en el mismo waypoint que el rover0
    (available rover1) ; hacemos que el nuevo rover este disponible
    (store_of rover0store rover0)
    (empty rover0store)
    (equipped_for_soil_analysis rover0)
    (equipped_for_rock_analysis rover0)
    (equipped_for_imaging rover0)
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
    (calibration_target camera0 objective1)
    (supports camera0 colour)
    (supports camera0 high_res)
    ; Bateria cargada en rover 0
    (battery_installed rover0 bat0 b4 b2)
    ; Bateria cargada en rover 1
    (battery_installed rover1 bat1 b4 b2)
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
    ;; ---------------------------------------------------
    ;; Configuracion especifica para validacion de Parte 4
    ;; ---------------------------------------------------
    ; hacemos que los dos rovers sean diferentes
    (different_rovers rover0 rover1) ; comentar esta linea para validacion 1 del anexo X
    (different_rovers rover1 rover0) ; comentar esta linea para validacion 1 del anexo X
    (location_suitable_for_lander waypoint0) ; configuramos los waypoints adecuados para el lander
    (location_suitable_for_lander waypoint1)
    ; (location_suitable_for_lander waypoint2) ; descomentar esta linea para validacion 2 del anexo X
    (location_suitable_for_lander waypoint3)
    (at_lander general waypoint2) ; WARNING el lander esta en un waypoint que no es apto para operar
  )

  (:goal
    (and
      (communicated_soil_data waypoint2)
      (communicated_rock_data waypoint3)
      (communicated_image_data objective1 high_res)
    )
  )
)