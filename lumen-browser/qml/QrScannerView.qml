import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs

Item {
  id: root

  property bool activeCamera: true
  property int currentCamIndex: 0
  property bool torchOn: false
  property bool fallbackMode: false
  property bool initializedBackCam: false
  property bool cameraAvailable: false
  property string statusText: "Наведите камеру на код"

  readonly property bool canUseCamera: (typeof lumenBridge.qrCameraSupported === "function")
                                       ? lumenBridge.qrCameraSupported()
                                       : false

  readonly property int cameraCount: 0
  readonly property bool hasTorch: false

  property string currentFolder: ""
  property var folderList: []
  property var imageList: []
  property bool scanning: false
  property bool deleteMode: false
  property var selectedForDelete: ({})

  function selectBackCamera() {}
  function toggleTorch() {}
  function switchCamera() {}

  function refreshFolders() {
    if (typeof lumenBridge.listImageFolders === "function")
      folderList = lumenBridge.listImageFolders()
    else
      folderList = []
    if (folderList.length && !currentFolder)
      currentFolder = folderList[0].path
  }

  function refreshImages() {
    if (!currentFolder || typeof lumenBridge.listImages !== "function") {
      imageList = []
      return
    }
    imageList = lumenBridge.listImages(currentFolder, 200)
  }

  function openFolder(path) {
    currentFolder = path
    deleteMode = false
    selectedForDelete = ({})
    refreshImages()
  }

  function scanPath(path) {
    if (!path || scanning) return
    scanning = true
    statusText = "Сканирование…"
    lumenBridge.scanImageFile(path)
  }

  function pickFromGallery() {
    fileDialog.open()
  }

  function toggleSelect(path) {
    var m = Object.assign({}, selectedForDelete)
    if (m[path])
      delete m[path]
    else
      m[path] = true
    selectedForDelete = m
  }

  function deleteSelected() {
    var keys = Object.keys(selectedForDelete)
    if (!keys.length) return
    var ok = 0
    for (var i = 0; i < keys.length; ++i) {
      if (lumenBridge.deleteFile(keys[i]))
        ++ok
    }
    selectedForDelete = ({})
    deleteMode = false
    statusText = ok > 0 ? ("Удалено: " + ok) : "Не удалось удалить"
    refreshImages()
  }

  function deleteOne(path) {
    if (!path) return
    if (lumenBridge.deleteFile(path)) {
      statusText = "Файл удалён"
      refreshImages()
    } else {
      statusText = "Не удалось удалить"
    }
  }

  FileDialog {
    id: fileDialog
    title: "Фото QR / штрихкода"
    nameFilters: [ "Изображения (*.png *.jpg *.jpeg *.bmp *.webp *.gif)", "Все файлы (*)" ]
    fileMode: FileDialog.OpenFile
    onAccepted: {
      var path = ""
      if (selectedFile !== undefined && selectedFile.toString)
        path = selectedFile.toString()
      else if (fileUrl !== undefined)
        path = fileUrl.toString()
      if (path.length)
        root.scanPath(path)
    }
  }

  // ========== GALLERY / FILE BROWSER ==========
  Rectangle {
    anchors.fill: parent
    color: "#0b0e14"

    ColumnLayout {
      anchors.fill: parent
      anchors.margins: 12
      spacing: 10

      RowLayout {
        Layout.fillWidth: true
        spacing: 8

        Text {
          text: "Сканер QR / штрихкодов"
          color: "#e2e8f0"
          font.pixelSize: 16
          font.bold: true
          Layout.fillWidth: true
          elide: Text.ElideRight
        }

        Button {
          text: deleteMode ? "Готово" : "Удалить"
          flat: true
          implicitHeight: 36
          onClicked: {
            if (deleteMode) {
              if (Object.keys(selectedForDelete).length)
                deleteSelected()
              else {
                deleteMode = false
                selectedForDelete = ({})
              }
            } else {
              deleteMode = true
              selectedForDelete = ({})
              statusText = "Отметьте фото для удаления"
            }
          }
        }
      }

      Text {
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
        color: scanning ? "#fbbf24" : "#94a3b8"
        font.pixelSize: 13
        text: root.statusText
      }

      Flickable {
        Layout.fillWidth: true
        Layout.preferredHeight: 40
        contentWidth: folderRow.implicitWidth
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.HorizontalFlick

        Row {
          id: folderRow
          spacing: 8
          Repeater {
            model: root.folderList
            delegate: Rectangle {
              height: 36
              width: folderLbl.implicitWidth + 20
              radius: 18
              color: modelData.path === root.currentFolder ? "#1d4ed8" : "#1e293b"
              border.color: modelData.path === root.currentFolder ? "#3b82f6" : "#334155"
              border.width: 1
              Text {
                id: folderLbl
                anchors.centerIn: parent
                text: modelData.label
                color: "#e2e8f0"
                font.pixelSize: 12
                font.bold: modelData.path === root.currentFolder
              }
              MouseArea {
                anchors.fill: parent
                onClicked: root.openFolder(modelData.path)
              }
            }
          }
        }
      }

      GridView {
        id: grid
        Layout.fillWidth: true
        Layout.fillHeight: true
        cellWidth: Math.floor((width - 8) / 3)
        cellHeight: cellWidth
        clip: true
        model: root.imageList
        boundsBehavior: Flickable.StopAtBounds

        delegate: Item {
          width: grid.cellWidth
          height: grid.cellHeight

          Rectangle {
            anchors.fill: parent
            anchors.margins: 3
            radius: 10
            color: "#111827"
            border.color: root.deleteMode && root.selectedForDelete[modelData.path] ? "#ef4444" : "#1f2937"
            border.width: root.deleteMode && root.selectedForDelete[modelData.path] ? 2.5 : 1
            clip: true

            Image {
              anchors.fill: parent
              source: "file://" + modelData.path
              fillMode: Image.PreserveAspectCrop
              asynchronous: true
              cache: true
              sourceSize.width: 180
              sourceSize.height: 180
            }

            Rectangle {
              visible: root.deleteMode
              anchors.top: parent.top
              anchors.right: parent.right
              anchors.margins: 6
              width: 22
              height: 22
              radius: 11
              color: root.selectedForDelete[modelData.path] ? "#ef4444" : "#000000aa"
              border.color: "#ffffff"
              border.width: 1.5
              Text {
                anchors.centerIn: parent
                visible: root.selectedForDelete[modelData.path]
                text: "✓"
                color: "white"
                font.pixelSize: 12
                font.bold: true
              }
            }

            Rectangle {
              visible: !root.deleteMode
              anchors.top: parent.top
              anchors.right: parent.right
              anchors.margins: 4
              width: 26
              height: 26
              radius: 13
              color: "#99000000"
              Text {
                anchors.centerIn: parent
                text: "×"
                color: "#fca5a5"
                font.pixelSize: 18
                font.bold: true
              }
              MouseArea {
                anchors.fill: parent
                onClicked: root.deleteOne(modelData.path)
              }
            }

            MouseArea {
              anchors.fill: parent
              onClicked: {
                if (root.deleteMode)
                  root.toggleSelect(modelData.path)
                else
                  root.scanPath(modelData.path)
              }
              onPressAndHold: {
                root.deleteMode = true
                root.toggleSelect(modelData.path)
                root.statusText = "Отметьте фото для удаления"
              }
            }
          }
        }

        Text {
          anchors.centerIn: parent
          visible: root.imageList.length === 0
          color: "#64748b"
          font.pixelSize: 14
          horizontalAlignment: Text.AlignHCenter
          text: root.currentFolder
                ? "В этой папке нет фото\nВыберите другую или откройте файл"
                : "Нет доступных папок с фото"
        }
      }

      RowLayout {
        Layout.fillWidth: true
        spacing: 10

        Button {
          Layout.fillWidth: true
          Layout.preferredHeight: 48
          text: "Открыть файл…"
          onClicked: root.pickFromGallery()
        }

        Button {
          Layout.fillWidth: true
          Layout.preferredHeight: 48
          text: "Обновить"
          flat: true
          onClicked: {
            root.refreshFolders()
            root.refreshImages()
            root.statusText = "Список обновлён"
          }
        }
      }

      Text {
        Layout.fillWidth: true
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.WordWrap
        color: "#475569"
        font.pixelSize: 11
        text: "Живая камера недоступна на Ubuntu Touch (нет Qt Multimedia).\nСфотографируйте код системной камерой и выберите снимок здесь."
      }
    }
  }

  Connections {
    target: lumenBridge
    function onQrDecoded(text, format) {
      root.scanning = false
      if (text && text.length)
        root.statusText = "Найдено: " + (format || "код")
      else
        root.statusText = "Код не найден — выберите другое фото"
    }
    function onQrGrabFallbackRequested() {
      root.fallbackMode = true
    }
  }

  Component.onCompleted: {
    refreshFolders()
    refreshImages()
    statusText = "Выберите фото с QR или штрихкодом"
  }

  onCurrentFolderChanged: refreshImages()
  onActiveCameraChanged: {
    if (activeCamera) {
      refreshFolders()
      refreshImages()
    }
  }
}
