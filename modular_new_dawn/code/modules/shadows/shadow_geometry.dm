#define SIMPLE_SHADOW_WALL_PLANE -197
#define SHADOW_MAX_RADIUS 20
#define SHADOW_CACHE_WIDTH (SHADOW_MAX_RADIUS * 2 + 2)
#define SHADOW_BOX_RADIUS 24
#define SHADOW_EDGE_OVERLAP 0.02
#define SHADOW_ICON_SIZE 128
#define SHADOW_MIN_VISIBLE_SLOPE 0.001
#define SHADOW_CROSS(ax, ay, bx, by) ((ax) * (by) - (ay) * (bx))
#define SHADOW_GRID_WIDTH(radius) ((radius) * 2 + 1)
#define SHADOW_GRID_INDEX(x, y, radius) \
	(((y) + (radius)) * SHADOW_GRID_WIDTH(radius) + (x) + (radius) + 1)
#define SHADOW_EDGE_START_X 1
#define SHADOW_EDGE_START_Y 2
#define SHADOW_EDGE_END_X 3
#define SHADOW_EDGE_END_Y 4
#define SHADOW_EDGE_SHAPES 5

/proc/get_shadow_shapes(turf/center, radius)
	radius = min(radius, SHADOW_MAX_RADIUS)
	var/grid_size = SHADOW_GRID_WIDTH(radius) ** 2
	var/list/rows = new /list(grid_size)
	var/list/columns = new /list(grid_size)
	if(!fill_opaque_grids(center, rows, columns, radius))
		return null

	var/list/shapes = list()
	for(var/list/edge as anything in get_shadow_edges(rows, columns, radius))
		shapes += edge[SHADOW_EDGE_SHAPES]
	if(length(shapes))
		var/list/visible_walls = get_visible_walls(rows, radius)
		shapes += get_wall_shapes(visible_walls, radius)
		for(var/index in 1 to grid_size)
			if(visible_walls[index])
				rows[index] = null
		shapes += get_wall_shapes(rows, radius, TRUE)
	return shapes

/proc/get_visible_walls(list/grid, radius)
	var/list/visible = new /list(length(grid))
	for(var/direction in GLOB.cardinals)
		var/list/open_slopes = list(-1, 1)
		for(var/depth in 1 to radius)
			reveal_wall_row(grid, visible, radius, direction, depth, open_slopes)
			if(!length(open_slopes))
				break
	return visible

/proc/reveal_wall_row(list/grid, list/visible, radius, direction, depth, \
	list/open_slopes)
	var/first_index
	var/side_step
	switch(direction)
		if(NORTH)
			first_index = SHADOW_GRID_INDEX(0, depth, radius)
			side_step = 1
		if(SOUTH)
			first_index = SHADOW_GRID_INDEX(0, -depth, radius)
			side_step = 1
		if(EAST)
			first_index = SHADOW_GRID_INDEX(depth, 0, radius)
			side_step = SHADOW_GRID_WIDTH(radius)
		if(WEST)
			first_index = SHADOW_GRID_INDEX(-depth, 0, radius)
			side_step = SHADOW_GRID_WIDTH(radius)

	var/near = depth - 0.5
	var/far = depth + 0.5
	if(grid[first_index] && cover_slopes(open_slopes, -0.5 / near, 0.5 / near))
		visible[first_index] = TRUE

	for(var/side in 1 to depth)
		var/low = (side - 0.5) / far
		var/high = (side + 0.5) / near
		var/index = first_index + side * side_step
		if(grid[index] && cover_slopes(open_slopes, low, high))
			visible[index] = TRUE
		index = first_index - side * side_step
		if(grid[index] && cover_slopes(open_slopes, -high, -low))
			visible[index] = TRUE

/proc/cover_slopes(list/open_slopes, low, high)
	. = FALSE
	var/index = 1
	while(index < length(open_slopes))
		var/open_low = open_slopes[index]
		var/open_high = open_slopes[index + 1]
		if(min(high, open_high) - max(low, open_low) < SHADOW_MIN_VISIBLE_SLOPE)
			index += 2
			continue

		. = TRUE
		open_slopes.Cut(index, index + 2)
		if(open_high - high > SHADOW_MIN_VISIBLE_SLOPE)
			open_slopes.Insert(index, high, open_high)
			index += 2
		if(low - open_low > SHADOW_MIN_VISIBLE_SLOPE)
			open_slopes.Insert(index, open_low, low)
			index += 2

