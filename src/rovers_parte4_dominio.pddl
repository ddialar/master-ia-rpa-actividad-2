(define (domain Rover-battery-part-4) ; actualizamos el nombre del dominio
  (:requirements :typing :strips)
  (:types
    rover waypoint store camera mode lander objective blevel battery
  )

  (:predicates
    (at ?x - rover ?y - waypoint)
    (at_lander ?x - lander ?y - waypoint)
    (can_traverse ?r - rover ?x - waypoint ?y - waypoint)
    (equipped_for_soil_analysis ?r - rover)
    (equipped_for_rock_analysis ?r - rover)
    (equipped_for_imaging ?r - rover)
    (empty ?s - store)
    (have_rock_analysis ?r - rover ?w - waypoint)
    (have_soil_analysis ?r - rover ?w - waypoint)
    (full ?s - store)
    (calibrated ?c - camera ?r - rover)
    (supports ?c - camera ?m - mode)
    (available ?r - rover)
    (visible ?w - waypoint ?p - waypoint)
    (have_image ?r - rover ?o - objective ?m - mode)
    (communicated_soil_data ?w - waypoint)
    (communicated_rock_data ?w - waypoint)
    (communicated_image_data ?o - objective ?m - mode)
    (at_soil_sample ?w - waypoint)
    (at_rock_sample ?w - waypoint)
    (visible_from ?o - objective ?w - waypoint)
    (store_of ?s - store ?r - rover)
    (calibration_target ?i - camera ?o - objective)
    (on_board ?i - camera ?r - rover)
    (channel_free ?l - lander)
    (battery_installed ?r - rover ?b - battery ?bmax ?bcur - blevel)
    (lower ?l1 ?l2 - blevel)
    (location_suitable_for_lander ?w - waypoint) ; nuevo predicado que indica que un waypoint es adecuado para colocar el lander
    (different_rovers ?r1 ?r2 - rover) ; nuevo predicado que indica que dos rovers son diferentes
  )

  (:action navigate-bat
    :parameters (?r - rover ?y - waypoint ?z - waypoint ?b - battery ?bmax ?bcur ?bnext - blevel
    )
    :precondition (and
      (can_traverse ?r ?y ?z)
      (available ?r)
      (at ?r ?y)
      (visible ?y ?z)
      (battery_installed ?r ?b ?bmax ?bcur)
      (lower ?bnext ?bcur)
    )
    :effect (and
      (not (at ?r ?y))
      (at ?r ?z)
      (not (battery_installed ?r ?b ?bmax ?bcur))
      (battery_installed ?r ?b ?bmax ?bnext)
    )
  )

  (:action recharge
    :parameters (?r - rover ?l - lander ?w - waypoint ?b - battery ?bmax ?bcur - blevel
    )
    :precondition (and
      (at ?r ?w)
      (at_lander ?l ?w)
      (location_suitable_for_lander ?w) ; el waypoint donde se encuentra el lander debe ser adecuado para su operativa
      (battery_installed ?r ?b ?bmax ?bcur)
    )
    :effect (and
      (not (battery_installed ?r ?b ?bmax ?bcur))
      (battery_installed ?r ?b ?bmax ?bmax)
    )
  )

  (:action sample_soil
    :parameters (?r - rover ?s - store ?p - waypoint)
    :precondition (and
      (at ?r ?p)
      (at_soil_sample ?p)
      (equipped_for_soil_analysis ?r)
      (store_of ?s ?r)
      (empty ?s)
    )
    :effect (and
      (not (empty ?s))
      (full ?s)
      (have_soil_analysis ?r ?p)
      (not (at_soil_sample ?p))
    )
  )

  (:action sample_rock
    :parameters (?r - rover ?s - store ?p - waypoint)
    :precondition (and
      (at ?r ?p)
      (at_rock_sample ?p)
      (equipped_for_rock_analysis ?r)
      (store_of ?s ?r)
      (empty ?s)
    )
    :effect (and
      (not (empty ?s))
      (full ?s)
      (have_rock_analysis ?r ?p)
      (not (at_rock_sample ?p))
    )
  )

  (:action drop
    :parameters (?r - rover ?s - store)
    :precondition (and
      (store_of ?s ?r)
      (full ?s)
    )
    :effect (and
      (not (full ?s))
      (empty ?s)
    )
  )

  (:action calibrate
    :parameters (?r - rover ?i - camera ?t - objective ?w - waypoint)
    :precondition (and
      (equipped_for_imaging ?r)
      (calibration_target ?i ?t)
      (at ?r ?w)
      (visible_from ?t ?w)
      (on_board ?i ?r)
    )
    :effect (calibrated ?i ?r)
  )

  (:action take_image
    :parameters (?r - rover ?p - waypoint ?o - objective ?i - camera ?m - mode)
    :precondition (and
      (calibrated ?i ?r)
      (on_board ?i ?r)
      (equipped_for_imaging ?r)
      (supports ?i ?m)
      (visible_from ?o ?p)
      (at ?r ?p)
    )
    :effect (and
      (have_image ?r ?o ?m)
      (not (calibrated ?i ?r))
    )
  )

  (:action communicate_soil_data
    :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
    :precondition (and
      (at ?r ?x)
      (at_lander ?l ?y)
      (location_suitable_for_lander ?y) ; el waypoint donde se encuentra el lander debe ser adecuado para su operativa
      (have_soil_analysis ?r ?p)
      (visible ?x ?y)
      (available ?r)
      (channel_free ?l)
    )
    :effect (and
      (not (available ?r))
      (not (channel_free ?l))
      (channel_free ?l)
      (communicated_soil_data ?p)
      (available ?r)
    )
  )

  (:action communicate_rock_data
    :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
    :precondition (and
      (at ?r ?x)
      (at_lander ?l ?y)
      (location_suitable_for_lander ?y) ; el waypoint donde se encuentra el lander debe ser adecuado para su operativa
      (have_rock_analysis ?r ?p)
      (visible ?x ?y)
      (available ?r)
      (channel_free ?l)
    )
    :effect (and
      (not (available ?r))
      (not (channel_free ?l))
      (channel_free ?l)
      (communicated_rock_data ?p)
      (available ?r)
    )
  )

  (:action communicate_image_data
    :parameters (?r - rover ?l - lander ?o - objective ?m - mode ?x - waypoint ?y - waypoint)
    :precondition (and
      (at ?r ?x)
      (at_lander ?l ?y)
      (location_suitable_for_lander ?y) ; el waypoint donde se encuentra el lander debe ser adecuado para su operativa
      (have_image ?r ?o ?m)
      (visible ?x ?y)
      (available ?r)
      (channel_free ?l)
    )
    :effect (and
      (not (available ?r))
      (not (channel_free ?l))
      (channel_free ?l)
      (communicated_image_data ?o ?m)
      (available ?r)
    )
  )

  ;; ---------------------------------------------------------------------------
  ;;  tow_lander
  ;;  Dos rovers diferentes remolcan conjuntamente un lander desde un waypoint
  ;;  de origen a un waypoint de destino adyacente. Los tres vehiculos empiezan
  ;;  y terminan en el mismo punto y cada rover consume un nivel de su bateria.
  ;;  
  ;;  @param ?r0           - rover   Primer rover que remolca
  ;;  @param ?r1           - rover   Segundo rover que remolca (distinto de ?r0)
  ;;  @param ?l            - lander  Lander remolcado
  ;;  @param ?origin       - waypoint Posicion inicial comun de ?r0, ?r1 y ?l
  ;;  @param ?destination  - waypoint Posicion final comun de ?r0, ?r1 y ?l
  ;;  @param ?b0           - battery Bateria instalada en ?r0
  ;;  @param ?b1           - battery Bateria instalada en ?r1
  ;;  @param ?b0max        - blevel  Capacidad maxima de ?b0
  ;;  @param ?b0cur        - blevel  Nivel actual de ?b0
  ;;  @param ?b0next       - blevel  Nivel de ?b0 tras el remolque (inmediatamente inferior)
  ;;  @param ?b1max        - blevel  Capacidad maxima de ?b1
  ;;  @param ?b1cur        - blevel  Nivel actual de ?b1
  ;;  @param ?b1next       - blevel  Nivel de ?b1 tras el remolque (inmediatamente inferior)
  ;;  
  ;;  @precondition (different_rovers ?r0 ?r1)                  Los rovers son distintos (hecho estatico del problema)
  ;;  @precondition (available ?r0) (available ?r1)             Ambos rovers disponibles
  ;;  @precondition (at ?r0 ?origin) (at ?r1 ?origin)           Ambos rovers en el origen
  ;;  @precondition (at_lander ?l ?origin)                      El lander en el origen
  ;;  @precondition (battery_installed ?rX ?bX ?bXmax ?bXcur)   Bateria y nivel actual de cada rover
  ;;  @precondition (lower ?bXnext ?bXcur)                      Cada bateria puede bajar un nivel
  ;;  @precondition (can_traverse ?rX ?origin ?destination)     Ambos rovers pueden recorrer el tramo
  ;;  @precondition (visible ?origin ?destination)              Tramo visible, como en navigate-bat
  ;;  @precondition (location_suitable_for_lander ?destination) El destino es apto para operar el lander
  ;;  
  ;;  @effect ?r0, ?r1 y ?l pasan de ?origin a ?destination
  ;;  @effect La bateria de cada rover baja de ?bXcur a ?bXnext
  ;;  
  ;;  @see navigate-bat  Operador de movimiento individual en el que se basa este operador
  ;; ---------------------------------------------------------------------------
  (:action tow_lander
    :parameters ( ?r0 ?r1 - rover ?l - lander ?origin ?destination - waypoint ?b0 ?b1 - battery ?b0max ?b0cur ?b0next - blevel ?b1max ?b1cur ?b1next - blevel
    )
    :precondition (and
      (different_rovers ?r0 ?r1)
      ; checklist para rover 0
      (available ?r0)
      (at ?r0 ?origin)
      (battery_installed ?r0 ?b0 ?b0max ?b0cur)
      (lower ?b0next ?b0cur)
      (can_traverse ?r0 ?origin ?destination)
      ; checklist para rover 1
      (available ?r1)
      (at ?r1 ?origin)
      (battery_installed ?r1 ?b1 ?b1max ?b1cur)
      (lower ?b1next ?b1cur)
      (can_traverse ?r1 ?origin ?destination)
      ; checklist para lander
      (at_lander ?l ?origin)
      (visible ?origin ?destination)
      (location_suitable_for_lander ?destination)
    )
    :effect (and
      ; resultado para rover 0
      (not (at ?r0 ?origin))
      (at ?r0 ?destination)
      (not (battery_installed ?r0 ?b0 ?b0max ?b0cur))
      (battery_installed ?r0 ?b0 ?b0max ?b0next)
      ; resultado para rover 1
      (not (at ?r1 ?origin))
      (at ?r1 ?destination)
      (not (battery_installed ?r1 ?b1 ?b1max ?b1cur))
      (battery_installed ?r1 ?b1 ?b1max ?b1next)
      ; resultado para lander
      (not (at_lander ?l ?origin))
      (at_lander ?l ?destination)
    )
  )
)