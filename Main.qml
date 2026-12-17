import QtQuick
import Qt5Compat.GraphicalEffects
import SddmComponents 2.0

Rectangle {
    id: container
    width: 640
    height: 480
    focus: true
    Keys.forwardTo: [password]

    LayoutMirroring.enabled: Qt.locale().textDirection == Qt.RightToLeft
    LayoutMirroring.childrenInherit: true

    property int sessionIndex: session.index
    readonly property string displayFont: cinzelFont.status === FontLoader.Ready ? cinzelFont.name : "cinzel"

    FontLoader {
        id: cinzelFont
        source: Qt.resolvedUrl("assets/fonts/Cinzel-Regular.ttf")
    }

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


        Rectangle {
            id: passwordBox
            anchors.centerIn: parent   // centers it on screen
            //anchors.horizontalCenterOffset: -400
            width: parent.width
            height: 100
            color: "transparent"       // transparent background
            border.color: "#80ffffff"  // optional outline; use border.width: 0 for none
            border.width: 0
            radius: 4

            TextInput {
                id: password
                anchors.fill: parent
                anchors.margins: 10
                color: "white"
                font.pixelSize: 64
                echoMode: TextInput.Password
                passwordCharacter: "•"
                verticalAlignment: TextInput.AlignVCenter
                horizontalAlignment: TextInput.AlignHCenter
                clip: true
                focus: true

                onAccepted: sddm.login(userPicker.selectedUser, password.text, sessionIndex)

                layer.enabled: true
                layer.effect: DropShadow {
                    horizontalOffset: 0
                    verticalOffset: 0
                    radius: 16
                    samples: 17          // keep >= 1 + radius*2
                    color: "#99000000"   // semi-transparent black
                }
            }
        }

        Text {
            id: errorMessage
            anchors.top: passwordBox.bottom
            anchors.topMargin: 8
            anchors.horizontalCenter: parent.horizontalCenter
            width: passwordBox.width
            color: "red"
            font.pixelSize: 12
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
        }

        Clock {
            id: clock
            anchors.margins: 24
            anchors.top: parent.top; anchors.left: parent.left

            color: "white"
            timeFont.family: container.displayFont
            dateFont.family: container.displayFont
            dateFont.letterSpacing: 4
        }

        Row {
            id: bottom_row
            anchors.bottom: parent.bottom
            width: parent.width
            height: 48

            Row {
                id: userPicker
                spacing: 8

                // Debug: set to true to use mock data, false to use the real SDDM userModel.
                readonly property bool debugUsers: false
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
                    font.family: container.displayFont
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
