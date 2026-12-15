import bb.cascades 1.2

Container {

	id: toggleWhole

	property alias text: label.text
	property alias checked: toggle.checked
	property alias toggleObjectName: toggle.objectName

	signal checkedChanged(bool checked)

	horizontalAlignment: HorizontalAlignment.Fill
	layout: DockLayout {}

	Label {
		id: label
		horizontalAlignment: HorizontalAlignment.Left
		verticalAlignment: VerticalAlignment.Center
		accessibilityMode: A11yMode.Collapsed
	}

	ToggleButton {
		id: toggle
		horizontalAlignment: HorizontalAlignment.Right
		verticalAlignment: VerticalAlignment.Center
		accessibilityMode: A11yMode.Collapsed

		onCreationCompleted: {
		    checkedChanged.connect(toggleWhole.checkedChanged)
		}
	}

	accessibility: CustomA11yObject {
		role: A11yRole.ToggleButton
		name: label.text
		state {
			checkable: true
			checked: toggle.checked
		}

		ComponentA11ySpecialization {
			onActivationRequested: {
				if (event.type == A11yComponentActivationType.Tap) {
					toggle.checked = ! (toggle.checked)
				}
			}
		}
	}
}