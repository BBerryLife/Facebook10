import bb.cascades 1.4

Container {
    
    onCreationCompleted: {
        
		//= 1_person
		//: value: 1 person | description: 1 person, in reference to the number of people that did something [x_people_one]
		QT_TR_NOOP("1 person");
		//= __punctuation_comma_used_to_separate_entries_in_a_list_of_names_example_alice_bob_carol
		//: value: , | description: Punctuation (comma) used to separate entries in a list of names. Example: Alice, Bob, Carol
		QT_TR_NOOP(",");
		//= about
		//: value: About | description: [login_about]
		QT_TR_NOOP("About");
		//= about__user_profile_about_button_that_will_link_to_their_about_screen
		//: value: About | description: User profile about button that will link to their about screen
		QT_TR_NOOP("About");
		//= about_a_minute_ago
		//: value: about a minute ago | description: newsfeed story time display for recent story posting.  [time_about_a_minute_ago]
		QT_TR_NOOP("about a minute ago");
		//= about_user_name
		//: value: About {user_name} | description: The header for the About section of a user's profile.  {user_name} is the user's name
		QT_TR_NOOP("About %1");
		//= account
		//: value: Account | description: Bookmark group for account-related items (help, account settings, etc.) [account_bookmark_group]
		QT_TR_NOOP("Account");
		//= account_information_updated
		//: value: Account information updated. | description: Error message that the single sign on account is different than the application's
		QT_TR_NOOP("Account information updated.");
		//= account_settings__account_settings_bookmark_title
		//: value: Account Settings | description: Account Settings bookmark title
		QT_TR_NOOP("Account Settings");
		//= active_n_d_ago
		//: Abbreviated status text representing how many days ago a user was active, e.g. "active 5d ago" for 5 days ago. (Translate the d, do not translate the %Ln.)
		QT_TR_NOOP("active %Lnd ago","",count);
		//= active_n_h_ago
		//: Abbreviated status text representing how many hours ago a user was active, e.g. "active 5h ago" for 5 hours ago. (Translate the h, do not translate the %Ln.)
		QT_TR_NOOP("active %Lnh ago","",count);
		//= active_n_m_ago
		//: Abbreviated status text representing how many minutes ago a user was active, e.g. "active 5m ago" for 5 minutes ago. (Translate the m, do not translate the %Ln.)
		QT_TR_NOOP("active %Lnm ago","",count);
		//= active_now__presence_active_now_indicator_that_a_user_is_currently_active_on_web_or_mobile
		//: value: active now | description: [presence_active_now] indicator that a user is currently active, on web or mobile
		QT_TR_NOOP("active now");
		//= activities
		//: value: Activities | description: [profile_activities]
		QT_TR_NOOP("Activities");
		//= actor1_via_actor2
		//: value: {actor1} via {actor2} | description: A feed story title indicates that actor1 is re-sharing a post made by actor2, e.g. Tom White via The New York Times
		QT_TR_NOOP("%1 via %2");
		//= add__button_title
		//: value: Add | description: Button title
		QT_TR_NOOP("Add");
		//= add_a_caption_here
		//: value: Add a caption here | description: [upload_add_caption_here]
		QT_TR_NOOP("Add a caption here");
		//= add_an_account
		//: value: Add an Account | description: Button on Login Page to Launch the Accounts Screen
		QT_TR_NOOP("Add an Account");
		//= add_friend
		//: value: Add Friend | description: Label for the add friend button in the Timeline header
		QT_TR_NOOP("Add Friend");
		//= add_friends_to_see_their_photos_and_posts_here
		//: value: Add friends to see their photos and posts here. | description: No stories label for empty News Feed
		QT_TR_NOOP("Add friends to see their photos and posts here.");
		//= add_people
		//: Add people button for adding people to a group conversation.
		QT_TR_NOOP("Add People");
		//= album_title
		//: value: Album Title | description: Hint text in Create Album dialog
		QT_TR_NOOP("Album Title");
		//= albums
		//: value: Albums | description: tab label for tab that shows a user's albums
		QT_TR_NOOP("Albums");
		//= alert_event_invites
		//: value: Event invites | description: Alert name for when someone invites you to an event
		QT_TR_NOOP("Event invites");
		//= alert_friend_confirmations
		//: value: Friend confirmations | description: Alert friend confirmations
		QT_TR_NOOP("Friend confirmations");
		//= alert_friend_requests
		//: value: Friend requests | description: Alert friend requests
		QT_TR_NOOP("Friend requests");
		//= alert_messages
		//: value: Messages | description: Alert Messages
		QT_TR_NOOP("Messages");
		//= alert_settings
		//: value: Alert Settings | description: Sidebar button text that opens the alert settings page
		QT_TR_NOOP("Alert Settings");
		//= alerts
		//: value: Alerts | description: Title for the alerts section
		QT_TR_NOOP("Alerts");
		//= all
		//: value: All | description: Text that appears in the tab on the left of the multipicker. When the tab is clicked, all the photos from the local camera show up
		QT_TR_NOOP("All");
		//= all__referring_to_the_set_of_all_people_invited_to_an_event
		//: value: All | description: Referring to the set of all people invited to an event.
		QT_TR_NOOP("All");
		//= an_error_occurred_on_the_facebook_server_please_try_again_later
		//: Error string displayed when the Facebook API returns an error.
		QT_TR_NOOP("An error has occurred on the Facebook server. Please try again later.");
		//= an_error_occurred_while_responding_to_the_friend_request_please_try_again_later
		//: value: An error occurred while responding to the friend request. Please try again later. | description: Error message indicating friend request action failed. [requests_response_error]
		QT_TR_NOOP("An error occurred while responding to the friend request. Please try again later.");
		//= app
		//: value: App | description: Description for Application objects in search results
		QT_TR_NOOP("App");
		//= apps__apps_section_header
		//: value: Apps | description: Apps section header.
		QT_TR_NOOP("Apps");
		//= archive
		//: value: Archive | description: [thread_context_menu_archive_conversation] menu item for archiving a conversation
		QT_TR_NOOP("Archive");
		//= are_you_sure
		//: value: Are you sure? | description: Title for dialog that appears when discarding creation of a new event
		QT_TR_NOOP("Are you sure?");
		//= are_you_sure_you_want_to_cancel
		//: value: Are you sure you want to cancel? | description: Message that is displayed when user tries to quit the composer with changes
		QT_TR_NOOP("Are you sure you want to cancel?");
		//= are_you_sure_you_want_to_leave_this_conversation_you_will_no_longer_receive_new_messages__confirmation_dialog_message_for_leaving_a_thread
		//: value: Are you sure you want to leave this conversation? You will no longer receive new messages. | description: confirmation dialog message for leaving a thread
		QT_TR_NOOP("Are you sure you want to leave this conversation? You will no longer receive new messages.");
		//= at_placename
		//: value: At {place-name} | description: Label for when a user has selected a place to tag
		QT_TR_NOOP("At %1");
		//= at_placename__when_a_user_has_tagged_a_place_in_their_status
		//: value: at {place-name}. | description: when a user has tagged a place in their status
		QT_TR_NOOP("at %1.");
		//= athletes
		//: value: Athletes | description: Athletes string for profile about page
		QT_TR_NOOP("Athletes");
		//= audience
		//: value: Audience | description: section header for available privacy options
		QT_TR_NOOP("Audience");
		//= back
		//: value: Back | description: used to indicate back button  [back]
		QT_TR_NOOP("Back");
		//= back__generic_nav_bar_back_button
		//: value: Back | description: generic nav bar back button
		QT_TR_NOOP("Back");
		//= be_the_first_person_to_like_this
		//: value: Be the first person to like this. | description: Text shown next to posts that no one has liked yet.
		QT_TR_NOOP("Be the first person to like this.");
		//= born_on_date
		//: value: Born on {date} | description: Text to display on timeline to show when the user was born
		QT_TR_NOOP("Born on %1");
		//= cancel
		//: value: Cancel | description: Verb: Placed on a button that cancels an operation.  [cancel]
		QT_TR_NOOP("Cancel");
		//= cancel__dialog_cancel_cancel_button_on_generic_dialog
		//: value: Cancel | description: [dialog_cancel] cancel button on generic dialog
		QT_TR_NOOP("Cancel");
		//= cancel__title_for_generic_cancel_button
		//: value: Cancel | description: Title for generic Cancel button.
		QT_TR_NOOP("Cancel");
		//= cancel_title_for_generic_cancel_button_1
		//: value: Cancel | description: Title for generic Cancel button.
		QT_TR_NOOP("Cancel");
		//= cannot_retrieve_the_notifications_please_try_again_later
		//: value: Cannot retrieve the notifications. Please try again later. | description: [notifications_get_error]
		QT_TR_NOOP("Cannot retrieve the notifications. Please try again later.");
		//= capture_a_photo
		//: value: Capture a photo | description: Item choice for source of photo to be uploaded comes from camera.  [upload_photo_capture]
		QT_TR_NOOP("Capture a photo");
		//= capture_photo
		//: value: Capture Photo | description: Button to launch the camera to take a photo
		QT_TR_NOOP("Capture Photo");
		//= categories
		//: value: Categories | description: Title for a list of a place's categories
		QT_TR_NOOP("Categories");
		//= check_in__button_label_for_check_in_in_publisher
		//: value: Check In | description: Button label for check in in publisher
		QT_TR_NOOP("Check In");
		//= checkins_you_are_tagged_in
		//: value: Check-ins you are tagged in | description: Alert name for when you are tagged in check-ins
		QT_TR_NOOP("Check-ins you are tagged in");
		//= choose_friend
		//: value: Choose Friend | description: [single_friend_selector_title]
		QT_TR_NOOP("Choose Friend");
		//= choose_from_gallery
		//: value: Choose from Gallery | description: Item choice for source of photo to be uploaded comes from phone gallery. [upload_photo_choose]
		QT_TR_NOOP("Choose from Gallery");
		//= choose_from_gallery__label_for_menu_item_that_prompts_user_to_choose_a_video_from_gallery
		//: value: Choose from Gallery | description: Label for menu item that prompts user to choose a video from gallery
		QT_TR_NOOP("Choose from Gallery");
		//= choose_group
		//: value: Choose Group | description: [group_selector_title]
		QT_TR_NOOP("Choose Group");
		//= choose_page
		//: value: Choose Page | description:
		QT_TR_NOOP("Choose Page");
		//= close
		//: value: Close | description: A label for a button that closes a dialog
		QT_TR_NOOP("Close");
		//= closed_group
		//: value: Closed Group | description: Closed Group privacy description for groups
		QT_TR_NOOP("Closed Group");
		//= comment__the_text_shown_to_the_user_in_feed_indicating_that_they_can_comment_a_piece_of_content
		//: value: Comment | description: The text shown to the user in feed indicating that they can comment a piece of content
		QT_TR_NOOP("Comment");
		//= comments__comments_view_title
		//: value: Comments | description: Comments view title
		QT_TR_NOOP("Comments");
		//= comments_after_you_on_a_link
		//: value: Comments after you on a link | description: Alert name for when someone comments after you on a link
		QT_TR_NOOP("Comments after you on a link");
		//= comments_after_you_on_a_photo
		//: value: Comments after you on a photo | description: Alert name for when someone comments after you on a photo
		QT_TR_NOOP("Comments after you on a photo");
		//= comments_after_you_on_a_photo_album
		//: value: Comments after you on a photo album | description: Alert name for when someone comments after you on a photo album
		QT_TR_NOOP("Comments after you on a photo album");
		//= comments_after_you_on_timeline_stories
		//: value: Comments after you on timeline stories | description: Alert name for when someone comments after you on a timeline story
		QT_TR_NOOP("Comments after you on timeline stories");
		//= comments_on_photos_of_you
		//: value: Comments on photos of you | description: Alert name when someone comments on a photo of you
		QT_TR_NOOP("Comments on photos of you");
		//= comments_on_stories_on_your_timeline
		//: value: Comments on stories on your timeline | description: Name for the alert where someone comments on a story posted to your timeline
		QT_TR_NOOP("Comments on stories on your timeline");
		//= comments_on_your_links
		//: value: Comments on your links | description: Alert name for when someone comments on your links
		QT_TR_NOOP("Comments on your links");
		//= comments_on_your_photo_albums
		//: value: Comments on your photo albums | description: Alert name for when someone comments on your album
		QT_TR_NOOP("Comments on your photo albums");
		//= comments_on_your_photos
		//: value: Comments on your photos | description: Alert name for when someone comments on your photo
		QT_TR_NOOP("Comments on your photos");
		//= communicate_quickly_with_facebook_messages
		//: value: Communicate quickly with Facebook Messages | description: BB10 User Education Dialog point about the messages
		QT_TR_NOOP("Communicate quickly with Facebook Messages");
		//= confirm
		//: value: Confirm | description: Label on button to confirm friend request [requests_confirm]
		QT_TR_NOOP("Confirm");
		//= confirmingu2026
		//: value: Confirming… | description: Feedback displayed while friend request confirm action is in progress. [requests_confirming]
		QT_TR_NOOP("Confirming…");
		//= contact
		//: value: Contact | description: A header for contact information in the About section of a user's profile
		QT_TR_NOOP("Contact");
		//= contact_info
		//: value: Contact Info | description: [contact_card_contact_info] label for claim group containing phone, email, and address
		QT_TR_NOOP("Contact Info");
		//= copy
		//: value: Copy | description: [message_context_menu_copy_message] menu item for copying ng a message
		QT_TR_NOOP("Copy");
		//= couldnt_load_albums
		//: value: Couldn't Load Albums | description: Title for error fetching albums
		QT_TR_NOOP("Couldn't Load Albums");
		//= couldnt_load_photos
		//: value: Couldn't Load Photos | description: Error text for photo grid
		QT_TR_NOOP("Couldn't Load Photos");
		//= couldnt_upload_tags
		//: value: Unable to upload tags. | description: Error message shown when the tags failed to upload.
		QT_TR_NOOP("Unable to upload tags.");
		//= cover_photo_updated
		//: value: Cover photo updated | description: Toast informing the user that their selected profile picture is updated.
		QT_TR_NOOP("Cover photo updated");
		//= create_album
		//: value: Create album | description: [create_album_create_button]
		QT_TR_NOOP("Create album");
		//= custom
		//: value: Custom | description: Privacy setting in dropdown
		QT_TR_NOOP("Custom");
		//= date_at_time
		//: value: {date} at {time} | description: [message_date_with_year] For concatenating a time and date (e.g. Friday, September 30 at 4:00 PM)
		QT_TR_NOOP("%1 at %2");
		//= daysd
		//: value: {days}d | description: [short_active_x_days_ago] short indicator that a user was active x days ago
		QT_TR_NOOP("%1d");
		//= decline
		//: value: Decline | description: Button name to decline an RSVP to an event
		QT_TR_NOOP("Decline");
		//= description__places_profile_info_field_label_profile_info_description
		//: value: Description | description: Places profile info field label [profile_info_description]
		QT_TR_NOOP("Description");
		//= detailed_info
		//: value: Detailed Info | description: Header for a page, for a page's detailed information
		QT_TR_NOOP("Detailed Info");
		//= details
		//: value: Details | description: Hint to users to type in the event description. [event_description_hint]
		QT_TR_NOOP("Details");
		//= dnum1_years_old
		//: value: {d-num1} years old | description: age string
		QT_TR_NOOP("%1 years old");
		//= docs
		//: value: Docs | description: Button text to link to documents for a group
		QT_TR_NOOP("Docs");
		//= done
		//: value: Done | description: Done picking friends to send a message to or to tag for places
		QT_TR_NOOP("Done");
		//= done__title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation
		//: value: Done | description: Title for generic Done button that dismisses a view. This needs to be a short string to avoid truncation.
		QT_TR_NOOP("Done");
		//= done_title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation_1
		//: value: Done | description: Title for generic Done button that dismisses a view. This needs to be a short string to avoid truncation.
		QT_TR_NOOP("Done");
		//= edit__edit_buttonlabel_title_for_chat_divebar
		//: value: Edit | description: Edit button/label title for chat divebar
		QT_TR_NOOP("Edit");
		//= education
		//: value: Education | description: A header for education information in the About section of a user's profile
		QT_TR_NOOP("Education");
		//= elsewhere
		//: value: Elsewhere | description: Label for friends who checked in but are not nearby
		QT_TR_NOOP("Elsewhere");
		//= email__login_screen_user_hint_hint_text_for_username_textbox
		//: value: Email | description: [login_screen_user_hint] hint text for username textbox
		QT_TR_NOOP("Email");
		//= error__generic_error_dialog_title
		//: value: Error | description: Generic error dialog title
		QT_TR_NOOP("Error");
		//= error_loading_friend_requests_please_try_again_later
		//: value: Error loading friend requests. Please try again later. | description: Error trying to find friend requests [requests_error_loading]
		QT_TR_NOOP("Error loading friend requests. Please try again later.");
		//= event_cancellations
		//: value: Event cancellations | description: Alert name for when events are cancelled
		QT_TR_NOOP("Event cancellations");
		//= event_updates
		//: value: Event updates | description: Alert name for when events are updates
		QT_TR_NOOP("Event updates");
		//= events
		//: value: Events | description: Title of the events bookmark section on the left navigation bar
		QT_TR_NOOP("Events");
		//= facebook_did_not_return_any_stories
		//: value: Facebook did not return any stories. | description: Message for a Facebook error where no stories are available.
		QT_TR_NOOP("Facebook did not return any stories.");
		//= failed_to_add_user
		//: String for failure to add 1 person to the conversation.
		QT_TR_NOOP("Failed to add user. Please try again later.");
		//= failed_to_add_users
		//: String for failure to add multiple people to the conversation.
		QT_TR_NOOP("Failed to add users. Please try again later.");
		//= failed_to_save_your_settings
		//: value: Failed to save your settings. | description: error message after changing thread alert setting.
		QT_TR_NOOP("Failed to save your settings.");
		//= failed_to_upload_cover_photo
		//: value: Failed to upload cover photo | description: error message shown as a toast when the uploading of the cover photo failed.
		QT_TR_NOOP("Failed to upload cover photo");
		//= failed_to_upload_profile_picture
		//: value: Failed to upload profile picture. | description: error message shown as a toast when the uploading of the profile picture failed.
		QT_TR_NOOP("Failed to upload profile picture.");
		//= favorites__favorites_section_header
		//: value: Favorites | description: Favorites section header.
		QT_TR_NOOP("Favorites");
		//= followed_by
		//: value: Followed by %1 | description: Followed by string for profile about page
		QT_TR_NOOP("Followed by %1");
		//= followers
		//: value: Followers | description: Followers button on profile that will open followers list.
		QT_TR_NOOP("Followers");
		//= following
		//: value: Following | description: Following button on profile that will open following list.
		QT_TR_NOOP("Following");
		//= former_position_at_company
		//: value: Former %1 at %2 | description: Former position at company string for profile about page
		QT_TR_NOOP("Former %1 at %2");
		//= friend_lists
		//: value: Friend Lists | description: section header for available friend lists to post to
		QT_TR_NOOP("Friend Lists");
		//= friend_request
		//: value: Friend Request | description: Label text to be displayed in the UIB when indicating a friend request
		QT_TR_NOOP("Friend Request");
		//= friend_request_hidden
		//: value: Friend request hidden | description: Text indicating that the friend request is ignored.
		QT_TR_NOOP("Friend request hidden");
		//= friend_request_sent__confirmation_message_shown_after_sending_a_friend_request
		//: value: Friend request sent | description: Confirmation message shown after sending a friend request.
		QT_TR_NOOP("Friend request sent");
		//= friend_request_sent__label_for_the_friend_button_in_the_timeline_header_after_a_friend_request_has_been_sent
		//: value: Friend Request Sent | description: Label for the friend button in the Timeline header, after a friend request has been sent
		QT_TR_NOOP("Friend Request Sent");
		//= friend_requests__title_of_the_friend_request_popover
		//: value: Friend Requests | description: Title of the friend request popover
		QT_TR_NOOP("Friend Requests");
		//= friends
		//: value: Friends | description: Title of the friends bookmark section on the left navigation bar
		QT_TR_NOOP("Friends");
		//= friends__description_for_privacy_setting_friends
		//: value: Friends | description: Description for privacy setting: friends
		QT_TR_NOOP("Friends");
		//= friends__label_for_the_friends_button_in_the_timeline_header
		//: value: Friends | description: Label for the friends button in the Timeline header
		QT_TR_NOOP("Friends");
		//= friends__user_profile_about_button_that_will_link_to_their_friends_screen
		//: value: Friends | description: User profile about button that will link to their friends screen
		QT_TR_NOOP("Friends");
		//= friends_except_acquaintances
		//: value: Friends except Acquaintances | description: Audience list item for selecting friends except acquaintances
		QT_TR_NOOP("Friends except Acquaintances");
		//= friends_of_friends
		//: value: Friends of Friends | description: [create_album_visibility_friends_of_friends]
		QT_TR_NOOP("Friends of Friends");
		//= friends_of_guests
		//: value: Friends of Guests | description: The event privacy string indicating that invited guests can invite their friends
		QT_TR_NOOP("Friends of Guests");
		//= from_home_town
		//: value: From {home_town} | description: Phrase for hometown of a user.
		QT_TR_NOOP("From %1");
		//= goes_to_school
		//: value: Goes to {school} | description: Describes the school that a user is going to.
		QT_TR_NOOP("Goes to %1");
		//= going
		//: value: Going | description: Referring to the set of all people who are attending an event
		QT_TR_NOOP("Going");
		//= going_rsvp
		//: value: Going | description: The RSVP description indicating the person is going to an event
		QT_TR_NOOP("Going");
		//= group
		//: value: Group | description: Description for group objects in search results
		QT_TR_NOOP("Group");
		//= group_chats_header
		//: Category header for divebar.
		QT_TR_NOOP("Group Chats");
		//= group_conversations
		//: Label displayed when viewing search results from divebar.
		QT_TR_NOOP("Group Conversations");
		//= group_invites
		//: value: Group invites | description: Alert name for when someone adds you to a group
		QT_TR_NOOP("Group invites");
		//= group_members
		//: value: Group Members | description: Header for grid of members who are participating in a conversation.
		QT_TR_NOOP("Group Members");
		//= groups__bookmark_section_header_for_groups_sidebar
		//: value: Groups | description: Bookmark section header for Groups (sidebar)
		QT_TR_NOOP("Groups");
		//= groups_at_group_name
		//: value: Groups at {group_name} | description: Display name for top level groups (ie. Groups at Waterloo).
		QT_TR_NOOP("Groups at %1");
		//= guests
		//: value: Guests | description: Field descriptor for guests of an event
		QT_TR_NOOP("Guests");
		//= help_center
		//: value: Help Center | description: Item in the bookmarks menu [help_center]
		QT_TR_NOOP("Help Center");
		//= hosted_by_name
		//: value: Hosted by {name} | description: The headline displaying the host of an event
		QT_TR_NOOP("Hosted by %1");
		//= hours_hours_ago
		//: value: {hours} hours ago | description: [time_hours_ago]
		QT_TR_NOOP("%1 hours ago");
		//= hoursh
		//: value: {hours}h | description: [short_active_x_hours_ago] short indicator that a user was active x hours ago
		QT_TR_NOOP("%1h");
		//= in_a_group
		//: value: In a group | description: Option to post share on a group
		QT_TR_NOOP("In a group");
		//= in_the_group_group
		//: value: In the group {group} | description: Shown in the share composer when the destination of a share is a selected group
		QT_TR_NOOP("In the group %1");
		//= inspirational_people
		//: value: Inspirational People | description: Inspirational people string for profile about page
		QT_TR_NOOP("Inspirational People");
		//= interests
		//: value: Interests | description: [profile_interests]
		QT_TR_NOOP("Interests");
		//= invite_friends
		//: value: Invite Friends | description: Title for event invitee picker
		QT_TR_NOOP("Invite Friends");
		//= invite_members
		//: value: Invite Members | description: The button text fto invite group members to an event, when the event is created by a group.
		QT_TR_NOOP("Invite Members");
		//= invite_only
		//: value: Invite Only | description: Description for privacy setting: invite only
		QT_TR_NOOP("Invite Only");
		//= invited_by_name1
		//: value: Invited by {name1} | description: event inviter information
		QT_TR_NOOP("Invited by %1");
		//= join
		//: value: Join | description: Button name to join an event
		QT_TR_NOOP("Join");
		//= just_now
		//: value: just now | description: [date_time_ago_just_now] date string for a timestamp that was now
		QT_TR_NOOP("just now");
		//= leave__button_title_for_leaving_a_thread
		//: value: Leave | description: Button title for leaving a thread
		QT_TR_NOOP("Leave");
		//= leave_conversation
		//: value: Leave Conversation | description: [thread_view_details_leave] button to leave the conversation
		QT_TR_NOOP("Leave Conversation");
		//= leave_conversation__confirmation_dialog_title_for_leaving_a_thread
		//: value: Leave conversation? | description: confirmation dialog title for leaving a thread
		QT_TR_NOOP("Leave conversation?");
		//= like
		//: value: Like | description: [stream_like]
		QT_TR_NOOP("Like");
		//= like__like_string_to_be_used_in_a_place_page_like_button
		//: value: Like | description: like string to be used in a place page like button
		QT_TR_NOOP("Like");
		//= like__the_text_shown_to_the_user_in_feed_indicating_that_they_can_like_a_piece_of_content
		//: value: Like | description: The text shown to the user in feed indicating that they can like a piece of content
		QT_TR_NOOP("Like");
		//= liked
		//: value: Liked | description: Button text to say that a user has liked a page
		QT_TR_NOOP("Liked");
		//= likes
		//: value: Likes | description: User profile about button that will link to their likes screen
		QT_TR_NOOP("Likes");
		//= likes__likes_string_lowercase_for_pages
		//: value: likes | description: Likes string lowercase for Pages
		QT_TR_NOOP("likes");
		//= lists
		//: value: Lists | description: Bookmark section header for Friend Lists (sidebar)
		QT_TR_NOOP("Lists");
		//= lives_in_city
		//: value: Lives in {city} | description: Describes the city/region a user lives in.
		QT_TR_NOOP("Lives in %1");
		//= load_earlier_messages
		//: value: Load Earlier Messages | description: message for loading earlier messages
		QT_TR_NOOP("Load Earlier Messages");
		//= load_more
		//: value: Load more | description: [thread_view_load_more] load more row
		QT_TR_NOOP("Load more");
		//= loadingu2026
		//: value: Loading… | description: Generic loading dialog.
		QT_TR_NOOP("Loading…");
		//= loadingu2026__text_shown_when_search_results_are_loading__ellipsis
		//: value: Loading… | description: Text shown when search results are loading + ellipsis
		QT_TR_NOOP("Loading…");
		//= location_settings
		//: value: Location Settings | description: Text on button to launch location services settings
		QT_TR_NOOP("Location Settings");
		//= log_in_to_facebook
		//: value: Log In to Facebook | description: [login_screen_login_button] login button on login screen
		QT_TR_NOOP("Log In to Facebook");
		//= log_out__menu_logout_menu_item_for_logging_out
		//: value: Log Out | description: [menu_logout] menu item for logging out
		QT_TR_NOOP("Log Out");
		//= maybe
		//: value: Maybe | description: Button name to tentatively join an event or to indicate this RSVP status
		QT_TR_NOOP("Maybe");
		//= message
		//: value: Message | description: A button label for writing a private message to a person
		QT_TR_NOOP("Message");
		//= messages
		//: value: Messages | description: Title of the messages bookmark section on the left navigation bar
		QT_TR_NOOP("Messages");
		//= messages__thread_list_title_title_of_inbox_screen
		//: value: Messages | description: [thread_list_title] title of inbox screen
		QT_TR_NOOP("Messages");
		//= minutes_minutes_ago
		//: value: {minutes} minutes ago | description: [time_minutes_ago]
		QT_TR_NOOP("%1 minutes ago");
		//= minutesm
		//: value: {minutes}m | description: [short_active_x_mins_ago] short indicator that a user was active x minutes ago
		QT_TR_NOOP("%1m");
		//= more_friends_header
		//: Category for divebar.
		QT_TR_NOOP("More Friends (%1)");
		//= move_and_scale_photo
		//: value: Move and Scale Photo | description: Message to inform the user the actions they should take on the photo cropping screen for profile pictures
		QT_TR_NOOP("Move and Scale Photo");
		//= name1_and_name2
		//: value: {name1} and {name2} | description: when two or more friends are tagged in a status. It can either say X and Y, or X and Z Others
		QT_TR_NOOP("%1 and %2");
		//= name1_and_name2_like_this
		//: value: {name1} and {name2} like this. | description: Displayed when two user likes a story
		QT_TR_NOOP("%1 and %2 like this.");
		//= name1_like_this
		//: value: {name1} like this | description: suffix string in subtext for page objects in search results for pages with more than 2 fans. {name1}: Formatted string with number of fans
		QT_TR_NOOP("%1 like this");
		//= name1_others
		//: value: {name1} others | description: when more than two friends are tagged in a status, it is the x others in y and x others
		QT_TR_NOOP("%1 others");
		//= name_likes_this
		//: value: {name} likes this. | description: Indicator that one named person likes this story [stream_one_named_other_likes_this]
		QT_TR_NOOP("%1 likes this.");
		//= name_was_at_place
		//: value: {name} was at {place} | description: Post detail information where the user was at a place
		QT_TR_NOOP("%1 was at %2");
		//= nearby
		//: value: Nearby | description: Title of the nearby bookmark section on the left navigation bar
		QT_TR_NOOP("Nearby");
		//= new__button_create_new_album
		//: value: New | description: Navigation button to create new album
		QT_TR_NOOP("New");
		//= new_message
		//: value: New Message | description: [thread_new_conversation_title] title of screen for creating a new conversation
		QT_TR_NOOP("New Message");
		//= news_feed
		//: value: News Feed | description: Title of the newsfeed bookmark section on the left navigation bar
		QT_TR_NOOP("News Feed");
		//= no
		//: value: No | description: [no]
		QT_TR_NOOP("No");
		//= no__dialog_no_negative_button_on_generic_dialog
		//: value: No | description: [dialog_no] negative button on generic dialog
		QT_TR_NOOP("No");
		//= no_albums_found
		//: value: No albums found | description: [albums_empty_view_text]
		QT_TR_NOOP("No albums found");
		//= no_friend_requests
		//: value: No friend requests | description: Display text when a user has no friend requests. [requests_no_requests]
		QT_TR_NOOP("No friend requests");
		//= no_friends_to_show
		//: value: No friends to show. | description: Message when viewing someone's empty friend list
		QT_TR_NOOP("No friends to show.");
		//= no_internet_connection__login_error_dialog_title_shown_when_the_device_is_not_connected_to_the_internet_at_all
		//: value: No Internet Connection | description: Login error dialog title. Shown when the device is not connected to the internet at all
		QT_TR_NOOP("No Internet Connection");
		//= no_messages
		//: value: No Messages | description: Label to tell the user there are no messages
		QT_TR_NOOP("No Messages");
		//= no_notifications
		//: value: No notifications | description: [notifications_no_content]
		QT_TR_NOOP("No notifications");
		//= no_participants
		//: Title displayed when there are no more participants left in the chat/message.
		QT_TR_NOOP("No Participants");
		//= no_photos_to_show
		//: value: No photos to show. | description: Empty photo view state
		QT_TR_NOOP("No photos to show.");
		//= no_places_found
		//: value: No Places Found | description: Error message title when Error explanation when results are unavailable.
		QT_TR_NOOP("No Places Found");
		//= no_pokes
		//: value: No pokes | description: Message indicating that there are no pokes for the current user.
		QT_TR_NOOP("No pokes");
		//= no_results__text_shown_in_sidebar_when_no_search_results_are_found
		//: value: No Results. | description: Text shown in sidebar when no search results are found.
		QT_TR_NOOP("No Results.");
		//= no_users_found
		//: value: No users found. | description: No users string for an empty list of people
		QT_TR_NOOP("No users found.");
		//= not_going_rsvp
		//: value: Not Going | description: The RSVP description indicating that the person is not going to an event
		QT_TR_NOOP("Not Going");
		//= not_now
		//: value: Not Now | description: Label on button to ignore friend request [requests_not_now]
		QT_TR_NOOP("Not Now");
		//= notifications
		//: value: Notifications | description: [notifications_title_label]
		QT_TR_NOOP("Notifications");
		//= num_members
		//: value: {num} Members | description: Text to display the number of members in a group
		QT_TR_NOOP("%1 Members");
		//= num_people_are_talking_about_this
		//: value: {num_people} are talking about this | description: Text describing how many people are talking about a Page
		QT_TR_NOOP("%1 are talking about this");
		//= num_people_like_this
		//: value: {num_people} like this | description: Text describing how many people like a Page.
		QT_TR_NOOP("%1 like this");
		//= num_people_were_here
		//: value: {num_people} were here | description: Text describing how many people checked into a place.
		QT_TR_NOOP("%1 were here");
		//= num_photos
		//: value: {num} Photos | description: Text to display the number of photos in a group
		QT_TR_NOOP("%1 Photos");
		//= number
		//: value: {number}+ | description: Indicator that are x+ stories waiting to be read. [feed_more_stories_badge]
		QT_TR_NOOP("%1+");
		//= number_comment
		//: value: {number} Comment | description: Text for photo with a singular amount of comments (e.g. 1 for English, 0 and 1 for French)
		QT_TR_NOOP("%1 Comment");
		//= number_comments
		//: value: {number} Comments | description: Text for photo with multiple comments
		QT_TR_NOOP("%1 Comments");
		//= number_like
		//: value: {number} Like | description: Text for photo with a singular amount of likes (e.g. 1 for English, 0 and 1 for French)
		QT_TR_NOOP("%1 Like");
		//= number_likes
		//: value: {number} Likes | description: Text for photo with multiple likes
		QT_TR_NOOP("%1 Likes");
		//= number_mutual_friends
		//: value: {number} mutual friends | description: Indicates friend request user and you have more than one friend in common [requests_mutual_friends_other]
		QT_TR_NOOP("%1 mutual friends");
		//= number_people
		//: value: {number} people | description: number people, in reference to the number of people that did something [x_people_other]
		QT_TR_NOOP("%1 people");
		//= ok__dialog_ok_okay_button_on_generic_dialog
		//: value: OK | description: [dialog_ok] okay button on generic dialog
		QT_TR_NOOP("OK");
		//= on_a_friends_timeline
		//: value: On a friend's timeline | description: Option to post a share on a friend's timeline
		QT_TR_NOOP("On a friend's timeline");
		//= on_a_page
		//: value: On a page | description: Option to post share on a page
		QT_TR_NOOP("On a page");
		//= on_mobile
		//: value: on mobile | description: [presence_mobile] user is on mobile
		QT_TR_NOOP("on mobile");
		//= on_names_timeline
		//: value: On {name}'s timeline | description: Shown in the share composer when the destination of a share is a selected friend's timeline
		QT_TR_NOOP("On %1's timeline");
		//= on_the_page_page
		//: value: On the page {page} | description: Shown in the share composer when the destination of a share is a selected page
		QT_TR_NOOP("On the page %1");
		//= on_your_own_timeline
		//: value: On your own timeline | description: Option to post share on own timeline
		QT_TR_NOOP("On your own timeline");
		//= one_mutual_friend
		//: value: One mutual friend | description: Indicates friend request user and you have 1 friend in common [requests_mutual_friends_one]
		QT_TR_NOOP("One mutual friend");
		//= only_me
		//: value: Only Me | description: Description for privacy setting: only me
		QT_TR_NOOP("Only Me");
		//= open_group
		//: value: Open Group | description: Button text to link to documents for a group
		QT_TR_NOOP("Open Group");
		//= open_in_browser
		//: value: Open in browser | description: Open link in browser
		QT_TR_NOOP("Open in browser");
		//= open_the_side_bar_to_navigate_to_messages_groups_pages_and_more
		//: value: Open the side bar to navigate to Messages, Groups, Pages and more | description: BB10 User Education Dialog point about the sidebar
		QT_TR_NOOP("Open the side bar to navigate to Messages, Groups, Pages and more");
		//= other_likes
		//: value: Other Likes | description: other likes string in Likes button from profile
		QT_TR_NOOP("Other Likes");
		//= page
		//: value: Page | description: Description for page objects in search results
		QT_TR_NOOP("Page");
		//= page_info_not_found
		//: value: Page info not found | description: caption is displayed when the page information cannot be found under the info tab.
		QT_TR_NOOP("Page info not found");
		//= pages
		//: value: Pages | description: The tab name for the pages tab in search view.
		QT_TR_NOOP("Pages");
		//= password__login_screen_password_hint_hint_text_for_password_textbox
		//: value: Password | description: [login_screen_password_hint] hint text for password textbox
		QT_TR_NOOP("Password");
		//= past_events
		//: value: Past Events | description: A list of events That have already occured.
		QT_TR_NOOP("Past Events");
		//= past_one_item
		//: value: Past: %1 | description: Profile about string, previous employer/school name
		QT_TR_NOOP("Past: %1");
		//= past_two_items
		//: value: Past: %1 and %2 | description: Profile about string, two previous employer/school names
		QT_TR_NOOP("Past: %1 and %2");
		//= people_like_this_main
		QT_TR_NOOP("%Ln person likes this.","",count);
		//= people_like_this_substitution
		QT_TR_NOOP("%Ln person","",count);
		//= people_who_like_this__header_text_for_when_displaying_a_list_of_people_who_like_an_object
		//: value: People Who Like This | description: Header text for when displaying a list of people who like an object
		QT_TR_NOOP("People Who Like This");
		//= photo__button_label_for_photo_in_publisher
		//: value: Photo | description: Button label for photo in publisher
		QT_TR_NOOP("Photo");
		//= photos
		//: value: Photos | description: [profile_photos_tab_title]
		QT_TR_NOOP("Photos");
		//= photos__user_profile_photos_button_that_will_link_to_their_photosalbums_screen
		//: value: Photos | description: User profile photos button that will link to their photos/albums screen
		QT_TR_NOOP("Photos");
		//= photos_of_name
		//: value: Photos of {name} | description: collection title that contains all photos in which the user is tagged.
		QT_TR_NOOP("Photos of %1");
		//= photos_of_you
		//: value: Photos of You | description: collection title that contains all photos in which you are tagged.
		QT_TR_NOOP("Photos of You");
		//= photos_youre_tagged_in
		//: value: Photos you're tagged in | description: Alert name for when someone tags you in a photo
		QT_TR_NOOP("Photos you're tagged in");
		//= please_relogin_to_renew_your_session
		//: value: Please re-login to renew your session. | description: Error message for expired session
		QT_TR_NOOP("Please re-login to renew your session.");
		//= poke_back
		//: value: Poke Back | description: Label for a button that the user can use to poke back someone who poked the user.
		QT_TR_NOOP("Poke Back");
		//= poke_remove
		//: value: Remove | description: Label for a button that the user can use to remove a poke.
		QT_TR_NOOP("Remove");
		//= pokes
		//: value: Pokes | description: Alert Pokes
		QT_TR_NOOP("Pokes");
		//= pokingu2026
		//: value: Poking… | description: Title of progress dialog box, while the user is waiting for a poke operation to complete.
		QT_TR_NOOP("Poking…");
		//= position_at_company
		//: value: {position} at {company} | description: Describes the position and place where a user works
		QT_TR_NOOP("%1 at %2");
		//= post
		//: value: Post | description: Button label for posting a status update
		QT_TR_NOOP("Post");
		//= post__post_button_title
		//: value: Post | description: Post button title
		QT_TR_NOOP("Post");
		//= post_failed
		//: value: Post Failed | description: Error dialog title. Shown after an attempt to make a post has failed.
		QT_TR_NOOP("Post Failed");
		//= posts_on_your_timeline
		//: value: Posts on your timeline | description: Alert for posts on your timeline
		QT_TR_NOOP("Posts on your timeline");
		//= privacy_settings
		//: value: Privacy Settings | description: Bookmarks menu item [privacy_settings]
		QT_TR_NOOP("Privacy Settings");
		//= processing_image
		//: value: Processing image... | description: Toast displayed when the image is being loaded for cropping.
		QT_TR_NOOP("Processing image...");
		//= profile_picture_updated
		//: value: Profile picture updated | description: Message that is displayed if profile picture was successfully updated
		QT_TR_NOOP("Profile picture updated");
		//= public
		//: value: Public | description: Description for privacy setting: public
		QT_TR_NOOP("Public");
		//= public_event
		//: value: Public | description: The event privacy string indicating that anyone can be invited
		QT_TR_NOOP("Public");
		//= pull_down_to_update
		//: value: Pull down to update | description: Text in pull-to-refresh view to update stores
		QT_TR_NOOP("Pull down to update");
		//= refresh__menu_refresh_menu_item_for_refreshing_the_data
		//: value: Refresh | description: [menu_refresh] menu item for refreshing the data
		QT_TR_NOOP("Refresh");
		//= relationship_status__significant_other
		//: value: {relationship_status} - {significant other} | description: Phrase for relationship status. Married - SomeGirl
		QT_TR_NOOP("%1 - %2");
		//= release_to_update
		//: value: Release to update | description: Text in pull-to-refresh view to update stories
		QT_TR_NOOP("Release to update");
		//= removing
		//: value: Removing… | description: text for removing progress
		QT_TR_NOOP("Removing…");
		//= reposition_cover_photo
		//: value: Reposition cover photo | description: Toast for telling the user that they can reposition the photo.
		QT_TR_NOOP("Reposition cover photo");
		//= respond_to_request
		//: value: Respond to Request | description: Label for the button to respond to a friend request in the Timeline header
		QT_TR_NOOP("Respond to Request");
		//= retry__generic_retry_button
		//: value: Retry | description: generic retry button
		QT_TR_NOOP("Retry");
		//= rsvp_to_this_event
		//: value: RSVP to this Event | description: Label for dialog box allowing user to RSVP to an event. [events_RSVP]
		QT_TR_NOOP("RSVP to this Event");
		//= save
		//: value: Save | description: As in 'Save them to private storage'
		QT_TR_NOOP("Save");
		//= save__
		//: value: Save | description:
		QT_TR_NOOP("Save");
		//= save_photo
		//: value: Save Photo | description: Prompt to save the photo to the asset library
		QT_TR_NOOP("Save Photo");
		//= saved_to_the_photos_folder
		//: value: Saved to the photos folder. | description: Toast displayed after a photo is saved to the "photos" folder.
		QT_TR_NOOP("Saved to the photos folder.");
		//= savingu2026
		//: value: Saving… | description: [thread_view_saving_progress] saving settings on thread progress
		QT_TR_NOOP("Saving…");
		//= say_something_about_this_album
		//: value: Say something about this album. | description: Hint description text in Create Album dialog
		QT_TR_NOOP("Say something about this album.");
		//= search
		//: value: Search | description: A hint that is displayed in a gray-color in a search bar
		QT_TR_NOOP("Search");
		//= search__default_placeholder_text_for_sidebar_search_text_field
		//: value: Search | description: Default placeholder text for sidebar search text field
		QT_TR_NOOP("Search");
		//= search__placeholder_in_search_bar
		//: value: Search | description: placeholder in search bar
		QT_TR_NOOP("Search");
		//= search_places
		//: value: Search places | description: Prompt to search nearby places by name
		QT_TR_NOOP("Search places");
		//= search_to_add_favorites
		//: value: Search to add favorites | description: placeholder in edit favorites search bar
		QT_TR_NOOP("Search to add favorites");
		//= searchingu2026
		//: value: Searching… | description: [friends_searching]
		QT_TR_NOOP("Searching…");
		//= secret_group
		//: value: Secret Group | description: Button text to link to documents for a group
		QT_TR_NOOP("Secret Group");
		//= see_more
		//: value: See More | description: The text shown as a link at the end of a truncated news feed story
		QT_TR_NOOP("See More");
		//= seen_by_2_readers
		//: Read receipt for a group conversation when two people have read a message. e.g. "Seen by Andrew, Ted".
		QT_TR_NOOP("Seen by %1, %2");
		//= seen_by_3_readers
		//: Read receipt for a group conversation when three people have read a message. e.g. "Seen by Andrew, Ted, Andy".
		QT_TR_NOOP("Seen by %1, %2, %3");
		//= seen_by_4_readers
		//: Read receipt for a group conversation when four people have read a message. e.g. "Seen by Andrew, Ted, Andy, Tony".
		QT_TR_NOOP("Seen by %1, %2, %3, %4");
		//= seen_by_4_readers_num_other_more
		//: Read receipt for a group conversation when five or more people have read a message. e.g. "Seen by Andrew, Ted, Andy, Tony, 2 more".
		QT_TR_NOOP("Seen by %1, %2, %3, %4, %n more","",count);
		//= seen_by_everyone
		//: value: Seen by everyone. | description: [message_seen_receipt_group_everyone] read receipt on the message detail to indicate that everyone in the thread has read it
		QT_TR_NOOP("Seen by everyone.");
		//= seen_by_reader
		//: value: Seen by {reader} | description: [message_seen_receipt_group_single] read receipt in the group case with one person seen
		QT_TR_NOOP("Seen by %1");
		//= seen_by_reader_at_time
		//: Read receipt for a message that has been viewed by one reader at a particular time. %1 is the name. %2 is a time. e.g. "Seen by Ted 4:29PM"
		QT_TR_NOOP("Seen by %1 %2");
		//= seen_date_time
		//: value: Seen {date_time} | description: [message_seen_receipt] read receipt for the canonical case with a timestamp such as (Seen 8:15pm) or (Seen Mon 8:15pm)
		QT_TR_NOOP("Seen %1");
		//= select_album
		//: value: Select Album | description: Selecting a target album to add photo to
		QT_TR_NOOP("Select Album");
		//= selected_photo_too_small
		//: value: Selected photo too small. | description: Error toast informing the user that the photo they selected is too small.
		QT_TR_NOOP("Selected photo too small.");
		//= send__compose_send_text_for_send_button_please_translate_as_short_as_possible
		//: value: Send | description: [compose_send] text for send button. Please translate as short as possible.
		QT_TR_NOOP("Send");
		//= send_failed
		//: value: Send Failed. | description: [thread_view_pending_send_send_failed_text] text to show the message send failed
		QT_TR_NOOP("Send Failed.");
		//= send_message_error_prompt
		//: Error message and prompt, displayed after a message failed to be sent. The %1 parameter is the original message.
		QT_TR_NOOP("Could not send message: \"%1\". Please try again later.");
		//= sending
		//: value: Sending… | description: sending progress text
		QT_TR_NOOP("Sending…");
		//= sendingu2026
		//: value: Sending… | description: [thread_view_pending_send_sending_text] text to show the message is in the progress of sending
		QT_TR_NOOP("Sending…");
		//= sent_from_email
		//: value: Sent from email | description: [source_from_web]
		QT_TR_NOOP("Sent from email");
		//= sent_from_messenger
		//: value: Sent from Messenger | description: [source_from_messenger]
		QT_TR_NOOP("Sent from Messenger");
		//= sent_from_mobile
		//: value: Sent from mobile | description: [source_from_mobile]
		QT_TR_NOOP("Sent from mobile");
		//= sent_from_web
		//: value: Sent from web | description: [source_from_web]
		QT_TR_NOOP("Sent from web");
		//= sent_via_mms
		//: value: Sent via MMS | description: [source_from_mms]
		QT_TR_NOOP("Sent via MMS");
		//= sent_via_sms
		//: value: Sent via SMS | description: [source_from_sms]
		QT_TR_NOOP("Sent via SMS");
		//= sent_with_timestamp
		//: Description of text when a message is sent. %1 is the time message was sent. - e.g. "11:34AM"
		QT_TR_NOOP("Sent %1");
		//= session_expired
		//: value: Session Expired | description: Error title for expired session
		QT_TR_NOOP("Session Expired");
		//= session_expired__error_title_for_expired_session
		//: value: Session Expired | description: Error title for expired session
		QT_TR_NOOP("Session Expired");
		//= set_as_profile_picture
		//: value: Set as Profile Picture | description: Menu item in photo carousel's context menu for using the currently displayed photo as the user's profile photo.
		QT_TR_NOOP("Set as Profile Picture");
		//= share
		//: value: Share | description: Button label for sharing in composer
		QT_TR_NOOP("Share");
		//= share_photo
		//: value: Share Photo | description: Button label for posting a photo on the wall of a friend/group/etc
		QT_TR_NOOP("Share Photo");
		//= sign_in
		//: value: Sign in | description: Label on button on login refresh screen. [login_sign_in]
		QT_TR_NOOP("Sign in");
		//= sorry_an_unexpected_error_occurred_please_try_again_later
		//: value: Sorry, an unexpected error occurred. Please try again later. | description: Login error dialog body text. Shown when an unexpected error occurs.
		QT_TR_NOOP("Sorry, an unexpected error occurred. Please try again later.");
		//= sorry_login_failed_to_reach_facebook_servers_please_check_your_network_connection_or_try_again_later
		//: value: Sorry, login Failed to reach Facebook servers. Please check your network connection or try again later. | description: Login error dialog body text. Shown when a common network error occurs.
		QT_TR_NOOP("Sorry, login Failed to reach Facebook servers. Please check your network connection or try again later.");
		//= sorry_your_location_cant_be_identified_accurately_enough_please_try_again_later
		//: value: Sorry, your location can't be identified accurately enough. Please try again later. | description: Shown when a place cannot be created because we can't establish an accurate location
		QT_TR_NOOP("Sorry, your location can't be identified accurately enough. Please try again later.");
		//= sports
		//: value: Sports | description: Sports string for profile about page
		QT_TR_NOOP("Sports");
		//= sports_teams
		//: value: Sports Teams | description: Sports teams string for profile about page
		QT_TR_NOOP("Sports Teams");
		//= start_date_to_end_date
		//: value: {start_date} to {end_date} | description: Phrase for a date range (ie. 1999 to 2001).  {start_date} is the beginning of the range, and {end_date} is the end of the range
		QT_TR_NOOP("%1 to %2");
		//= start_date_to_present
		//: value: {start_date} to present | description: Phrase for a date range where there is no end date(ie. 1999 to present).  {start_date} is the beginning of the range
		QT_TR_NOOP("%1 to present");
		//= status__button_label_that_opens_up_status_composer
		//: value: Status | description: Button label that opens up status composer
		QT_TR_NOOP("Status");
		//= status_update
		//: Status update title string when sharing a status update.
		QT_TR_NOOP("Status Update");
		//= stay_connected_to_your_friends_with_facebook_for_blackberry_10
		//: value: Stay connected to your friends with Facebook for BlackBerry 10 | description: BB10 User Education Dialog Title
		QT_TR_NOOP("Stay connected to your friends with Facebook for BlackBerry 10");
		//= story_time_near_location
		//: value: {story_time} near {location} | description: The story time info, plus near info (e.g. 2 minutes ago near New York)
		QT_TR_NOOP("%1 near %2");
		//= story_time_via_application
		//: value: {story_time} via {application} | description: The story time info, plus via app name (e.g. 2 minutes ago via Twitter)
		QT_TR_NOOP("%1 via %2");
		//= story_time_via_application_near_location
		//: value: {story_time} via {application} near {location} | description: The story time info, plus via app name (e.g. 2 minutes ago via Twitter near New York), plus near info (e.g. near New York)
		QT_TR_NOOP("%1 via %2 near %3");
		//= studied_at_school
		//: value: Studied at {school} | description: Describes the school that a user went to.
		QT_TR_NOOP("Studied at %1");
		//= studied_concentration_at_school
		//: value: Studied {concentration} at {school} | description: Describes the school that a user went to.
		QT_TR_NOOP("Studied %1 at %2");
		//= studies_at_school
		//: value: Studies at {school} | description: Describes the school that a user is going to.
		QT_TR_NOOP("Studies at %1");
		//= studies_concentration_at_school
		//: value: Studies {concentration} at {school} | description: Describes the school that a user is going to.
		QT_TR_NOOP("Studies %1 at %2");
		//= talking_about_this
		//: value: talking about this | description: Talking about this string for Pages without number
		QT_TR_NOOP("talking about this");
		//= tap_check_in_to_share_where_you_are_with_your_friends
		//: value: Tap Check In to share where you are with your friends. | description: Second line of Nearby places error screen when set of recent checkins is empty
		QT_TR_NOOP("Tap Check In to share where you are with your friends.");
		//= tap_gear_to_turn_on_chat
		//: value: Tap gear to turn on chat | description: placeholder in search bar when offline
		QT_TR_NOOP("Tap gear to turn on chat");
		//= tap_to_retry__message_that_appears_when_one_needs_to_tap_a_button_to_retry_an_operation
		//: value: Tap To Retry | description: Message that appears when one needs to tap a button to retry an operation
		QT_TR_NOOP("Tap To Retry");
		//= tap_to_tag__the_text_of_the_toast_that_pops_up_asking_a_user_to_tag_users
		//: value: Tap to tag | description: the text of the toast that pops up asking a user to tag users
		QT_TR_NOOP("Tap to tag");
		//= terms_policies
		//: value: Terms & Policies | description: terms and policies string for sidebar
		QT_TR_NOOP("Terms & Policies");
		//= the_application_does_not_have_permission_to_save_this_photo
		//: value: The application does not have permission to save this photo. | description: The error string displayed to the user when they have disabled access to shared media and are trying to save a photo.
		QT_TR_NOOP("The application does not have permission to save this photo.");
		//= the_application_does_not_have_permission_to_upload_this_photo
		//: value: The application does not have permission to upload this photo | description: The error string displayed to the user when they have disabled access to shared media and are trying to upload a photo
		QT_TR_NOOP("The application does not have permission to upload this photo");
		//= the_application_does_not_have_permission_to_use_camera
		//: value: The application does not have permission to use the camera. | description: Displayed when the user tries to take a photo, but Parental Controls or Corporate IT Policy prevents it.
		QT_TR_NOOP("The application does not have permission to use the camera.");
		//= the_application_does_not_have_sufficient_permissions_for_that_action
		//: value: The application does not have sufficient permissions for that action. | description: Generic dialog message shown to user when the application is unable to access the filesystem to read or write a file.
		QT_TR_NOOP("The application does not have sufficient permissions for that action.");
		//= there_was_a_problem_connecting_to_facebook_please_check_your_connection_and_try_again
		//: value: There was a problem connecting to Facebook. Please check your connection and try again. | description: [network_error_message] error message when there is a bad connection
		QT_TR_NOOP("There was a problem connecting to Facebook. Please check your connection and try again.");
		//= there_was_a_problem_sharing_this_post
		//: Error string for when the API returns an error trying to share a post.
		QT_TR_NOOP("There was a problem sharing this post. Please try again later.");
		//= this_event_could_not_be_loaded
		//: value: This event could not be loaded | description: Error message indicating the event details could not be loaded. [event_details_error]
		QT_TR_NOOP("This event could not be loaded");
		//= this_group_could_not_be_loaded
		//: value: This group could not be loaded. | description: This is an error shown to the user when they try to view a group which has already been deleted
		QT_TR_NOOP("This group could not be loaded.");
		//= this_photo_has_no_tags
		//: value: This photo has no tags. | description: Toast message displayed when a photo has no tags.
		QT_TR_NOOP("This photo has no tags.");
		//= this_post_could_not_be_loaded
		//: value: This post could not be loaded. | description: This is an error shown to the user when they try to view a post which has already been removed
		QT_TR_NOOP("This post could not be loaded.");
		//= to
		//: value: To: | description: [contact_picker_to_heading] label showing that the textbox is for picking the recipients of the message
		QT_TR_NOOP("To:");
		//= to_explore_places_nearby_location_must_be_turned_on
		//: value: To explore places nearby, location must be turned on. | description: Location access: reason we need location
		QT_TR_NOOP("To explore places nearby, location must be turned on.");
		//= today
		//: value: Today | description: label for events today [time_today]
		QT_TR_NOOP("Today");
		//= today_at_time
		//: value: Today at {time} | description: label for events today at a certain time [time_today_at]
		QT_TR_NOOP("Today at %1");
		//= today_is_her_birthday
		//: value: Today is her birthday | description: For profile, female birthday string when today is user's birthday.
		QT_TR_NOOP("Today is her birthday");
		//= today_is_his_birthday
		//: value: Today is his birthday | description: For profile, male birthday string when today is user's birthday.
		QT_TR_NOOP("Today is his birthday");
		//= today_is_their_birthday
		//: value: Today is their birthday | description: For profile, neutral birthday string when today is user's birthday.
		QT_TR_NOOP("Today is their birthday");
		//= tomorrow
		//: value: Tomorrow | description: label for events tomorrow [time_tomorrow]
		QT_TR_NOOP("Tomorrow");
		//= tomorrow_at_time
		//: value: Tomorrow at {time} | description: time display for something happening tomorrow at a certain time [time_tomorrow_at]
		QT_TR_NOOP("Tomorrow at %1");
		//= try_again__retry_send_positive_button_button_to_let_the_user_retry_the_send_operation
		//: value: Try Again | description: [retry_send_positive_button] Button to let the user retry the send operation
		QT_TR_NOOP("Try Again");
		//= turn_off_chat_question
		//: Message for dialog asking user to confirm whether they want to turn off chat or not
		QT_TR_NOOP("Do you want to turn off chat?");
		//= turn_on_chat_question
		//: Message for dialog asking user to confirm whether they want to turn on chat or not
		QT_TR_NOOP("Do you want to turn on chat?");
		//= type_u00b7_details
		//: value: {type} · {details} | description: Type of a search result, middle dot (separator), followed by the details of the search result.
		QT_TR_NOOP("%1 · %2");
		//= typingu2026
		//: value: Typing… | description: [presence_typing] user is typing
		QT_TR_NOOP("Typing…");
		//= unable_to_connect_to_chat
		//: Error toast used to inform user that we were unable to connect to chat.
		QT_TR_NOOP("Unable to connect to chat.");
		//= unable_to_find_facebook_account_please_log_in
		//: value: Unable to find Facebook account, please log in. | description: Error message that is displayed when the application cannot find single sign on account information
		QT_TR_NOOP("Unable to find Facebook account, please log in.");
		//= unable_to_save_photo_to_filesystem
		//: value: Unable to save photo | description: Toast indicating that a photo was not successfully saved to file system.
		QT_TR_NOOP("Unable to save photo");
		//= unfriend
		//: value: Unfriend | description: Unfriend button text
		QT_TR_NOOP("Unfriend");
		//= unlike__the_text_shown_to_the_user_in_feed_indicating_that_they_can_unlike_a_piece_of_content
		//: value: Unlike | description: The text shown to the user in feed indicating that they can unlike a piece of content
		QT_TR_NOOP("Unlike");
		//= unlike_page__unlike_page_button_title
		//: value: Unlike Page | description: Unlike Page button title
		QT_TR_NOOP("Unlike Page");
		//= unpin
		//: value: Unpin | description: button title to remove user from favorites
		QT_TR_NOOP("Unpin");
		//= upcoming_birthdays
		//: value: Upcoming Birthdays | description: A list of birthdays happening at a future date.
		QT_TR_NOOP("Upcoming Birthdays");
		//= upcoming_events
		//: value: Upcoming Events | description: A list of events happening at a future date.
		QT_TR_NOOP("Upcoming Events");
		//= update
		//: value: Update | description: [version_promo_button]
		QT_TR_NOOP("Update");
		//= updated_newsfeed_brings_you_top_stories_from_your_top_friends
		//: value: Updated Newsfeed brings you top stories from your top friends | description: BB10 User Education Dialog point about the newsfeed
		QT_TR_NOOP("Updated Newsfeed brings you top stories from your top friends");
		//= upload__label_for_button_to_upload_a_photo__upload_upload
		//: value: Upload | description: Label for button to upload a photo.  [upload_upload]
		QT_TR_NOOP("Upload");
		//= upload_to_album_fail_audience_change
		//: value: This album is set to %1. For a different audience, select another album. | description: Bubble text when user tries to change Privacy when posting to albums.
		QT_TR_NOOP("This album is set to %1. For a different audience, select another album.");
		//= uploading_cover_photo
		//: value: Uploading cover photo | description: message to let the user know that the cover photo is currently being uploaded.
		QT_TR_NOOP("Uploading cover photo");
		//= uploading_profile_picture
		//: value: Uploading profile picture | description: message to let the user know that the profile picture is currently being uploaded.
		QT_TR_NOOP("Uploading profile picture");
		//= user_created_group
		//: value: {user} created {group}. | description: Story text for a post describing the creation of a group.
		QT_TR_NOOP("%1 created %2.");
		//= view_cover_photo
		//: value: View Cover Photo | description: Menu item for viewing a user's cover photo.
		QT_TR_NOOP("View Cover Photo");
		//= view_permissions
		//: value: View Permissions | description: The button text the user can click on to view application permissions
		QT_TR_NOOP("View Permissions");
		//= view_previous_commentsu2026
		//: value: View previous comments… | description: View previous comments + ellipsis (…)
		QT_TR_NOOP("View previous comments…");
		//= view_profile
		//: value: View profile | description: Verb: Action when selected on a news feed story to view the profile of the story owner.  [profile_view_profile]
		QT_TR_NOOP("View profile");
		//= view_profile_picture
		//: value: View Profile Picture | description: Menu item for viewing a user's profile picture.
		QT_TR_NOOP("View Profile Picture");
		//= went_to_school
		//: value: Went to {school} | description: Describes the school that a user went to.
		QT_TR_NOOP("Went to %1");
		//= were_here
		//: value: were here | description: Were here string for Pages without number
		QT_TR_NOOP("were here");
		//= when__date_and_time_field_descriptor_for_an_event
		//: value: When | description: Date and time field descriptor for an event
		QT_TR_NOOP("When");
		//= where
		//: value: Where | description: Location field descriptor for an event
		QT_TR_NOOP("Where");
		//= where_are_you
		//: value: Where Are You? | description: Title of the screen where the user selects a place for a check in
		QT_TR_NOOP("Where Are You?");
		//= who_is_this__placeholder_text_for_field_shown_after_tapping_on_a_photo_to_tag_someone
		//: value: Who is this? | description: placeholder text for field shown after tapping on a photo to tag someone
		QT_TR_NOOP("Who is this?");
		//= with
		//: value: With? | description: Title for friend picker screen
		QT_TR_NOOP("With?");
		//= with_namestring
		//: value: with {name-string}. | description: when a user has tagged friends in their status. It can either say just one name, or a list
		QT_TR_NOOP("with %1.");
		//= with_namestring_at_placename
		//: value: with {name-string} at {place-name}. | description: when a user has tagged friends and a place in their status
		QT_TR_NOOP("with %1 at %2.");
		//= work
		//: value: Work | description: A header for work information in the About section of a user's profile
		QT_TR_NOOP("Work");
		//= worked_at_company
		//: value: Worked at {company} | description: Describes a place where a user worked.
		QT_TR_NOOP("Worked at %1");
		//= write_a_commentu2026
		//: value: Write a comment… | description: Placeholder text displayed in comment composer
		QT_TR_NOOP("Write a comment…");
		//= write_post
		//: value: Write Post | description: Button label for posting on the wall of a friend/group/etc
		QT_TR_NOOP("Write Post");
		//= write_somethingu2026
		//: value: Write something… | description: [stream_write_hint]
		QT_TR_NOOP("Write something…");
		//= yes
		//: value: Yes | description: [yes]
		QT_TR_NOOP("Yes");
		//= yes__dialog_yes_affirmative_button_on_generic_dialog
		//: value: Yes | description: [dialog_yes] affirmative button on generic dialog
		QT_TR_NOOP("Yes");
		//= yesterday
		//: value: Yesterday | description: Timestamp occurs yesterday
		QT_TR_NOOP("Yesterday");
		//= yesterday_at_time
		//: value: Yesterday at {time} | description: [time_yesterday_at]
		QT_TR_NOOP("Yesterday at %1");
		//= you_and_name_like_this
		//: value: You and {name} like this. | description: Indicator that you and another named person likes story. [stream_you_and_one_other_named_like_this]
		QT_TR_NOOP("You and %1 like this.");
		//= you_and_others_like_main
		QT_TR_NOOP("You, %1 and %Ln other like this.","",count);
		//= you_and_others_like_substitution
		QT_TR_NOOP("%Ln other","",count);
		//= you_are_now_friends
		//: value: You are now friends | description: Feedback confirming accepted friend request telling the user he is now friends with the target [requests_now_friends]
		QT_TR_NOOP("You are now friends");
		//= you_do_not_have_permission_to_access_device_location
		//: value: You do not have permission to access device location. | description: The error message shown when the user tries to view nearby places when the device's parental controls or IT Policy permission denies location access
		QT_TR_NOOP("You do not have permission to access device location.");
		//= you_hosted
		//: value: You hosted. | description: The status description for a past event where the user was the host
		QT_TR_NOOP("You hosted.");
		//= you_like_this
		//: value: You like this. | description: [stream_you_like_this]
		QT_TR_NOOP("You like this.");
		//= you_missed_it
		//: value: You missed it. | description: The status description for a past event where the user did not reply to the RSVP.
		QT_TR_NOOP("You missed it.");
		//= you_said_maybe
		//: value: You said maybe. | description: event rsvp info - not sure
		QT_TR_NOOP("You said maybe.");
		//= your_message_was_not_sent
		//: value: Your message was not sent. | description: [retry_send_heading_alt1] Heading for the dialog to tell the user the send failed
		QT_TR_NOOP("Your message was not sent.");
		//= your_message_was_not_sent_tap_try_again_to_send_this_message
		//: value: Your message was not sent. Tap "Try Again" to send this message. | description: [retry_send_heading_alt1] Heading for the dialog to tell the user the send failed
		QT_TR_NOOP("Your message was not sent. Tap \"Try Again\" to send this message.");
		//= youre_going
		//: value: You're going. | description: event rsvp info - attending
		QT_TR_NOOP("You're going.");
		//= youre_hosting
		//: value: You're hosting. | description: The status description for an upcoming event where the user is the host.
		QT_TR_NOOP("You're hosting.");
		//= youve_been_poked
		//: value: You've been poked | description: Title of a screen that shows someone who poked you.
		QT_TR_NOOP("You've been poked");
		//= send_as_message
		//: String for button to share a post as a private message.
		QT_TR_NOOP("Send as Message");
		//= how_would_you_like_to_share
		//: Body for dialog box asking user which share option (Write Post/Send as Message) to choose.
		QT_TR_NOOP("How would you like to share?");
		//= delete_dialog_title
		//: The title of a confirmation dialog. This dialog comes up when a user tries to delete a post or a photo or a link.
		QT_TR_NOOP("Delete");
		//= delete_post_dialog_message
		//: The body message of a confirmation dialog asking the user whether they really want to delete a Facebook post.
		QT_TR_NOOP("Do you want to delete this post?");
		//= deleting_post_toast_body
		//: The body of a toast that shows when the user is waiting as the post he or she selected for deletion is in the process of being deleted.
		QT_TR_NOOP("The selected post is being deleted");
		//= deleting_toast_status
		//: The caption of a toast that shows up when the user is waiting for an Facebook post or photo or link to finish being deleted. This caption usually sit below or next to a progress spinner.
		QT_TR_NOOP("Deleting…");
		//= delete_post_success_toast_body
		//: The message for a toast that shows after he or she has successfully deleted a post.
		QT_TR_NOOP("Post was deleted successfully");
		//= delete_post_failed_toast_body
		//: The body of a toast that shows when the app is unable to delete a post after attempting to do so.
		QT_TR_NOOP("Deleting the post failed");
		//= photos_limit_dialog_title
		//: The title to a warning dialog that pops up when the user tries to attach too many photos to a status update.
		QT_TR_NOOP("Photos Limit");
		//= photos_limit_dialog_message
		//: The body of a warning dialog, popping up when the user tries to attach too many photos to a status update.
		QT_TR_NOOP("Sorry, you can attach up to %Ln photo(s) to a status update.","",count);
		//= set_as_profile_picture_set_as_option
		//: When the user tap-and-hold on a photo from the device's Photos app, they can choose the Set-As context menu. Then, list of options will show up, and this text represents the option to set the selected photo as the user's new Facebook profile picture.
		QT_TR_NOOP("Facebook Profile Picture");
		//= post_function_dialog_hide_post_button
		//: Label for a button to allow a user to hide a post
		QT_TR_NOOP("Hide Post");
		//= post_function_dialog_delete_post_button
		//: Label for a button to allow a user to delete a post
		QT_TR_NOOP("Delete Post");
		//= hiding_post_toast_body
		//: Label for a toast for when a post is being hidden
		QT_TR_NOOP("The selected post is being hidden");
		//= hiding_toast_status
		//: Label for a toast for when a post is in the process of being hidden
		QT_TR_NOOP("Hiding...");
		//= hide_post_success_toast_body
		//: Label for a toast for when a post has successfully been hidden
		QT_TR_NOOP("Post was hidden successfully");
		//= hide_post_failed_toast_body
		//: Label for a toast for when hiding a post has failed
		QT_TR_NOOP("Hiding the post failed");
		//= post_function_dialog_message
		//: Body for a post function dialog asking the user which action to take on the post
		QT_TR_NOOP("Which action would you like to take on this post?");
		//= post_success_toast_body
		//: This is a message that appears in a dialog to the user, so that they know their message was successfully published
		QT_TR_NOOP("Post successful");
		//= archiving_toast_status
		//: A short message shown in a toast or dialog to indicate that the app is in the process of archiving a message
		QT_TR_NOOP("Archiving…");
		//= friend_button_screenreader_name
		//: Screen reader name for friend button on main feed screen
		QT_TR_NOOP("friends");
		//= message_button_screenreader_name
		//: Screen reader name for message button on main feed screen
		QT_TR_NOOP("messages");
		//= notification_button_screenreader_name
		//: Screen reader name for notification button on main feed screen
		QT_TR_NOOP("notifications");
		//= sidebar_button_screenreader_name
		//: Screen reader name for sidebar button on main feed screen
		QT_TR_NOOP("side bar");
		//= divebar_button_screenreader_name
		//: Screen reader name for divebar button on main feed screen
		QT_TR_NOOP("Chat bar");
		//= chatsetting_button_screenreader_name
		//: Screen reader name of chat settings button on divebar screen
		QT_TR_NOOP("chat settings");
		//= newchatgroup_button_screenreader_name
		//: Screen reader name for the create chat group button in the Group Chat header inside the divebar
		QT_TR_NOOP("Start group chat");
		//= tagpeople_button_screenreader_name
		//: Screen reader name for the tag people button in the compose status screen
		QT_TR_NOOP("Tag people");
		//= addlocation_button_screenreader_name
		//: Screen reader name for add location button in the compose status screen
		QT_TR_NOOP("Add location");
		//= uploadpicture_button_screenreader_name
		//: Screen reader name for hte upload picture button in the compose status screen
		QT_TR_NOOP("Upload pictures");
		//= selectalbum_button_screenreader_name
		//: Screen reader name for the select album button in the compose status screen
		QT_TR_NOOP("Select album");
		//= setaudience_button_screenreader_name
		//: Screen reader name for the set audience button in the compose status screen
		QT_TR_NOOP("Set audience");
		//= chatdetail_button_screenreader_name
		//: Screen Reader name for the chat detail button in the message screen
		QT_TR_NOOP("Chat detail");
		//= sidebarcollapse_button_screenreader_name
		//: Screen reader string added to the sidebar header button to for collapsing a section
		QT_TR_NOOP("Collapse ");
		//= sidebarexpand_button_screenreader_name
		//: Screen reader string added to the sidebar header button for expanding a section
		QT_TR_NOOP("Expand ");
		//= newmessage_button_screenreader_name
		//: Screen reader name for the new message button in the sidebar->messages screen
		QT_TR_NOOP("New message");
		//= like_button_screenreader_name
		//: Screen reader name for the like button in the view image screen
		QT_TR_NOOP("Like");
		//= comment_button_screenreader_name
		//: Screen reader name for the comment button in the view image screen
		QT_TR_NOOP("Comments");
		//= modifypost_button_screenreader_name
		//: Screen reader name for the modify post button found in the stories in the user's own timeline
		QT_TR_NOOP("Modify post");
		//= photostory_photo_screenreader_name
		//: Screen reader name for when single tapping on a photo in a single photo story.
		QT_TR_NOOP("Attached photo");
		//= photostory_fbvideo_screenreader_name
		//: Screen reader name when single tapping on a Facebook video in a video story
		QT_TR_NOOP("Attached video");
		//= linkstory_link_screenreader_name
		//: Screen reader name spoken when tapping link embedded in a newsfeed/timeline story. It is spoken before reading the link's information.
		QT_TR_NOOP("Attached Link: ");
		//= checkinuser_tag_screenreader_name
		//: Screen reader text spoken when user single taps in a profile picture tagged in a check-in. %1 is replaced with the name of the user.
		QT_TR_NOOP("Checked in with %1.");
		//= checkin_tag_screenreader_name
		//: Screen reader text spoken when user taps on a check-in tag that contains no user tags. %1 & %2 are replaced by location's name and catetory respectively.
		QT_TR_NOOP("Attached check-in: %1 , %2");
		//= message_listitem_screenreader_name
		//: Screen reader name read when user single taps in a list item when the message popup window is present. %1 is replaced by the sender's name, %2 replaced by the time of the last message sent.
		QT_TR_NOOP("Message from: %1, last sent: %2");
		//= upcomingeventbasicinfo_listitem_screenreader_name
		//: Screen reader text read when user single taps on a non-birthday event in the event list. %1 is replaced by the event name, while %2 is replaced by the event date/time.
		QT_TR_NOOP("Upcoming event: %1, on %2");
		//= birthdayeventbasicinfo_listitem_screenreader_name
		//: Screen reader text read when user single taps on a birthday event in the event list. %1 is replaced by the person's name, %2 is replaced by the birth date.
		QT_TR_NOOP("Birthday: %1, on %2");
		//= birthdayeventextrainfo_listitem_screenreader_name
		//: Screen reader text read when user single taps on a birthday event in the event list. %1 is replaced by the age of the user (i.e. 24 years old).
		QT_TR_NOOP("this person will be %1");
		//= pasteventbasicinfo_listitem_screenreader_name
		//: Screen reader text read when user single taps on a past event in the event list. %1 is replaced by the event name, %2 is replaced by the event date.
		QT_TR_NOOP("Past event: %1, was on %2");
		//= new_stories
		//: Label for a button that indicates new stories are available. Tapping the button loads the new stories. NOTE: In English, this says "New Story" or "New Stories". The number in brackets is omitted. You should omit the number too if your language allows.
		QT_TR_NOOP("(%n) New Stories","",count);
		//= checkinoverflow_tag_screenreader_name
		//: Screen reader text spoken when user single taps on the +## picture tag in a check-in story. %n is replaced by the number in that tag.
		QT_TR_NOOP("Checked in with %n other people.","",count);
		//= multiphotostory_photo_screenreader_name
		//: Screen reader name spoken when user single taps on photos included in a multi-photo story. %1 is replaced by the index of the photo tapped; %n is replaced by the total number of photos in the story.
		QT_TR_NOOP("Attached photos: %1 of %n","",count);
		//= generic_loading
		//: A generic string for when something is loading followed by a unicode ellipsis
		QT_TR_NOOP("Loading…");
		//= failed_to_get_a_response_please_try_again_later
		//: Error message shown when a network connection times out.
		QT_TR_NOOP("Failed to get a response. Please try again later.");
		//= facebook_did_not_return_any_new_stories__please_try_again_later
		//: When trying to fetch new post stories from facebook via a pull to refresh, the server returned an error or no stories, thus asking the user to try again later.
		QT_TR_NOOP("Facebook did not return any new stories.  Please try again later.");
		//= top_stories_dialog_option
		//: An option inside a popup dialog. The dialog allows the user to choose the sort order for newsfeed stories. Top Stories means that stories will be ordered by importance (not chronologically)
		QT_TR_NOOP("Top Stories");
		//= most_recent_dialog_option
		//: An option inside a popup dialog. This dialog allows the user the select the order by which newsfeed stories are sorted. Most Recent means that stories will be sorted chronologically (instead of by importance).
		QT_TR_NOOP("Most Recent");
		//= newsfeed_sort_order_options_screenreader_name
		//: screen reader text spoken to users when they click on an options button that will open up a popup dialog. This popup dialog allows the user to select the order by which newsfeed stories will be sorted.
		QT_TR_NOOP("newsfeed sort order options");
		//= title__unsent_message
		//: Title for dialog when user has messages that are not sent.
		QT_TR_NOOP("Unsent Message");
		//= discard_message_dialog
		//: Dialog text to warn the user about discarding unsent message.
		QT_TR_NOOP("You have an unsent message. Are you sure you want to discard this message?");
		//= sort_by
		//: A string for allowing the user to choose the option for sorting their news feed
		QT_TR_NOOP("Sort By");
		//= attach_photo
		//: Text associatd with the attach photo action bar item in the messages screen
		QT_TR_NOOP("Attach Photo");
		//= invited
		//: Title for Event Guests Box showing people who have not yet replied to the event.
		QT_TR_NOOP("Invited");
		//= unposted_comment_dialog_title
		//: Title of dialog that pops up when user leaves the comment screen before posting their comment
		QT_TR_NOOP("Unposted Comment");
		//= unposted_comment_dialog_body
		//: Body of dialog that pops up when user leaves the comment screen before posting their comment
		QT_TR_NOOP("You have an unposted comment. Are you sure you want to discard this comment?");
		//= share_privacy_warning
		//: Warning displayed when sharing a non public status post.
		QT_TR_NOOP("Some people may not be able to see this attachment because of its privacy settings.");
		//= userlist_friends_heading
		//: heading for friends that are not suggested in a list of friends.
		QT_TR_NOOP("Friends");
		//= userlist_suggestions_heading
		//: heading for suggested friends in a list of friends.
		QT_TR_NOOP("Suggestions");
		//= post_function_dialog_actions_title
		//: Title for dialog that is displayed when the user presses the downward arrow on a post on the newsfeed.
		QT_TR_NOOP("Actions");
		//= post_function_dialog_edit_post_button
		//: Label for a button to allow a user to edit a post
		QT_TR_NOOP("Edit Post");
		//= edit_success_toast_body
		//: Toast that shows up after successfully editing a post/comment
		QT_TR_NOOP("Edit Successful");
		//= improved_news_feed_nux
		//: NUX string to educate users that news feed has been improved to show more stories and content
		QT_TR_NOOP("Improved News Feed: Get more stories and content in your News Feed");
		//= active_frame_support_nux
		//: NUX string to educate users that in a minimized state, this app will scroll through the recent notifications and show the notification count
		QT_TR_NOOP("Active Frame Support: Facebook when minimized, will display the 5 most recent notifications as well as the updated notifications count");
		//= poke_from_notification_nux
		//: NUX string to educate users of the ability to poke other users from a notification
		QT_TR_NOOP("Poke Back: Now you can poke a user back directly from notifications");
		//= rename_albums_nux
		//: NUX string to educate users of the ability to rename photo albums
		QT_TR_NOOP("Rename User Albums: Power to rename albums to your liking");
		//= comment_function_dialog_edit_comment_button
		//: Label for a button to allow a user to edit a comment.
		QT_TR_NOOP("Edit Comment");
		//= comment_function_dialog_delete_comment_button
		//: Label for a button to allow a user to delete a comment.
		QT_TR_NOOP("Delete Comment");
		//= comment_function_dialog_message
		//: Body for a comment function dialog asking the user which action to take on the comment.
		QT_TR_NOOP("Which action would you like to take on this comment?");
		//= edit_comment__header_text
		//: Header text for when displaying an editor editing comments.
		QT_TR_NOOP("Edit Comment");
		//= chat_settings
		//: Title for dialog for the divebar settings.
		QT_TR_NOOP("Chat Settings");
		//= there_was_a_problem_editing_this_post
		//: Error string for when the API returns an error trying to edit a post.
		QT_TR_NOOP("There was a problem editing this post. Please try again later.");
		//= play
		//: Media player play button text
		QT_TR_NOOP("Play");
		//= pause
		//: Media player pause button text
		QT_TR_NOOP("Pause");
		//= loading_
		//: Message shown while video player is loading
		QT_TR_NOOP("Loading ...");
		//= unable_to_play_media
		//: Media player error message displayed when media cannot be played
		QT_TR_NOOP("Unable to play media");
		//= media_playback_prohibited_by_drm
		//: Media player error message displayed when DRM prohibits playback
		QT_TR_NOOP("Media playback prohibited by DRM");
		//= unable_to_open_media
		//: Media player error message diplayed when media cannot be open
		QT_TR_NOOP("Unable to open media");
		//= media_playback_error
		//: Media player error message displayed when playback fails
		QT_TR_NOOP("Media Playback Error");
		//= show_video
		//: Used in media player to show video
		QT_TR_NOOP("Show Video");
		//= failed_to_fetch_previous_comments
		//: String shown in a toast when the app fails to load previous comments in the post comment bubble screen
		QT_TR_NOOP("Failed to fetch previous comments.");
		//= edit_album
		//: String that is used as a title for the dialog that shows up on clicking the editable icon in the photo list item in the Albums tab
		QT_TR_NOOP("Edit Album");
		//= rename
		//: String used as a Label for the button that is shown in rename album dialog to execute the rename action
		QT_TR_NOOP("Rename");
		//= rename_album
		//: String used as a Label for the rename album action that is shown in the edit album dialog shown on clicking the editable icon on the list item in Albums Tab
		QT_TR_NOOP("Rename Album");
		//= delete_album
		//: String used as a Label for the delete album action that is shown in the edit album dialog shown on clicking the editable icon on the list item in Albums Tab
		QT_TR_NOOP("Delete Album");
		//= 1_hour_ago
		//: value: 1 hour ago | description: Timestamp between 1 and 2 hours ago
		QT_TR_NOOP("1 hour ago");
		//= sort_your_newsfeed_gear_icon_nux
		//: NUX string to educate users of the gear icon that allows users to toggle between sorting newsfeed by most recent and top stories
		QT_TR_NOOP("Sort your newsfeed: Gear icon next to Newsfeed sorts between Most Recent and Top Stories");
		//= emojis_use_your_favorite_smiley_faces_nux
		//: NUX string to educate users of the emoji feature to have animated conversations in messages
		QT_TR_NOOP("Emojis: Use your favorite Smiley faces and others for animated conversations");
		//= check_in_map_view_nux
		//: NUX string to educate users of the map view feature added to check-ins
		QT_TR_NOOP("Check-in: Now with a map view");
		//= new_album_title
		//: String that is used as a title for the rename album dialog that shows up on selecting the rename album
		QT_TR_NOOP("New Album Title");
    
    }
}