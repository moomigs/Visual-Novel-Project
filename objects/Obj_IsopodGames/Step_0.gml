if fade_out1 == true and blend_val > 0 {
	blend_val -= 1/120;
	blend_val = max(0, blend_val);
}
if fade_out2 == true and image_alpha > 0 {
	image_alpha -= 1/120;
	image_alpha = max(0, image_alpha);
}
if image_alpha == 0 {
	instance_destroy();
}