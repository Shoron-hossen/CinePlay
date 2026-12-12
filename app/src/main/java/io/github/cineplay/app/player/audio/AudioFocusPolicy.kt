package io.github.cineplay.app.player.audio

internal fun shouldHandleAudioFocus(playDuringCalls: Boolean): Boolean = !playDuringCalls
