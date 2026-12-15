// We comment this out so translations work (fixed in Qt 5.0)
//.pragma library

var network = {
    imageSource: "asset:///images/error/network_error_icon.png",
    text : qsTrId("no_internet_connection__login_error_dialog_title_shown_when_the_device_is_not_connected_to_the_internet_at_all"),
    retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
    retryVisible : true
};

var operation_timeout = {
		imageSource: "asset:///images/error/network_error_icon.png",
		text : qsTrId("failed_to_get_a_response_please_try_again_later"),
		retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
		retryVisible : true
};

var facebook = {
	imageSource: "",
	text : qsTrId("an_error_occurred_on_the_facebook_server_please_try_again_later"),
	retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
	retryVisible : true
};

var no_feed_stories = {
	imageSource: "",
	text : qsTrId("facebook_did_not_return_any_stories"),
	retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
	retryVisible : true
};

var no_messages = {
    imageSource: "",
    text : qsTrId("no_messages"),
    retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
    retryVisible : true
};

var no_posts = {
	imageSource: "asset:///images/error/no_posts_error_icon.png",
	text : qsTrId("add_friends_to_see_their_photos_and_posts_here"),
	retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
	retryVisible : true
};

var no_notifications = {
	imageSource: "",
	text : qsTrId("no_notifications"),
    retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
	retryVisible : true
};

var notifications = {
	imageSource: "",
	text : qsTrId("cannot_retrieve_the_notifications_please_try_again_later"),
    retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
	retryVisible : true
};

var no_friend_requests = {
	imageSource: "",
	text : qsTrId("no_friend_requests"),
	retryText : "",
	retryVisible : false
};

var no_pokes = {
	imageSource: "asset:///images/poke.png",
	text : qsTrId("no_pokes"),
	retryText : "",
	retryVisible : false
};

var friend_requests = {
	imageSource: "",
	text : qsTrId("error_loading_friend_requests_please_try_again_later"),
	retryText : "",
	retryVisible : false
};

var location_disabled = {
	imageSource: "asset:///images/error/places_error_icon.png",
	text : qsTrId("to_explore_places_nearby_location_must_be_turned_on"),
	retryText : qsTrId("location_settings"),
	retryVisible : true
};

var location_not_found = {
	imageSource: "asset:///images/error/places_error_icon.png",
	text : qsTrId("sorry_your_location_cant_be_identified_accurately_enough_please_try_again_later"),
	retryText : qsTrId("sorry_your_location_cant_be_identified_accurately_enough_please_try_again_later"),
	retryVisible : false
};

var location_permission_blocked = {
	imageSource: "asset:///images/error/places_error_icon.png",
	text : qsTrId("you_do_not_have_permission_to_access_device_location"),
	retryText : "",
	retryVisible : false
};

var cannot_load_albums = {
	imageSource: "",
	text : qsTrId("couldnt_load_albums"),
	retryText : "",
	retryVisible : false
};

var no_albums_found = {
	imageSource: "",
	text : qsTrId("no_albums_found"),
	retryText : "",
	retryVisible : false
};

var no_event = {
	imageSource: "",
	text : qsTrId("this_event_could_not_be_loaded"),
	retryText : "",
	retryVisible : false
};

var no_group = {
	imageSource: "",
	text : qsTrId("this_group_could_not_be_loaded"),
	retryText : "",
	retryVisible : false
};

var post_not_found = {
	imageSource: "",
	text : qsTrId("this_post_could_not_be_loaded"),
	retryText : "",
	retryVisible : false
};

var no_about_info = {
	imageSource: "",
	text : qsTrId("page_info_not_found"),
	retryText: "",
	retryVisible : false
};

var no_photos = {
	imageSource: "asset:///images/error/no_photos_error_icon.png",
	text : qsTrId("no_photos_to_show"),
	retryText : "",
	retryVisible : false
};

var no_users_found = {
	imageSource: "asset:///images/error/friends_error_icon.png",
	text: qsTrId("no_users_found"),
	retryText: "",
	retryVisible: false
};

var no_friends_to_show = {
	imageSource: "asset:///images/error/friends_error_icon.png",
	text: qsTrId("no_friends_to_show"),
	retryText: "",
	retryVisible: false
};

var unknown = {
    imageSource: "",
    text : qsTrId("sorry_an_unexpected_error_occurred_please_try_again_later"),
    retryText : qsTrId("tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation"),
    retryVisible : true
};

var unknown_noretry = {
    imageSource: "",
    text : qsTrId("sorry_an_unexpected_error_occurred_please_try_again_later"),
    retryText : "",
    retryVisible : false
};

function getBundle(type) {
    if (type == "network") {
        return network;
    } else if (type == "operation timeout") {
    	return operation_timeout;
    } else if (type == "facebook") {
        return facebook;
    } else if (type == "no messages") {
    	return no_messages;
    } else if (type == "no posts") {
    	return no_posts;
    } else if (type == "no notifications") {
    	return no_notifications;
    } else if (type == "notifications") {
    	return notifications;
    } else if (type == "no friend requests") {
    	return no_friend_requests;
    } else if (type == "no pokes") {
    	return no_pokes;
	} else if (type == "friend requests") {
    	return friend_requests;
	} else if (type == "location disabled") {
		return location_disabled;
	} else if (type == "location not found") {
		return location_not_found;
	} else if (type == "location permission blocked") {
		return location_permission_blocked;
	} else if (type == "couldnt load albums") {
		return cannot_load_albums;
	} else if (type == "no albums found") {
		return no_albums_found;
	} else if (type == "no event") {
		return no_event;
	} else if (type == "no group") {
		return no_group;
	} else if (type == "no feed stories") {
		return no_feed_stories;
	} else if (type == "no about info") {
		return no_about_info;
	} else if (type == "no users found") {
		return no_users_found;
	} else if (type == "no friends to show") {
		return no_friends_to_show;
	} else if (type == "no photos") {
		return no_photos;
	} else if (type == "post not found") {
		return post_not_found;
	} else if (type == "unknown no retry") {
		return unknown_noretry;
	}

    return unknown;
}