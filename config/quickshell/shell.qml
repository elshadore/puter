//@ pragma UseQApplication

import QtQuick
import Quickshell

ShellRoot {
    Variants {
        model: Quickshell.screens.filter(screen => screen.name === "HDMI-A-1")

        Bar {}
    }
}
