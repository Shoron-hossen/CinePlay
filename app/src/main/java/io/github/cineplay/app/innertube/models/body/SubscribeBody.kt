package io.github.cineplay.app.innertube.models.body

import io.github.cineplay.app.innertube.models.Context
import kotlinx.serialization.Serializable

@Serializable
data class SubscribeBody(
    val channelIds: List<String>,
    val context: Context,
)
