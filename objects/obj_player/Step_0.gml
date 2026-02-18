#region teclas
var direita		= keyboard_check(ord("D"));
var esquerda	= keyboard_check(ord("A"));
var cima			= keyboard_check(ord("W"));
var baixo		= keyboard_check(ord("S"));

var teclas		= direita - esquerda != 0 || baixo - cima != 0;
#endregion

//mirando para o mouse
//dir = point_direction(x,y,mouse_x,mouse_y);
//image_angle = dir;
//if mouse_x < x { image_yscale = -1 } else { image_yscale = 1 }

//movimentando
//	pegando direção
move_dir = point_direction(0, 0, direita -  esquerda, baixo - cima);
// aplicando para direita e esquerda
velh = lengthdir_x(vel * teclas, move_dir);
// aplicando para cima e baixo
velv = lengthdir_y(vel * teclas, move_dir);
// invertendo os lados da imagem de acordo com a direção andada
if esquerda {image_xscale = -1} else if direita {image_xscale = 1}

//colisão
//	horizontal
if place_meeting(x+velh,y,obj_parede)
{
	while !place_meeting(x+sign(velh),y,obj_parede)
	{
		x += sign(velh);
	}
	
	velh = 0;
}
// vertical
if place_meeting(x,y+velv,obj_parede)
{
	while !place_meeting(x,y+sign(velv),obj_parede)
	{
		y += sign(velv);
	}
	
	velv = 0;
}

x += velh;
y += velv;