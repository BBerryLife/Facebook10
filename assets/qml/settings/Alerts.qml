import bb.cascades 1.0

import "../navigation"
import "../lists"
import "../controls"

import "alerts.js" as Alerts


Container {
    id: root
    
    signal retry
    signal save(variant settings)
    
    property variant loadingOverlay : null
    property variant errorOverlay : null
    
    
    property variant navigationRight: BarButton {
        id: save
        
        title: qsTrId("save__")
        visible: false
        enabled: false
        
        onClicked: {
            var settings = {};
            var size = content.controls.length;

            for (var i = 0; i < size; i++) {
                var item = content.controls[i];
                if (item.changed == true) {
                    settings[item.type] = item.checked;
                }
            }
            
            root.save(settings);
        }
    }
    
    property variant navigationCenter: BarTitle {
        text: qsTrId("alerts")
    }
    
    function showLoading() {
        if (!loadingOverlay) {
            loadingOverlay = loadingDefinition.createObject();
            loadingOverlay.indicatorSize = 100;
        }
        
        root.remove(loadingOverlay);
        root.add(loadingOverlay);
        
        hideError();
    }
    
    function hideLoading() {
        if (loadingOverlay) {
            root.remove(loadingOverlay);
            loadingOverlay.destroy();
            loadingOverlay = null;
        }
    }
    
    function showError(type) {
        if (!errorOverlay) {
            errorOverlay = errorDefinition.createObject();
            errorOverlay.retry.connect(root.retry);
        }
        
        errorOverlay.setError(type);
        
        root.remove(errorOverlay);
        root.add(errorOverlay);
        
        hideLoading();
    }
    
    function hideError() {
        if (errorOverlay) {
            root.remove(errorOverlay);
            errorOverlay.destroy();
            errorOverlay = null;
        }
    }

    function updateAlerts(result) {
        var size = content.controls.length;

        for (var i = 0; i < size; i++) {
            var item = content.controls[i];
            item.checked = result.push[item.type] == true;
            item.changed = false;
        }

        save.enabled = false;
        save.visible = true;
        hideLoading();
    }

    function saved() {
        var size = content.controls.length;

        for (var i = 0; i < size; i++) {
            var item = content.controls[i];
            item.changed = false;
        }

        save.enabled = false;
    }

    attachedObjects: [
        ComponentDefinition {
            id: loadingDefinition
            LoadingOverlay {

            }
        },
        ComponentDefinition {
            id: errorDefinition
            ErrorOverlay {

            }
        },
        ComponentDefinition {
            id: checkbox
            Container {
                id: check
                property string type;
                property alias text : label.text
                property alias checked : box.checked
                property bool changed: false
                
                topMargin: 30
                bottomMargin: 20
                
                Container {
                    layout : StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    
                    Label {
                        id: label
                        verticalAlignment: VerticalAlignment.Center
                        
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: 7
                        textStyle.color: Color.create("#333333")
                    }
                    
                    CheckBox {
                        id: box
                        onCheckedChanged: {
                            save.enabled = true;
                            check.changed = true;
                        }
                    }
                }
                
            }
        }
    ]

    onCreationCompleted: {
        var types = Alerts.types;
        
        for (var key in types) {
            var alert = checkbox.createObject();
            alert.type = key;
            alert.text = types[key];
            content.add(alert);
        }
        
        showLoading();
    }
    
    layout : DockLayout {
        
    }

    ScrollView {
        content : Container {
            id: content
            topPadding:   40
            rightPadding: 40
            leftPadding:  40
            bottomPadding: 40
        }
    }
}