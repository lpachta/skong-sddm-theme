import QtQuick
import Qt5Compat.GraphicalEffects
import SddmComponents 2.0

Rectangle {
    id: container
    width: 640
    height: 480

    LayoutMirroring.enabled: Qt.locale().textDirection == Qt.RightToLeft
    LayoutMirroring.childrenInherit: true

    property int sessionIndex: session.index

    TextConstants { id: textConstants }

    Connections {
        target: sddm

        function onLoginSucceeded() {
            errorMessage.color = "steelblue"
            errorMessage.text = textConstants.loginSucceeded
        }
        function onLoginFailed() {
            password.text = ""
            errorMessage.color = "red"
            errorMessage.text = textConstants.loginFailed
        }
        function onInformationMessage(message) {
            errorMessage.color = "red"
            errorMessage.text = message
        }
    }

    Background {
        anchors.fill: parent
        source: Qt.resolvedUrl(config.background)
        fillMode: Image.PreserveAspectCrop
        onStatusChanged: {
            var defaultBackground = Qt.resolvedUrl(config.defaultBackground)
            if (status == Image.Error && source != defaultBackground) {
                source = defaultBackground
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "transparent"
        //visible: primaryScreen


        Clock {
            id: clock
            anchors.margins: 24
            anchors.top: parent.top; anchors.left: parent.left

            color: "white"
            timeFont.family: "cinzel"
            dateFont.family: "cinzel"
            dateFont.letterSpacing: 4
        }

        Row {
            id: bottom_row
            anchors.bottom: parent.bottom
            width: parent.width
            height: 48

            // Rectangle {
            //     color: "blue"
            //     width: parent.width
            //     height: parent.height
            // }

            Row {
                id: userPicker
                spacing: 8

                // Debug: set to true to use mock data, false to use the real SDDM userModel.
                readonly property bool debugUsers: true
                readonly property var  mockUsers: ["alice", "bob", "charlie"]

                property int    idx: debugUsers ? 0 : Math.max(0, userModel.lastIndex)
                property string selectedUser: ""

                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                function userCount() {
                    return debugUsers ? mockUsers.length : userModel.count
                }

                function userAt(i) {
                    if (debugUsers)
                        return mockUsers[i] || ""
                    // "name" role is Qt.UserRole + 1 (257) in SDDM's UserModel
                    return userModel.data(userModel.index(i, 0), 257) || ""
                }

                function refresh() {
                    selectedUser = userCount() > 0 ? userAt(idx) : ""
                }

                Component.onCompleted: refresh()
                onIdxChanged: refresh()

                Image {
                    source: Qt.resolvedUrl("assets/left_arrow.png")
                    width: 24; height: 24
                    fillMode: Image.PreserveAspectFit
                    opacity: leftArea.pressed ? 0.5 : 1.0
                    anchors.verticalCenter: parent.verticalCenter

                    MouseArea {
                        id: leftArea
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var n = userPicker.userCount()
                            if (n > 0) userPicker.idx = (userPicker.idx - 1 + n) % n
                        }
                    }
                }

                Text {
                    text: userPicker.selectedUser
                    font.pixelSize: 24
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                    font.family: "cinzel"
                    opacity: textArea.pressed ? 0.5 : 1.0

                    MouseArea {
                        id: textArea
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var n = userPicker.userCount()
                            if (n > 0) userPicker.idx = (userPicker.idx + 1) % n
                        }
                    }
                }

                Image {
                    source: Qt.resolvedUrl("assets/right_arrow.png")
                    width: 24; height: 24
                    fillMode: Image.PreserveAspectFit
                    opacity: rightArea.pressed ? 0.5 : 1.0
                    anchors.verticalCenter: parent.verticalCenter

                    MouseArea {
                        id: rightArea
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var n = userPicker.userCount()
                            if (n > 0) userPicker.idx = (userPicker.idx + 1) % n
                        }
                    }
                }
            }
        }

        Component.onCompleted: {
            if (name.text == "")
            name.focus = true
            else
            password.focus = true
        }
    }
}
