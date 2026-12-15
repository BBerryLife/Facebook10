import bb.cascades 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

CustomContainer {
    id: root
    
    property string name: "Some Long Album Name to Fill Stuff"
    property string count: "7" 
    property alias privacyImageSource: privacyImage.imageSource
    property bool isSelected: false
    property bool isUpload: false
    property bool isEditable: false
    property string objectId;
    a11yConsumeEvent: false
    
    signal renameAlbumClicked(string objectId,string name);
    signal deleteAlbumClicked(string objectId);    
    signal editableIconClicked(string objectId,string name);
    
    background: {
        if (isClicked) {
            Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT)
        } else if (isSelected) {
            Color.create("#F0F3FF")
        } else {
            Color.White
        }
    }
    
    function formatNameString() {
        if(!isUpload) {
            return root.name + " (" + root.count + ")";
        } else {
            return "";
        }
    }
    
    attachedObjects: ConstantsManager { id: conMan }
    
    CustomDivider {
    }
    
    Container {
        objectName:"albumCellContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        Container {
            id:albumCell
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            ImageView { objectName: "coverPhotoView"
                imageSource: "asset:///images/albumPlaceholder.png"
                
                minWidth:        conMan.source.getPropertyByName("albumCellSize")
                preferredWidth:  conMan.source.getPropertyByName("albumCellSize")
                maxWidth:        conMan.source.getPropertyByName("albumCellSize")
                minHeight:       conMan.source.getPropertyByName("albumCellSize")
                preferredHeight: conMan.source.getPropertyByName("albumCellSize")
                maxHeight:       conMan.source.getPropertyByName("albumCellSize")
                
                scalingMethod: ScalingMethod.AspectFill
            }
            
            Container {
                leftPadding: 10
                verticalAlignment: VerticalAlignment.Center

                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }

                Label {
                    id: nameLabel
                    
                    text:{
                        if(!isUpload) {
                            root.isClicked ? "<html>" + root.name + " <span style=\"font-weight:400; color: #FFFFFF;font-size:8pt\"> (" + root.count + ")</span></html>" :
                            "<html>" + root.name + " <span style=\"font-weight:400; color: #808080;font-size:8pt\"> (" + root.count + ")</span></html>"
                        } else {
                            "<html>" + root.name + "</html>"
                        }
                    }
                    multiline: !isUpload
                    
                    textStyle.color: root.isClicked ? Color.White : Color.Black
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 8
                    textStyle.fontWeight: FontWeight.W500
                    bottomMargin: 0
                }

                Container {
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Label {
                        id: countLabel

                        visible: isUpload

                        text: root.count

                        textStyle.color: root.isClicked ? Color.White : Color.create("#808080")
                        textStyle.fontWeight: FontWeight.Default
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: 7

                        rightMargin: 10
                    }
                    ImageView {
                        id: privacyImage
                        objectName: "privacyImageView"

                        visible: isUpload

                        imageSource: "asset:///images/composer/audience_friends.png"

                        verticalAlignment: VerticalAlignment.Center

                        minHeight: 25
                        preferredHeight: 25
                        maxHeight: 25

                        minWidth: 30
                        preferredWidth: 30
                        maxWidth: 30
                    }
                }
            }

            ImageView { id: checkMark
                visible: isSelected
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("defaultCheckmarkSize")
                preferredHeight: conMan.source.getPropertyByName("defaultCheckmarkSize")
                imageSource: "asset:///images/checkmark.png"
            }

            onCreationCompleted: {
                compatibilityManager.setFocusable(albumCell, true);
                compatibilityManager.setNavigationRight(albumCell, chevron);
            }
        }
        

        ImageView {
             id: chevron
             objectName: "chevron"
             verticalAlignment: VerticalAlignment.Center
             visible: isEditable
             minWidth: conMan.source.getPropertyByName("sidebarItemIconSize")
             maxWidth: conMan.source.getPropertyByName("sidebarItemIconSize")
             preferredWidth: conMan.source.getPropertyByName("sidebarItemIconSize")
             minHeight: conMan.source.getPropertyByName("sidebarItemIconSize")
             maxHeight: conMan.source.getPropertyByName("sidebarItemIconSize")
             preferredHeight: conMan.source.getPropertyByName("sidebarItemIconSize")
             imageSource: "asset:///images/sidebar/FBBookmarkDefault.png"
             scalingMethod: ScalingMethod.AspectFill
             
             gestureHandlers: [
                 TapHandler { id: tapHandler
                     onTapped: {
                         root.editableIconClicked(root.objectId,root.name);
                     }
                 },
                 LongPressHandler {
                     onLongPressed: {
                         root.editableIconClicked(root.objectId,root.name);
                     }
                 }
             ]
             
             onCreationCompleted: {
                 compatibilityManager.setFocusable(chevron, true);
                 compatibilityManager.setNavigationLeft(chevron, albumCell);
             }
        }
    }
    
    CustomDivider {}   
}

