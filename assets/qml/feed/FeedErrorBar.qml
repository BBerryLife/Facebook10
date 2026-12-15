import bb.cascades 1.0
import "../controls"
import "../.."

CustomContainer {
    visible: false
    horizontalAlignment: HorizontalAlignment.Fill
    minHeight: conMan.source.getPropertyByName("feedErrorBarHeight")
    
    property alias text: label.text
    
    attachedObjects: ConstantsManager { id: conMan }
    
    background: Color.create("#333333")

    layout: DockLayout {}
        
    Label {
        id: label
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        textStyle.color: Color.White
        multiline: true
        text: qsTrId("no_internet_connection__login_error_dialog_title_shown_when_the_device_is_not_connected_to_the_internet_at_all")
    }
}
