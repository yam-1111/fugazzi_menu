import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC3
import org.kde.plasma.plasma5support as P5Support
import org.kde.taskmanager as TaskManager

PlasmoidItem {
    id: root

    // EDIT THIS LINE to change the text color of the menu buttons:
    readonly property color menuColor: "red" 
    property int activeWindowCount: 0
    property bool showFauxMenu: activeWindowCount === 0

    property int menuBarWidth: Plasmoid.configuration.menuBarWidth
    property bool showFileMenu: Plasmoid.configuration.showFileMenu
    property bool showEditMenu: Plasmoid.configuration.showEditMenu
    property bool showWindowMenu: Plasmoid.configuration.showWindowMenu
    property bool showViewMenu: Plasmoid.configuration.showViewMenu
    property bool showGoMenu: Plasmoid.configuration.showGoMenu
    property bool showHelpMenu: Plasmoid.configuration.showHelpMenu

    preferredRepresentation: fullRepresentation

    Item {
        id: logicContainer
        visible: true 

        TaskManager.TasksModel {
            id: tasksModel
            virtualDesktop: TaskManager.VirtualDesktopInfo.currentDesktop
            activity: TaskManager.ActivityInfo.currentActivity
            groupMode: TaskManager.TasksModel.GroupDisabled
        }
        
        Repeater {
            model: tasksModel
            delegate: Item {
                id: taskDelegate

                property bool currentlyContributing: false
                property bool isActive: model.IsActive

                function updateStatus() {
                    if (isActive && !currentlyContributing) {
                        root.activeWindowCount++;
                        currentlyContributing = true;
                    } 
                    else if (!isActive && currentlyContributing) {
                        root.activeWindowCount = Math.max(0, root.activeWindowCount - 1);
                        currentlyContributing = false;
                    }
                }
                
                onIsActiveChanged: updateStatus()
                Component.onCompleted: updateStatus()

                Component.onDestruction: {
                    if (currentlyContributing) {
                        root.activeWindowCount = Math.max(0, root.activeWindowCount - 1);
                    }
                }
            }
        }
    }

    fullRepresentation: Item {
        Layout.preferredWidth: root.showFauxMenu ? 350 : 0
        Layout.preferredHeight: 30
        clip: true

        opacity: root.showFauxMenu ? 1.0 : 0.0
        visible: root.showFauxMenu 

        Behavior on opacity { NumberAnimation { duration: 150 } }

    P5Support.DataSource {
        id: executable
        engine: "executable"
        connectedSources: []
        onNewData: function(sourceName, data) {
            disconnectSource(sourceName)
        }
        function exec(cmd) {
            connectSource(cmd)
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0
        palette.buttonText: root.menuColor
        palette.windowText: root.menuColor
        palette.text: root.menuColor
        palette.highlightedText: root.menuColor

        // 1. File Auto-action / Menu
        PC3.Button {
            visible: root.showFileMenu
            text: i18n("File")
            Layout.fillHeight: true
            flat: true
            onClicked: fileMenu.open()

            PC3.Menu {
                id: fileMenu
                y: parent.height

                PC3.MenuItem {
                    text: i18n("Open Dolphin")
                    icon.name: "system-file-manager"
                    onTriggered: executable.exec("dolphin ~")
                }
                PC3.MenuItem {
                    text: i18n("New Folder on Desktop")
                    icon.name: "folder-new"
                    onTriggered: executable.exec("mkdir -p ~/Desktop/NewFolder")
                }
            }
        }

        // 2. Edit Menu
        PC3.Button {
            visible: root.showEditMenu
            text: i18n("Edit")
            Layout.fillHeight: true
            flat: true
            onClicked: editMenu.open()

            PC3.Menu {
                id: editMenu
                y: parent.height

                PC3.MenuItem {
                    text: i18n("Cut")
                    icon.name: "edit-cut"
                    onTriggered: executable.exec("xdotool key ctrl+x")
                }
                PC3.MenuItem {
                    text: i18n("Copy")
                    icon.name: "edit-copy"
                    onTriggered: executable.exec("xdotool key ctrl+c")
                }
                PC3.MenuItem {
                    text: i18n("Paste")
                    icon.name: "edit-paste"
                    onTriggered: executable.exec("xdotool key ctrl+v")
                }
            }
        }

        // 3. View Auto-action
        PC3.Button {
            visible: root.showViewMenu
            text: i18n("View")
            Layout.fillHeight: true
            flat: true
            onClicked: executable.exec("dolphin 'recent://'")
        }

        // 4. Go Auto-action
        PC3.Button {
            visible: root.showGoMenu
            text: i18n("Go")
            Layout.fillHeight: true
            flat: true
            onClicked: executable.exec("krunner")
        }

        // 5. Window Menu
        PC3.Button {
            visible: root.showWindowMenu
            text: i18n("Window")
            Layout.fillHeight: true
            flat: true
            onClicked: windowMenu.open()

            PC3.Menu {
                id: windowMenu
                y: parent.height

                PC3.MenuItem {
                    text: i18n("Overview")
                    icon.name: "view-preview"
                    onTriggered: executable.exec("qdbus org.kde.kglobalaccel /component/kwin invokeShortcut 'Overview'")
                }
                PC3.MenuItem {
                    text: i18n("Minimize All")
                    icon.name: "window-minimize-all"
                    onTriggered: executable.exec("qdbus org.kde.kglobalaccel /component/kwin invokeShortcut 'Minimize All'")
                }
            }
        }

        // 6. Help Auto-action
        PC3.Button {
            visible: root.showHelpMenu
            text: i18n("Help")
            Layout.fillHeight: true
            flat: true
            onClicked: executable.exec("systemsettings")
        }

        Item {
            Layout.fillWidth: true
        }
    }
}

}
