// SPDX-License-Identifier: GPL-3.0-or-later
// SPDX-FileCopyrightText: 2025 Micro <microgamercz@proton.me>

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as Controls
import org.kde.kirigami as Kirigami
import org.kde.kirigamiaddons.components
import org.kde.kquickcontrols
import io.github.micro.piki

Kirigami.ScrollablePage {
    id: page
    padding: 0
    title: np.title

    property string novel
    onNovelChanged: np.loadNovel(novel)

    readonly property int minMargin: 5
    readonly property int maxMargin: 35
    property int displayMargin: minMargin
    onDisplayMarginChanged: Config.horizontalViewMargins = displayMargin // ? why it's not saving?

    property color viewTextColor: Kirigami.Theme.textColor
    onViewTextColorChanged: Config.novelTextColor = viewTextColor
    property color viewBackgroundColor: Kirigami.Theme.backgroundColor
    onViewBackgroundColorChanged: Config.novelBackgroundColor = viewBackgroundColor

    Component.onCompleted: {
        displayMargin = Config.horizontalViewMargins;
        viewTextColor = Config.novelTextColor;
        viewBackgroundColor = Config.novelBackgroundColor;
    }

    NovelProcessor {
        id: np
    }

    background: Rectangle {
        color: page.viewBackgroundColor
        anchors.fill: parent
    }

    Kirigami.SelectableLabel {
        id: novelBody
        text: np.text
        color: page.viewTextColor

        anchors.fill: parent
        anchors.topMargin: Kirigami.Units.gridUnit
        anchors.bottomMargin: Kirigami.Units.gridUnit
        anchors.leftMargin: page.displayMargin * Kirigami.Units.gridUnit
        anchors.rightMargin: page.displayMargin * Kirigami.Units.gridUnit
    }

    FloatingToolBar {
        parent: page.overlay
        padding: Kirigami.Units.largeSpacing
        anchors {
            bottom: parent.bottom
            margins: Kirigami.Units.gridUnit
            horizontalCenter: parent.horizontalCenter
        }

        contentItem: Kirigami.ActionToolBar {
            actions: [
                Kirigami.Action {
                    displayComponent: RowLayout {
                        spacing: Kirigami.Units.smallSpacing

                        Controls.Label {
                            text: "Display width:"
                        }
                        Controls.Slider {
                            Layout.preferredWidth: Kirigami.Units.gridUnit * 10
                            from: page.minMargin
                            to: page.maxMargin
                            stepSize: 1
                            value: page.displayMargin
                            onValueChanged: page.displayMargin = value
                        }
                        Controls.Label {
                            text: page.maxMargin - page.displayMargin
                        }
                    }
                },
                Kirigami.Action {
                    separator: true
                },
                Kirigami.Action {
                    displayComponent: RowLayout {
                        spacing: Kirigami.Units.smallSpacing

                        Controls.Label {
                            id: txColorLabel
                            text: i18n("Text color:")
                        }
                        ColorButton {
                            dialogTitle: txColorLabel.text
                            color: page.viewTextColor
                            onColorChanged: page.viewTextColor = color
                        }

                        Controls.Label {
                            id: bgColorLabel
                            text: i18n("Background color:")
                        }
                        ColorButton {
                            dialogTitle: bgColorLabel.text
                            color: page.viewBackgroundColor
                            onColorChanged: page.viewBackgroundColor = color
                        }

                        Controls.Button {
                            text: "Default Text Color"
                            flat: true
                            onClicked: page.viewTextColor = Kirigami.Theme.textColor
                        }
                        Controls.Button {
                            text: "Default Background Color"
                            flat: true
                            onClicked: {
                                let colorSet = Kirigami.Theme.colorSet;
                                Kirigami.Theme.colorSet = Kirigami.Theme.View;
                                page.viewBackgroundColor = Kirigami.Theme.backgroundColor;
                                Kirigami.Theme.colorSet = colorSet;
                            }
                        }
                    }
                }
            ]
        }
    }
}
