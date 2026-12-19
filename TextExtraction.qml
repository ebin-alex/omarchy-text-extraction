import QtQuick
import qs.Commons as Commons
import qs.Ui

// A bar button that runs Omarchy's built-in OCR capture: drag a region of the
// screen and its recognized text is copied to the clipboard.
BarWidget {
  id: root
  moduleName: "ebinalex.text-extraction"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Commons.Translations {
    id: strings
    directory: Qt.resolvedUrl("i18n")
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\u{F019E}"
    slotSize: root.vertical ? Commons.Style.bar.iconSlot : Commons.Style.bar.statusSlot
    fontSize: Commons.Style.font.caption
    tooltipText: strings.t("tooltip")
    onPressed: function() {
      if (!root.bar) return
      root.bar.run("omarchy capture text")
    }
  }
}
