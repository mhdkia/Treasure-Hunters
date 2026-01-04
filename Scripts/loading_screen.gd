extends CanvasLayer
@export var next_scene_path: String
@onready var bar: ProgressBar = $Control/ProgressBar

var finished := false



func _ready() -> void:
	bar.value = 0
	ResourceLoader.load_threaded_request(next_scene_path)
	
func _process(delta: float) -> void:
	if finished:
		return
	var progress = []
	
	var status = ResourceLoader.load_threaded_get_status(
		next_scene_path,
		progress
	)
	if progress.size() > 0:
		bar.value = progress[0] * 100
		print(progress)
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		finished = true
		bar.value = 100
		await get_tree().process_frame
		var scene = ResourceLoader.load_threaded_get(next_scene_path)
		get_tree().change_scene_to_packed(scene)
