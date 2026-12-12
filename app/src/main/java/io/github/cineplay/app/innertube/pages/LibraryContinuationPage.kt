package io.github.cineplay.app.innertube.pages

import io.github.cineplay.app.innertube.models.YTItem

data class LibraryContinuationPage(
    val items: List<YTItem>,
    val continuation: String?,
)
