(define (problem roverprob-parte-2-1)
  (:domain Rover-battery)
  (:objects
    general - Lander
    colour high_res low_res - Mode
    rover0 - Rover
    rover0store - Store
    waypoint0 waypoint1 waypoint2 waypoint3 waypoint4 - Waypoint ; incluimos el waypoint4
    camera0 - Camera
    objective0 objective1 - Objective
    b0 b1 b2 b3 b4 b5 - Blevel
    bat0 - Battery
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
    (visible waypoint4 waypoint0) ; enlazamos el waypoint4 con el waypoint0
    (visible waypoint0 waypoint4) ; enlazamos el waypoint0 con el waypoint4
    (visible waypoint4 waypoint1) ; enlazamos el waypoint4 con el waypoint1
    (visible waypoint1 waypoint4) ; enlazamos el waypoint1 con el waypoint4
    (at_soil_sample waypoint0)
    (at_rock_sample waypoint1)
    (at_soil_sample waypoint2)
    (at_rock_sample waypoint2)
    (at_soil_sample waypoint3)
    (at_rock_sample waypoint3)
    (at_soil_sample waypoint4) ; el waypoint4 tiene una muestra de suelo
    (at_rock_sample waypoint4) ; el waypoint4 tiene una muestra de roca
    (at_lander general waypoint2)
    (channel_free general)
    (at rover0 waypoint1)
    (available rover0)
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
    (can_traverse rover0 waypoint4 waypoint0) ; el rover0 puede ir del waypoint4 al waypoint0
    (can_traverse rover0 waypoint0 waypoint4) ; el rover0 puede ir del waypoint0 al waypoint4
    (can_traverse rover0 waypoint4 waypoint1) ; el rover0 puede ir del waypoint4 al waypoint1
    (can_traverse rover0 waypoint1 waypoint4) ; el rover0 puede ir del waypoint1 al waypoint4
    (on_board camera0 rover0)
    (calibration_target camera0 objective1)
    (supports camera0 colour)
    (supports camera0 high_res)
    ; Bateria cargada en rover 0
    (battery_installed rover0 bat0 b4 b2)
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
      (communicated_soil_data waypoint2)
      (communicated_rock_data waypoint3)
      (communicated_soil_data waypoint4) ; el waypoint4 puede comunicar datos de suelo
      (communicated_rock_data waypoint4) ; el waypoint4 puede comunicar datos de rocas
      (communicated_image_data objective1 high_res)
      (at rover0 waypoint1) ; el rover0 debe estar en el waypoint1 al final
    )
  )
)