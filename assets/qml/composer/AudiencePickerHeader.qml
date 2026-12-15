import bb.cascades 1.0
import "../.."

Container {
    attachedObjects: ConstantsManager { id: conMan }
    
    minHeight:       conMan.source.getPropertyByName("composerHeaderHeight")
    preferredHeight: conMan.source.getPropertyByName("composerHeaderHeight")
    maxHeight:       conMan.source.getPropertyByName("composerHeaderHeight")
    
    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.create("#e0e3ea")
 	
 	layout: StackLayout {
 	    orientation: LayoutOrientation.LeftToRight
 	}
 	
    Container {
        leftPadding: 25
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
	    verticalAlignment: VerticalAlignment.Center
        
        Label {
            objectName: "audienceGroupTitleLabel"
            text: qsTrId("audience")
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: Color.create("#878b93")
        }
    }
}
