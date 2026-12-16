## 0.1.0









* `UIAutoresizingLegacyResize` now raises an internal inconsistency exception when legacy and contentMode autoresizing are mixed, instead of calling `abort()`
* `UINullLayer` raises an invalid argument exception when a name is set, instead of `abort()`
* `UIView` subview reordering raises an invalid index exception for out-of-range indices and an internal inconsistency exception when the view is not a subview of the receiver, instead of `abort()`






feature: add view caching demo and howto corpus

* new demo program showing `setNeedsCaching` compositing a view subtree as a single cached layer
* howto corpus (BRAIN.md, TOC.md) covering animation, clipping, hit-testing and view topics



feature: add performKeyEquivalent: and enable view render caching

* new -performKeyEquivalent: view method lets a view hierarchy handle keyboard shortcuts (Ctrl+Z, Ctrl+S) before the key is dispatched to the first responder, so shortcuts run regardless of focus; subviews are offered the key topmost first
* view render cache is now always active instead of being compiled out, so cached layer content is used in normal builds
* `_cacheLayer` is typed as id `<UILayer>` (usually a CAImageLayer) instead of a generic id `<NSObject>`


### 0.0.3










* `exchangeSubviewAtIndex:withSubviewAtIndex:` now actually exchanges the two subviews instead of overwriting one of them
* subview pointer array access goes through ``_mulle_pointerarray_get_storage`` rather than touching ``_storage`` directly

### 0.0.2




* all library source files now carry explicit copyright and BSD license headers
* README rewritten with a UIView usage example and documentation guide links
* added cola usage guide

### 0.0.1

Various small improvements
