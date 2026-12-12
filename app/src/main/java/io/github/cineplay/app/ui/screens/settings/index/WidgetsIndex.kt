package io.github.cineplay.app.ui.screens.settings.index

import io.github.cineplay.app.R
import io.github.cineplay.app.ui.components.settings.SettingEntry
import io.github.cineplay.app.ui.components.settings.SettingsDestination
import io.github.cineplay.app.widget.core.FlowWidgetEntry
import io.github.cineplay.app.widget.core.FlowWidgets

internal object WidgetsIndex {
    fun entryFor(widget: FlowWidgetEntry) =
        SettingEntry(
            key = "widgets.${widget.id}",
            title = widget.label,
            summary = widget.description,
            section = R.string.settings_widgets_add_header,
            keywords = R.string.settings_keywords_widgets,
            destination = SettingsDestination.WIDGETS,
        )

    val all = FlowWidgets.catalog.map(::entryFor)
}
