import QtQuick 2.0
import QtQuick.Controls 2.5
import QtQuick.Layouts 1.1
import org.kde.kirigami 2.4 as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_menuBarWidth: menuBarWidthSpinBox.value
    property alias cfg_showFauxMenu: showFauxMenuCheckBox.checked
    property alias cfg_showFileMenu: showFileMenuCheckBox.checked
    property alias cfg_showEditMenu: showEditMenuCheckBox.checked
    property alias cfg_showWindowMenu: showWindowMenuCheckBox.checked
    property alias cfg_showViewMenu: showViewMenuCheckBox.checked
    property alias cfg_showGoMenu: showGoMenuCheckBox.checked
    property alias cfg_showHelpMenu: showHelpMenuCheckBox.checked
    

    SpinBox {
        id: menuBarWidthSpinBox
        Kirigami.FormData.label: i18n("Menu bar width:")
        from: 50
        to: 2000
    }

    CheckBox {
        id: showFauxMenuCheckBox
        text: i18n("Show Faux Menu")
    }

    CheckBox {
        id: showFileMenuCheckBox
        text: i18n("Show File Menu")
    }

    CheckBox {
        id: showEditMenuCheckBox
        text: i18n("Show Edit Menu")
    }

    CheckBox {
        id: showWindowMenuCheckBox
        text: i18n("Show Window Menu")
    }

    CheckBox {
        id: showViewMenuCheckBox
        text: i18n("Show View Menu")
    }

    CheckBox {
        id: showGoMenuCheckBox
        text: i18n("Show Go Menu")
    }

    CheckBox {
        id: showHelpMenuCheckBox
        text: i18n("Show Help Menu")
    }   
}
