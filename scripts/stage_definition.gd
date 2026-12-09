class_name StageDefinition
extends Resource
## All stage events are position based. No random numbers are used.

const START_X: float = 190.0
const HOME_INSET: float = 145.0

@export var number: int = 1
@export var title: String = "평범한 퇴근길"
@export_multiline var description: String = "민트는 걸어갑니다. 우산은 당신 담당."
@export var short_label: String = "WALK"
@export var length: float = 2500.0
@export var walk_speed: float = 86.0
@export var run_speed: float = 210.0
@export var run_at: float = -1.0
@export var run_prep_duration: float = 1.0
@export var trip_at: float = -1.0
@export var trip_duration: float = 2.6
## Fraction of the playable route from the starting point to home. -1 disables flight.
@export_range(-1.0, 1.0, 0.01) var flight_start_fraction: float = -1.0
@export var umbrella_start: Vector2 = Vector2(190, 425)
@export var sign_rects: Array[Rect2] = []
@export var crowd_count: int = 0
## Controls flip inside [invert_from, invert_to): A blows right, D blows left.
@export var invert_from: float = -1.0
@export var invert_to: float = -1.0
## Signs stay fixed. Each entry is a separate obstacle that slides up/down.
## Rect2 = starting rect; amplitude (px) and period (s) apply to all.
@export var moving_obstacles: Array[Rect2] = []
@export var moving_amplitude: float = 105.0
@export var moving_period: float = 10.0
@export var accent: Color = Color("8fdec6")
