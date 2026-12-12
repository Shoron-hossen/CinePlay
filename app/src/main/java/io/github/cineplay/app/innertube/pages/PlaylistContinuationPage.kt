package io.github.cineplay.app.innertube.pages

import io.github.cineplay.app.innertube.models.SongItem

data class PlaylistContinuationPage(
    val songs: List<SongItem>,
    val continuation: String?,
)
