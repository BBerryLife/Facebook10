import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    function testLookAndFeel() {
        title.text = "Derek Hodgson and Lorraine Fisher also commented on Derek Hodgson's The Family - Volume 6 album.";    
    }
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    verticalAlignment: VerticalAlignment.Fill
    
    ScrollView {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            topPadding: 28
            bottomPadding: 28
            leftPadding: 28
            rightPadding: leftPadding
            
            Container {
                background: Color.create(Constants.POST_BORDER_COLOR)
                clipContentToBounds: false
                horizontalAlignment: HorizontalAlignment.Fill
                
                leftPadding: 1
                rightPadding: 1
                topPadding: 1
                bottomPadding: 1
                
                Container {
                    background: Color.White
                    leftPadding: 28
                    topPadding: leftPadding
                    rightPadding: leftPadding
                    bottomPadding: leftPadding
                    
                    horizontalAlignment: HorizontalAlignment.Fill
                    
                    Label {
                        id: title
                        objectName: "title"
                        text: "Title"
                        // text: "Title"
                        textStyle.base: helloTextStyle.style
                        multiline: true
                        
                        attachedObjects: [
                            // Non UI objects are specified as attached objects
                            TextStyleDefinition {
                                // A text style definition for the Hello Cascades text, specifying
                                // the font (we want it big) and changing the color to a stylish gray
                                id: helloTextStyle
                                base: SystemDefaults.TextStyles.TitleText
                                color: Color.create(Constants.TEXT_COLOR)
                            }
                        ]                        
                    }
                
                }
            }            
        }
    }
}
