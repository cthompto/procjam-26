extends Node3D

# must be odd numbers
var w = 13
var h = 13
var m = [] # empty maze of all walls
var c = {} # cells we're tracking

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gen()


func gen():
	print(range(w))
	for i in range(w): # go across
		m.push_back([])
		for j in range(h): # go down
			m[i].push_back(true) # true=wall
			
	print(m)
	
	# start in a random spot
	add_c(rndbi(0,(w-1)/2)*2+1,rndbi(1,(h-1)/2)*2+1)
	m[c[1].x][c[1].y] = false
	carve()
	set_map_tiles()


func carve():
	# easy math to calculate
	# neighboring cells and
	# cells opposite the one
	# we're working with
	var dx = [-2,2,0,0]
	var dy = [0,0,-2,2]
	var op = [2,-2,2,-2]

	# if the cell list isn't empty
	while (c.size()>0): 
		var cc = c[c.size()] # get the last cell

		# get a random list of dirs
		var rd = get_rnd_dirs()
			
		# check each direction
		for d in rd:
			# get the cell in that dir
			var nx = cc.x+dx[d]
			var ny = cc.y+dy[d]
				
			# if that cell is uncarved 
			# and not an edge wall
			if nx>=1 and nx<=w and ny>=1 and ny<=h and m[nx][ny]:    
				# carve a path in that dir
				m[cc.x+(dx[d]/2)][cc.y+(dy[d]/2)] = false
				m[nx][ny] = false
				# new cell goes on the list
				add_c(nx,ny)
				# if we found and carved a
				# new path, we're good. no
				# need to check other dirs
				break

			# if we checked that dir
			# and couldn't use that dir,
			# take the dir off the list
			# and check the next dir
			rd.erase(d)

		# if we checked all dirs and
		# couldn't find an open path
		# to carve, we're done with
		# that cell
		if (rd.size()<1):
			c.erase(cc)        


# add a cell to the list of
# cells we're working with
func add_c(x,y):
	var new_c = {}
	new_c.x = x
	new_c.y = y
	c.push_back(new_c)


# get a random \139\145\148\131 list
func get_rnd_dirs():
	var dirs = [1,2,3,4]
	var rnd_dirs = []
	for i in range(4):
		var rnd_dir = rndbi(1,dirs.size())
		rnd_dirs.push_back(dirs[rnd_dir])
		dirs.erase(dirs[rnd_dir])
	return rnd_dirs


func set_map_tiles():
	# maze border
	for i in range(w+1): # top/bottom
		mset(i,0,1)
		mset(i,h+1,1) 
	for j in range(h): # left/right
		mset(0,j,1)
		mset(w+1,j,1)
	
	# maze tiles
	for i in range(w):
		for j in range(h):
			if (m[i][j]):
				mset(i,j,1)
			else:
				mset(i,j,2)


# random integer (h inclusive)
func rndbi(l,h):
	return floor(randi_range(0, h+1-l))+l


func mset(x,y,i):
	print(x,y,i)
