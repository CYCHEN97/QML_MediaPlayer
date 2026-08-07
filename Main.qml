import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick.Dialogs

Window {
    id: mainWindow
    width: 1280
    height: 720
    visible: true
    title: "4K Multi-Stream Player"
    color: "#111"

    // 存储视频路径的列表
    ListModel {
        id: videoModel
    }

    // --- 文件选择对话框 ---
    FileDialog {
        id: fileDialog
        title: "选择视频文件"
        currentFolder: StandardPaths.writableLocation(StandardPaths.MoviesLocation)
        nameFilters: ["视频文件 (*.mp4 *.mkv *.avi *.mov)", "所有文件 (*)"]
        onAccepted: {
            // 将选中的视频添加到列表中
            videoModel.append({"videoPath": selectedFile})
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // --- 顶部工具栏 ---
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            color: "#222"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                spacing: 15

                Button {
                    text: "添加视频"
                    onClicked: fileDialog.open()
                }

                Button {
                    text: "清空所有"
                    onClicked: videoModel.clear()
                }

                Button {
                    text: mainWindow.visibility === Window.FullScreen ? "退出全屏" : "全屏模式"
                    onClicked: {
                        if (mainWindow.visibility === Window.FullScreen)
                            mainWindow.showNormal()
                        else
                            mainWindow.showFullScreen()
                    }
                }

                Text {
                    text: "当前画面数: " + videoModel.count
                    color: "white"
                }

                Item { Layout.fillWidth: true }
            }
        }

        // --- 视频展示网格 ---
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            GridLayout {
                id: videoGrid
                anchors.fill: parent
                anchors.margins: 5

                // 算法：根据视频数量动态计算行列数
                columns: Math.ceil(Math.sqrt(videoModel.count))
                rows: Math.ceil(videoModel.count / columns)

                // 修复：将 spacing 改为以下两个属性
                rowSpacing: 5
                columnSpacing: 5

                Repeater {
                    model: videoModel
                    delegate: VideoTile {
                        // 注意：Layout 属性必须写在 delegate 的根节点上
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        source: model.videoPath
                    }
                }
            }

            // 无视频时的提示
            Text {
                anchors.centerIn: parent
                text: "请点击上方按钮添加视频"
                color: "#444"
                font.pixelSize: 24
                visible: videoModel.count === 0
            }
        }
    }

    // 全屏快捷键：Esc 退出全屏
    Shortcut {
        sequence: "Escape"
        onActivated: mainWindow.showNormal()
    }
}