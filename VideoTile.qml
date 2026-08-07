import QtQuick
import QtMultimedia
import QtQuick.Layouts

Item {
    id: tile
    property alias source: mediaPlayer.source

    // 每一个 Tile 拥有独立的播放器
    MediaPlayer {
        id: mediaPlayer
        videoOutput: videoOutput
        audioOutput: AudioOutput {
            muted: false // 多画面时可以根据逻辑静音非选中的画面
            volume: 0.5
        }
        loops: MediaPlayer.Infinite
    }

    VideoOutput {
        id: videoOutput
        anchors.fill: parent
        fillMode: VideoOutput.PreserveAspectFit

        // 装饰边框
        Rectangle {
            anchors.fill: parent
            color: "transparent"
            border.color: "#2078FF"
            border.width: mediaPlayer.playbackState === MediaPlayer.PlayingState ? 2 : 0
        }
    }

    Component.onCompleted: mediaPlayer.play()

    // 鼠标交互：点击暂停/播放
    MouseArea {
        anchors.fill: parent
        onClicked: {
            if (mediaPlayer.playbackState === MediaPlayer.PlayingState)
                mediaPlayer.pause()
            else
                mediaPlayer.play()
        }
    }
}