class_name GridSystem extends Resource

# Basis Vectors
const basisVecI : Vector3 = Vector3(2, 0, 0)
const basisVecJ : Vector3 = Vector3(-1,0,1.732)

# Unit Vectors in Coord Space
const unitVectors : Array[Vector2i] = [
	Vector2(1,0),
	Vector2(0,1),
	Vector2(-1,0),
	Vector2(0,-1),
	Vector2(1,1),
	Vector2(-1,-1)
]

func CoordToPosition(coord : Vector2i) -> Vector3:
	return coord.x * basisVecI + coord.y * basisVecJ