/proc/get_wall_shapes(list/grid, radius, hidden = FALSE)
	var/static/list/visible_cache = new /list( \
		SHADOW_CACHE_WIDTH * SHADOW_CACHE_WIDTH * SHADOW_CACHE_WIDTH)
	var/static/list/hidden_cache = new /list( \
		SHADOW_CACHE_WIDTH * SHADOW_CACHE_WIDTH * SHADOW_CACHE_WIDTH)
	var/list/wall_cache = hidden ? hidden_cache : visible_cache
	var/list/shapes = list()
	var/grid_width = SHADOW_GRID_WIDTH(radius)
	var/index = grid.Find(TRUE)

	while(index)
		var/run_start = index
		var/column = (index - 1) % grid_width
		var/row_end = index - column + grid_width
		while(index < row_end && grid[index])
			index++

		var/offset_x = column - radius
		var/offset_y = round((run_start - 1) / grid_width) - radius
		var/length = index - run_start
		var/key = (offset_y + SHADOW_MAX_RADIUS) * SHADOW_CACHE_WIDTH
		key = (key + offset_x + SHADOW_MAX_RADIUS) * SHADOW_CACHE_WIDTH + length

		var/wall = wall_cache[key]
		if(!wall)
			wall = make_wall_shape(offset_x, offset_y, length, hidden)
			wall_cache[key] = wall
		shapes += wall
		index = grid.Find(TRUE, index)
	return shapes

/proc/make_wall_shape(offset_x, offset_y, length, hidden)
	var/image/wall = image('modular_new_dawn/icons/shadow_triangle.dmi', "wall")
	wall.layer = FLOAT_LAYER
	wall.appearance_flags = PIXEL_SCALE
	wall.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	if(hidden)
		wall.plane = FLOAT_PLANE
		wall.color = "#000000"
	else
		wall.plane = SIMPLE_SHADOW_WALL_PLANE

	var/pixel_scale = world.icon_size / SHADOW_ICON_SIZE
	var/icon_offset = (world.icon_size - SHADOW_ICON_SIZE) / 2
	wall.transform = matrix(length * pixel_scale, 0, \
		icon_offset + (offset_x + (length - 1) / 2) * world.icon_size, \
		0, pixel_scale, icon_offset + offset_y * world.icon_size)
	return wall.appearance

/proc/fill_opaque_grids(turf/center, list/rows, list/columns, radius)
	. = FALSE
	var/center_x = center.x
	var/center_y = center.y

	for(var/turf/nearby as anything in RANGE_TURFS(radius, center))
		if(!nearby.opaque_atom_count || nearby == center)
			continue
		var/offset_x = nearby.x - center_x
		var/offset_y = nearby.y - center_y
		rows[SHADOW_GRID_INDEX(offset_x, offset_y, radius)] = TRUE
		columns[SHADOW_GRID_INDEX(offset_y, offset_x, radius)] = TRUE
		. = TRUE

/proc/get_shadow_edges(list/rows, list/columns, radius)
	var/list/edges = list()
	for(var/distance in 0 to radius - 1)
		add_edge_row(edges, rows, NORTH, distance, distance, radius)
		add_edge_row(edges, rows, SOUTH, distance, -distance, radius)
		add_edge_row(edges, columns, EAST, distance, distance, radius)
		add_edge_row(edges, columns, WEST, distance, -distance, radius)
	return edges

/proc/add_edge_row(list/edges, list/grid, direction, distance, row, radius)
	var/grid_width = SHADOW_GRID_WIDTH(radius)
	var/row_start = SHADOW_GRID_INDEX(-radius, row, radius)
	var/row_end = row_start + grid_width
	var/index = grid.Find(TRUE, row_start, row_end)
	if(!index)
		return

	var/back_step = grid_width
	if(direction == SOUTH || direction == WEST)
		back_step = -grid_width

	while(index)
		var/run_start = index
		while(index < row_end && grid[index] && !grid[index + back_step])
			index++

		if(index == run_start)
			index++
		else
			var/list/edge = get_shadow_edge(direction, distance, \
				run_start - row_start - radius, index - row_start - radius)
			if(!is_edge_hidden(edge, edges))
				edges[++edges.len] = edge

		if(index >= row_end)
			return
		index = grid.Find(TRUE, index, row_end)

/proc/get_shadow_edge(direction, distance, run_start, run_end)
	var/static/list/edge_cache = new /list( \
		WEST * SHADOW_MAX_RADIUS * SHADOW_CACHE_WIDTH * SHADOW_CACHE_WIDTH)
	var/key = (direction - 1) * SHADOW_MAX_RADIUS + distance
	key = key * SHADOW_CACHE_WIDTH + run_start + SHADOW_MAX_RADIUS
	key = key * SHADOW_CACHE_WIDTH + run_end + SHADOW_MAX_RADIUS

	var/list/edge = edge_cache[key]
	if(!edge)
		edge = make_shadow_edge(direction, distance + 0.5, \
			run_start - 0.5 - SHADOW_EDGE_OVERLAP, \
			run_end - 0.5 + SHADOW_EDGE_OVERLAP)
		edge_cache[key] = edge
	return edge

