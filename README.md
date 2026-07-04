# PinSlim

A jailbreak tweak that shrinks the **pinned-conversations grid** in Messages so
the pins take up less room.

Messages lays out the pinned pins as a fixed-column grid (3 columns in portrait,
big avatars, wrapping to extra rows). PinSlim adds columns to the grid so the
avatars shrink and more pins fit per row — less size, less wasted space.

|  | |
|---|---|
| **Bundle** | `com.apple.MobileSMS` (Messages) |
| **Jailbreak** | rootless (Dopamine / palera1n / roothide). `THEOS_PACKAGE_SCHEME = rootless`, `ARCHS = arm64 arm64e` |
| **Tested** | iPhone 14 Pro Max, iOS 16.3.1 |

## What it does

Two hooks in ChatKit:

- `-[CKConversationListCollectionViewLayout numberOfPinnedConversationColumnsForLayoutStyle:]`
  → `+2` columns (3 → 5). The pin avatar fills its cell, so **column count is the
  real size lever** — more columns means narrower cells, smaller avatars, and more
  pins per row (fewer rows).
- `+[CKPinnedConversationView _preferredAvatarViewDiameterForLayoutStyle:]`
  → `×0.65`. A safety net that shrinks the avatar in any layout state where the
  preferred diameter is the binding constraint.

Both are tunable via `kExtraColumns` / `kPinScale` at the top of `Tweak.x`.

## Install

Add the repo to Sileo/Zebra and install **PinSlim**:

```
https://guacforlife.github.io/repo/
```

Or grab the `.deb` from [Releases](../../releases) and install it manually.

## Build

Requires [Theos](https://theos.dev).

```sh
export THEOS=~/theos
make package        # -> packages/com.guacforlife.pinslim_<ver>_iphoneos-arm64.deb
```

A MobileSMS-only tweak loads on app launch, so no respring is needed — just
relaunch Messages after installing.

## License

MIT
