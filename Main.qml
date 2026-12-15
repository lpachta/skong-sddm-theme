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

    /*
    Image {
        id: background
        anchors.fill: parent
        source: "./background.png"
        fillMode: Image.PreserveAspectCrop
    }
    */

    /*
    Text {
        id: helloText
        text: "Hello world!"
        y: 30
        anchors.horizontalCenter: page.horizontalCenter
        font.pointSize: 64
        font.family: "cinzel"
        color: "#FFFFFF"
    }

    DropShadow {
        anchors.fill: helloText
        radius: 8.0
        color: "#000000"
        source: helloText
    }
    */

    Clock {
        id: clock
        anchors.margins: 24
        anchors.top: parent.top; anchors.left: parent.left 

        color: "white"
        timeFont.family: "cinzel"
        dateFont.family: "cinzel"
        dateFont.letterSpacing: 4
    }
}
