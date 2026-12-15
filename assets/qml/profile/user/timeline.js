function getAboutIcon(type) {
    if (type == "birthdate") {
        return "asset:///images/timeline/timeline_BylineIconBirthDate.png";
    } else if (type == "birthday") {
    	return "asset:///images/timeline/timeline_BylineIconBirthday.png";
    } else if (type == "blood_type") {
    	return "asset:///images/timeline/timeline_BylineIconBloodType.png";
    } else if (type == "current_city") {
    	return "asset:///images/timeline/timeline_BylineIconCurrentCity.png";
    } else if (type == "education") {
    	return "asset:///images/timeline/timeline_BylineIconEducation.png";
    } else if (type == "hometown") {
    	return "asset:///images/timeline/timeline_BylineIconHometown.png";
    } else if (type == "languages") {
    	return "asset:///images/timeline/timeline_BylineIconLanguages.png";
    } else if (type == "nearby") {
    	return "asset:///images/timeline/timeline_BylineIconNearby.png";
    } else if (type == "place") {
    	return "asset:///images/timeline/timeline_BylineIconPlace.png";
    } else if (type == "relationship") {
    	return "asset:///images/timeline/timeline_BylineIconRelationship.png";
    } else if (type == "work") {
    	return "asset:///images/timeline/timeline_BylineIconWork.png";
    } else {
    	return "";
    }
}
