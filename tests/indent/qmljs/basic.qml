import QtQuick 2.15

Rectangle {
    id: root
    width: 200
    property int count: 0

    signal clicked(int x)

    function increment(step) {
        if (step > 0) {
            count += step
        } else {
            count = 0
        }
        return count
    }

    Text {
        anchors.centerIn: parent
        text: "count: " + root.count
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            root.increment(1)
        }
    }

    states: [
        State {
            name: "big"
        }
    ]
}
