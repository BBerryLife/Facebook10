import bb.cascades 1.4
import "fbconstants.js" as Constants


Page {
     
    Container {
        background: Color.create(Constants.COMPOSER_BACKGROUND_COLOR)
        layout: StackLayout {
        }

        NotificationsHeader {
        }
   
        Container {
           id: outerContainer
           objectName: "outerContainer"
           
           layout: DockLayout { 
           }
           
           ScrollView {     
               id: scrollView     
               scrollViewProperties 
               {         
                   scrollMode: ScrollMode.Vertical     
               }
   	           Container {
   	               objectName: "mainPanel"
	   	           minHeight: ui.du(115.0)
	               layout: StackLayout {
	   	           }
	   
         	       Container { // This nested stacklayout exists purely for adding padding
	                   topPadding: ui.du(0.5)
	                   leftPadding: topPadding
	                   rightPadding: topPadding
	                       
	                   layout: StackLayout {
	                   }
	                   
	                   TextArea {
	                       id: friendRequestConfirmedTxt
	                       editable: false
	                       text: _friendRequestConfirmedTxt
                           backgroundVisible: false
                       }
	   	           }
               }            
           }
       }
   }
}