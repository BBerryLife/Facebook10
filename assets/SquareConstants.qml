import bb.cascades 1.0

Container { id: constants
    function getPropertyByName(name) {
        return eval(name);
    }
    
    attachedObjects: [
        ConversionUtility { id: cu }
    ]
    
    property real defaultXSmallPadding: cu.scale(0.45);
    property real defaultSmallPadding: cu.scale(0.9);
    property real defaultMediumPadding: cu.scale(1.8);
    property real defaultLargePadding: cu.scale(2.7);
    property real defaultXLargePadding: cu.scale(3.6);
    
    property real defaultSmallImageSize: cu.scale(9.0);
    property real defaultMediumImageSize: cu.scale(14.4);
    property real defaultLargeImageSize: cu.scale(22.5);
    
    property real defaultSmallIconSize: cu.scale(2.25);
    property real defaultMediumIconSize: cu.scale(2.88);

    property real defaultHeaderItemHeight: cu.scale(6.3);
    property real defaultHeaderItemFontSizeValue: 7.2;
    property real defaultHeaderItemLeftPadding: cu.scale(1.8);

    property real defaultTagListItemHeight: cu.scale(7.29)

    property real defaultTextItemHeight: cu.scale(9.0);
    
    property real defaultElaborateItemHeight: cu.scale(14.4);

    property real defaultFriendItemImageSize: cu.scale(9.9);
    property real defaultFriendItemImageRightMargin: cu.scale(1.8);
    property real defaultFriendItemFontSizeValue: 9.0;

    property real defaultSmallProfilePicSize: cu.scale(7.2);
    property real defaultProfilePicSize: cu.scale(10.8);
    property real defaultLargeProfilePicSize: cu.scale(18.0);

    property real defaultSmallActivityIndicatorSize: cu.scale(6.3);
    property real defaultMediumActivityIndicatorSize: cu.scale(9.0);

    property real defaultButtonHeight: cu.scale(7.65);
    property real defaultButtonTextIconGap: cu.scale(1.35);
    property real defaultButtonFontSizeValue: 6;
    property real defaultButtonPadding: cu.scale(0.9);

    property real defaultCheckmarkSize: cu.scale(4.32);

    property real defaultChevronWidth: cu.scale(1.8);
    property real defaultChevronHeight: cu.scale(2.34);
    
    property real defaultOverlayButtonHeight: cu.scale(6.3);
    property real defaultOverlayButtonSidePadding: cu.scale(2.25);
    property real defaultOverlayButtonScreenGap: cu.scale(3.0);

    property real navigationBarHeight: cu.scale(9.3);
    property real publisherBarHeight: navigationBarHeight;
    property real publisherBarIconSize: cu.scale(3.96);
    property real feedErrorBarHeight: cu.scale(6);
    property real refreshListViewHeight: cu.scale(14);
    property real sidebarButtonTopPadding: cu.scale(0.67);
    property real sidebarButtonBottomPadding: cu.scale(0.22);
    property real sidebarButtonLeftPadding: cu.scale(1.67);
    property real sidebarButtonRightPadding: cu.scale(1.22);

    property real sidebarItemHeight: cu.scale(9.9);
    property real sidebarItemIconSize: cu.scale(6.12);
    property real sidebarItemIconSideMargin: cu.scale(1.8); 
    property real sidebarItemFontSizeValue: 8.1;
    property real sidebarItemGearIconSize: cu.scale(7.2);
    property real sidebarHeaderItemHeight: defaultHeaderItemHeight;
    property real sidebarHeaderItemLeftPadding: defaultMediumPadding;
    property real sidebarHeaderItemRightPadding: cu.scale(1.62);
    property real sidebarHeaderItemFontSizeValue: 6;
    property real sidebarHeaderArrowSize: cu.scale(3.24);
    property real sidebarSearchBarFontSizeValue: 7.2;
    property real sidebarSearchBarTextFieldHeight: cu.scale(6.75);
    property real sidebarSearchBarTextFieldSideMargin: cu.scale(1.5);
    property real sidebarSearchBarSearchIconWidth: cu.scale(3.06);
    property real sidebarSearchBarSearchIconHeight: cu.scale(2.97);
    property real sidebarSearchItemSecondaryTextFontSizeValue: 4.5;
    property real divebarAddIconDimension: cu.scale(3.4);
    property real divebarOnlineStatusIconSize: cu.scale(2.2);
    property real divebarMobileStatusIconSize: cu.scale(4.0);
    property real divebarSettingsIconSize: cu.scale(6.8);
    property real chatFavouritesPinIconSize: cu.scale(5.8);

    property real loginButtonMinWidth: cu.scale(36.0);
    property real loginFacebookLogoWidth: cu.scale(40.59);
    property real loginFacebookLogoHeight: cu.scale(8.82);
    
    property real composerItemHeight: navigationBarHeight;
    property real composerHeaderHeight: sidebarHeaderItemHeight;
    property real composerPhotoSetItemSpacing: cu.scale(0);
    property real composerAttachmentBarHeight: cu.scale(10.0);
    property real composerAttachmentBarIconWidth: cu.scale(10.0);
    property real composerAttachmentBarIconHeight: cu.scale(8.0);
    property real composerAttachmentBarAudienceWidth: cu.scale(6.3);
    property real composerAttachmentBarAudienceHeight: cu.scale(5.1);
    property real composerTextAreaMinHeight: cu.scale(9.0);
    property real composerToFieldHeight: cu.scale(22.0);
    property real composerToFieldLandscapeHeight: cu.scale(22.0);
    property real composerToFieldCollapsedHeight: cu.scale(22.0);
    property real composerAudienceMinHeight: cu.scale(47.78);
    property real composerPhotoActionsContainerHeight: cu.scale(17.4);
    property real composerShareWarningIconHeight: cu.scale(3.7);

    property real jewelIconSize: cu.scale(7.44);
    property real jewelIconsGap: cu.scale(3.0);
    property real jewelBadgeTranslationY: cu.scale(0.56);
    property real jewelBadgeTranslationXGreaterThanNinetyNine: cu.scale(2);
    property real jewelBadgeTranslationXGreaterThanNine: cu.scale(1);
    property real jewelSidebarIconSize: cu.scale(6);
    property real jewelSidebarIconSidePadding: cu.scale(2.4);
    property real barButtonSidePadding: cu.scale(2.5);
    property real barButtonTopBottomPadding: cu.scale(1.5);
    property real barButtonImageSidePadding: cu.scale(1.77);
    property real barButtonImageTopBottomPadding: cu.scale(0.44);
    property real barButtonImageHeight: cu.scale(5.6);

    property real bubbleOffsetTop: cu.scale(8.1);
    property real bubbleArrowOffset: cu.scale(11);
    property real bubbleBottomPadding: cu.scale(9);
    property real bubblePadding: cu.scale(2);
    property real bubbleArrowWidth: 68;
    property real bubbleArrowHeight: 39;
    // There's a gap between title bar and the bottom of the arrow that we
    // account for here:
    property real bubbleArrowTitleGapOffset: 6;
    property real bubbleTopEdgeHeight: 6;
    property real bubbleBorderTopPadding: cu.scale(8.1);
    property real bubblePopOverTopCornerPadding: 20;
    property real bubbleComposeMessagePadding: cu.scale(1.53);
    property real bubbleLabelTopPadding: cu.scale(2.25);
    property real bubbleComposeIconSize: cu.scale(5.4);

    property real userCoverPhotoHeight: cu.scale(29.44);
    property real pageCoverPhotoHeight: cu.scale(29.44);
    property real pageEmptyCoverPhotoHeight: cu.scale(27.5);

    property real singlePhotoDisplayGap: cu.scale(2);
    property real singleNestedPhotoDisplayGap: cu.scale(12.4);
    property real multiPhotoImageWidth: cu.scale(70.22);
    property real multiPhotoDisplayGap: cu.scale(8.8);
    property real multiPhotoOverflowAdjustmentX: cu.scale(-4.9);
    property real multiPhotoStackSidePadding: cu.scale(4.7);
    property real photoShadowSideSlice: cu.scale(0.6);
    property real videoPlayButtonSize: cu.scale(11.9);

    property real linkStoryPhotoSize: cu.scale(12);

    property real carouselBubbleSizeSmall: cu.scale(44.44);
    property real carouselBubbleSizeMedium: cu.scale(68.89);
    property real carouselBubbleSizeLarge: cu.scale(68.89);
    property real carouselTextGradientHeight: cu.scale(28.89);
    property real carouselBubbleTitleBarHeight: cu.scale(9.0);
    property real carouselOverlayActionIconWidth: cu.scale(8.1);
    property real carouselOverlayActionIconHeight: cu.scale(9.0);
    property real carouselOverlayActionIconSideMargin: cu.scale(0.27);
    property real carouselCaptionFontSizeValue: 6.3;

    property real commentsBubbleCardModeTopPadding: cu.scale(4.0);
    property real commentsBubbleCardModeBottomPaddingPortrait: cu.scale(0.0);
    property real commentsBubbleCardModeBottomPaddingLandscape: cu.scale(0.0);
    property real commentsBubbleSidePadding: cu.scale(3.6);
    property real commentsBubbleBottomPadding: cu.scale(5.0);
    property real commentsBubbleTopPadding: defaultLargePadding;
    property real commentsBubbleIconSize: cu.scale(3.5);
    property real commentsBubbleLikeSummaryMinHeight: cu.scale(6.3);
    
    property real commentBarPadding: cu.scale(1.26);
    property real commentBarMaxHeight: cu.scale(18.0);
    property real commentBarTextFieldMinHeight: cu.scale(7.5);
    property real commentBarPictureButtonIconSize: cu.scale(5.4);
    
    property real storyChildParentGap: cu.scale(0.45);
    property real storyTopPadding: cu.scale(1.8);
    property real storySidePadding: 20; // this must be hard coded because it depends on a nine-patch image that is not scaled
    property real storyBottomPadding: cu.scale(1.35);
    property real storyBodyContainerSidePadding: cu.scale(1.8);
    property real storyBodyContainerTopPadding: cu.scale(1.35);
    property real storyBodyContainerBottomPadding: cu.scale(1.8);
    property real storyBodyContainerBottomPaddingWithLikesComments: cu.scale(2.25);
    property real storyHeaderBottomMargin: cu.scale(1.8);
    property real storyMessageBottomMargin: cu.scale(0.45);
    property real storyBodyTopBottomMargin: cu.scale(1.35);
    property real storyLikesCommentsContainerTopMargin: cu.scale(0.45);
    property real storyAuthorImageRightMargin: cu.scale(1.35);
    property real storyFunctionButtonPadding: cu.scale(0.36);
    property real storyFunctionButtonWidth: cu.scale(4.59);
    property real storyFunctionButtonHeight: cu.scale(3.6);
    property real storyHeaderAudienceImageSize: cu.scale(2.25);
    property real nearbyPlaceCellHeight: cu.scale(9.9);
    property real searchBarHeight: cu.scale(9.9);
    
    property real likeStoryCoverPhotoHeight: cu.scale(20.0);
    
    property real albumCellSize: cu.scale(10.8);

    property real commentAuthorImageSize: cu.scale(10);

    property real eventCellHeight: defaultElaborateItemHeight;
    property real eventMapHeight: cu.scale(18.0);

    property real feedbackBarHeight: cu.scale(8.1);
    property real feedbackBarButtonShadowOffset: cu.scale(0.2);
    property real feedbackBarButtonImageWidth: cu.scale(3.8);
    property real feedbackBarButtonImageHeight: cu.scale(9);
    property real feedbackBarButtonImageTextGap: cu.scale(2);
    property real feedbackBarButtonTextOffsetY: cu.scale(-0.1);
    property real likesSummaryHeight: feedbackBarHeight;
    property real viewPreviousHeight: feedbackBarHeight;

    property real profileItemCellSizePortrait: cu.scale(22.22);
    property real profileItemCellSizeLandscape: cu.scale(22.22);
    property real profileNameLeftPadding: cu.scale(24.3);
    property real profileNameTopPadding: cu.scale(4.5);
    property real profileHeaderYTranslation: cu.scale(-12.6);
    property real profileInfoMinHeight: cu.scale(13.5);
    property real profileMenuItemWidth: cu.scale(17.28);
    property real profileMenuItemImageHeight: cu.scale(11.52);
 
    property real pageVerifiedCheckImageHeight: cu.scale(5.0);
 
    property real systemNavigationBarHeightPortrait: cu.scale(11.11); // smaller than ratio because of screen size
    property real systemNavigationBarHeightLand: cu.scale(11.11); // smaller than ratio because of screen size

    property real coverPhotoAdjustmentPortrait: cu.scale(0);
    property real coverPhotoAdjustmentLandscape: cu.scale(0);
    
    property real photoCropperFrameSize: cu.scale(53.0);

	property real notificationListItemTypeImageHeight: cu.scale(2.6);
    property real notificationItemTitleFontSizeValue: 6
    property real notificationItemTitleLineHeight: 0.90
	
    property real dimensionForSinglePhotoInMessage: cu.scale(41.04);
    property real dimensionForTwoPhotosInMessage: cu.scale(19.8);
    property real dimensionForMoreThanTwoPhotosInMessage: cu.scale(14.4); 
    
    property real threadItemTitleTopPadding: cu.scale(0.68);
    property real threadItemTitleFontSizeValue: 7;
    property real threadItemSnippetTopPadding: cu.scale(5.22);
    property real threadItemSnippetFontSizeValue: 6.6;
    property real threadItemImageRightMargin: cu.scale(1.8);
    property real threadAdminMessageIconSize: cu.scale(2.7);
    property real threadAdminMessageLeftPadding: cu.scale(5.76);
    property real threadInfoBannerHeight: cu.scale(23.4);
    property real threadInfoActionIconSize: cu.scale(4.32);
    property real threadStickerSize: cu.scale(27.0);
    
    property real messageComposerToTokenHeight: cu.scale(6.0);
    property real messageComposerBarMaxHeight: cu.scale(67.5);
    property real messageComposerBarMaxHeightWithPhoto: cu.scale(81.0);
    property real messageComposerBarPadding: cu.scale(1.35);
    property real messageComposerBarTextFieldMinHeight: cu.scale(5.8);
    property real messageComposerBarTextFieldMaxHeight: cu.scale(16.2);
    property real messageComposerBarTextActionButtonIconSize: cu.scale(3.78);

    property real emojiTabIconButtonImageSize: cu.scale(5.4);
    property real emojiTabButtonTopBottomPadding: cu.scale(1.35);
    property real emojiButtonSize: cu.scale(8.64);
    property real emojiButtonIconSize: cu.scale(6.48);

    property real friendRequestFontSizeValue: 8.1;

    property real liveTileImageSize: cu.scale(8.75)
    property real liveTileJewelSize: cu.scale(7.5)

    // Surpress missing properties that will Warn when accessed if
    // not set.
    preferredWidth: 0; 
    preferredHeight: 0;
    leftMargin: 0;
    rightMargin: 0;
    topMargin: 0;
    bottomMargin: 0;
    minWidth: 0;
    maxWidth: 0;
    minHeight: 0;
    maxHeight: 0;

}
