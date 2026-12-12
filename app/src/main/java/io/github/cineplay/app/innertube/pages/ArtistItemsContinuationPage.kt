package io.github.cineplay.app.innertube.pages

import io.github.cineplay.app.innertube.models.YTItem

data class ArtistItemsContinuationPage(
    val items: List<YTItem>,
    val continuation: String?,
)
