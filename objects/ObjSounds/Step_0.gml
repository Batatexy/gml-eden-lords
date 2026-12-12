for (var i = 0; i < array_length(ambients); i++) {
	if (!audio_is_playing(ambients[i].sound)) {
		audio_play_sound(ambients[i].sound, 1000, true, ambients[i].volume, 0)
		audio_sound_gain(ambients[i].sound, 0, 0)
	}
}