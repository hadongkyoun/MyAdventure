if(!instance_exists(Player))
	exit;

_camWidth = camera_get_view_width(view_camera[0]);
_camHeight = camera_get_view_height(view_camera[0]);

finalCamX = Player.x - _camWidth/2;
finalCamY = Player.y - _camHeight/2;

finalCamX = clamp(finalCamX, 0, room_width - _camWidth);
finalCamY = clamp(finalCamY, 0, room_height - _camHeight);