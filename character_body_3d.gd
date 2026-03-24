extends CharacterBody3D

const velocidade = 3
const alturapulo = 8

var offset_camera

func _ready() -> void:
	
	offset_camera = %Camera3D.global_position - global_position



func _process(delta: float) -> void:

	
	velocity += get_gravity() * delta


	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = alturapulo
	
	var direcao = Input.get_vector("W","E","N","S")

	
	velocity = Vector3(direcao.x * velocidade,velocity.y,direcao.y * velocidade).rotated(Vector3.UP,%Camera3D.rotation.y)


	
	if direcao.length() > 0:
		var vetorrotacionado = Vector2(direcao.y,direcao.x).rotated(%Camera3D.rotation.y)
		rotation.y = vetorrotacionado.angle()


		
	%Camera3D.rotation.y += Input.get_axis("camerah-","camerah+") * 2 * delta
	%Camera3D.rotation.x += Input.get_axis("camerav+","camerav-") * 2 * delta
	
	%Camera3D.global_position = global_position + offset_camera.rotated(Vector3.RIGHT,%Camera3D.rotation.x).rotated(Vector3.UP,%Camera3D.rotation.y)




	move_and_slide()
