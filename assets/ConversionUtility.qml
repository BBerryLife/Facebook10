import bb.cascades 1.0

Container {
    attachedObjects: DisplayDimensions { id: dd }
    
    function scale(propertyValue) { 
        return dd.scalingFactor * propertyValue;
    }           
}
