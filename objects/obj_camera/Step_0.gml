if instance_exists(alvo) 
{
	
	x = lerp(x, alvo.x - cam_larg/2, cam_vel);
	y = lerp(y, alvo.y - cam_alt/2, cam_vel);
	
	x = clamp(x,0,room_width - cam_larg);
	y = clamp(y,0,room_height - cam_alt);
	
	camera_set_view_pos(view_camera[0],x,y);
	
}
else
{
	alvo = -1;
}