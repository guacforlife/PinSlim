// PinSlim — shrink the pinned-conversations grid in Messages (com.apple.MobileSMS).
//
// The pinned pins are laid out by CKConversationListCollectionViewLayout as a
// fixed-column grid (3 columns in portrait). Each pin's avatar fills its cell,
// so the effective size lever is the COLUMN COUNT: more columns -> narrower
// cells -> smaller avatars, and more pins per row -> fewer rows -> less vertical
// space. We add two columns (3 -> 5) and also scale the preferred avatar
// diameter down (a no-op while avatars are cell-bound, but shrinks them in any
// layout state where the diameter is the binding constraint).
//
// Verified on iPhone 14 Pro Max / iOS 16.3.1 (Dopamine/Roothide). Only hooks
// with signatures confirmed from live calls are used.

#import <UIKit/UIKit.h>

static const CGFloat   kPinScale     = 0.65; // preferred avatar diameter multiplier
static const NSInteger kExtraColumns = 2;    // extra pinned-grid columns (3 -> 5)

%hook CKPinnedConversationView
+ (CGFloat)_preferredAvatarViewDiameterForLayoutStyle:(NSInteger)style {
    return %orig * kPinScale;
}
%end

%hook CKConversationListCollectionViewLayout
- (NSInteger)numberOfPinnedConversationColumnsForLayoutStyle:(NSInteger)style {
    return %orig + kExtraColumns;
}
%end