/proc/make_shadow_edge(direction, distance, low, high)
	var/list/edge
	switch(direction)
		if(NORTH)
			edge = list(high, distance, low, distance)
		if(SOUTH)
			edge = list(low, -distance, high, -distance)
		if(EAST)
			edge = list(distance, low, distance, high)
		if(WEST)
			edge = list(-distance, high, -distance, low)

	var/nearest = distance
	if(low > 0)
		nearest = max(distance, low)
	else if(high < 0)
		nearest = max(distance, -high)
	edge[++edge.len] = make_edge_shapes(edge, SHADOW_BOX_RADIUS / nearest)
	return edge

/proc/make_edge_shapes(list/edge, far_scale)
	var/start_x = edge[SHADOW_EDGE_START_X]
	var/start_y = edge[SHADOW_EDGE_START_Y]
	var/end_x = edge[SHADOW_EDGE_END_X]
	var/end_y = edge[SHADOW_EDGE_END_Y]
	var/far_end_x = end_x * far_scale
	var/far_end_y = end_y * far_scale

	return list(
		make_shadow_shape(get_triangle_matrix(
			start_x, start_y,
			start_x * far_scale, start_y * far_scale,
			far_end_x + (end_x - far_end_x) * SHADOW_EDGE_OVERLAP,
			far_end_y + (end_y - far_end_y) * SHADOW_EDGE_OVERLAP)),
		make_shadow_shape(get_triangle_matrix(
			end_x, end_y, far_end_x, far_end_y, start_x, start_y)),
	)

/proc/make_shadow_shape(matrix/shape)
	var/static/image/triangle
	if(!triangle)
		triangle = image('modular_new_dawn/icons/shadow_triangle.dmi', "triangle")
		triangle.plane = FLOAT_PLANE
		triangle.layer = FLOAT_LAYER
		triangle.color = "#000000"
		triangle.appearance_flags = PIXEL_SCALE
		triangle.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	triangle.transform = shape
	return triangle.appearance

/proc/is_edge_hidden(list/edge, list/closer_edges)
	var/first_x = edge[SHADOW_EDGE_START_X]
	var/first_y = edge[SHADOW_EDGE_START_Y]
	var/second_x = edge[SHADOW_EDGE_END_X]
	var/second_y = edge[SHADOW_EDGE_END_Y]

	for(var/list/closer as anything in closer_edges)
		var/start_x = closer[SHADOW_EDGE_START_X]
		var/start_y = closer[SHADOW_EDGE_START_Y]
		if(SHADOW_CROSS(start_x, start_y, first_x, first_y) < 0)
			continue
		var/end_x = closer[SHADOW_EDGE_END_X]
		var/end_y = closer[SHADOW_EDGE_END_Y]
		if(SHADOW_CROSS(second_x, second_y, end_x, end_y) < 0)
			continue
		if(SHADOW_CROSS(first_x, first_y, end_x, end_y) < 0)
			continue
		if(SHADOW_CROSS(start_x, start_y, second_x, second_y) < 0)
			continue

		var/length_x = end_x - start_x
		var/length_y = end_y - start_y
		if(SHADOW_CROSS(length_x, length_y, \
			first_x - start_x, first_y - start_y) > 0)
			continue
		if(SHADOW_CROSS(length_x, length_y, \
			second_x - start_x, second_y - start_y) <= 0)
			return TRUE
	return FALSE

/proc/get_triangle_matrix(x, y, right_x, right_y, top_x, top_y)
	var/pixel_scale = world.icon_size / SHADOW_ICON_SIZE
	var/a = (right_x - x) * pixel_scale
	var/b = (top_x - x) * pixel_scale
	var/d = (right_y - y) * pixel_scale
	var/e = (top_y - y) * pixel_scale
	var/icon_center = SHADOW_ICON_SIZE / 2
	var/tile_center = world.icon_size / 2
	var/c = tile_center + x * world.icon_size + (a + b - 1) * icon_center
	var/f = tile_center + y * world.icon_size + (d + e - 1) * icon_center
	return matrix(a, b, c, d, e, f)

#undef SHADOW_MAX_RADIUS
#undef SHADOW_CACHE_WIDTH
#undef SHADOW_GRID_WIDTH
#undef SHADOW_BOX_RADIUS
#undef SHADOW_EDGE_OVERLAP
#undef SHADOW_ICON_SIZE
#undef SHADOW_MIN_VISIBLE_SLOPE
#undef SHADOW_CROSS
#undef SHADOW_GRID_INDEX
#undef SHADOW_EDGE_START_X
#undef SHADOW_EDGE_START_Y
#undef SHADOW_EDGE_END_X
#undef SHADOW_EDGE_END_Y
#undef SHADOW_EDGE_SHAPES
