## v0.15.0

- migrate to capacitor 9.0 (iOS 16+, Android minSdk 26 / compileSdk 37, AGP 9.4.1, Gradle 9.8.2)
- SPM: depend on `ionic-team/capacitor` instead of `capacitor-swift-pm`, drop the unused `Cordova` product
- update TestApp to capacitor 9
- README: document iOS 16 / Android API 26 requirements, remove outdated Android API < 18 warning

## v0.14.2

- Android: values that cannot be decrypted (e.g. restored by Auto Backup after reinstall) are removed when read, so they no longer stay in `keys()` and can't block `remove()`
- README: document Android Auto Backup and how to exclude `cap_sec.xml`

## v0.14.1

- Android: fix build failure with AGP 9 (`proguard-android.txt` is no longer supported), still compatible with AGP 8

## v0.14.0

- update to capacitor 8.6
- iOS: remove SwiftKeychainWrapper dependency, stored data stays readable
- iOS: fix `set` failing for some items saved by older versions
- iOS: keychain errors (e.g. device not unlocked since reboot) reject with the real error instead of "Item with given key does not exist"; `code` is the OSStatus, e.g. `-25308`
- iOS: values saved by v0.4.0 or older are no longer read; to keep them, update to v0.13.0 first and call `get` for each key
- iOS: if your AppDelegate uses SwiftKeychainWrapper to clear data after reinstall (README snippet), switch to the updated README snippet or add SwiftKeychainWrapper to your app
- update TestApp and iOS tests

## v0.13.0

- migrate to capacitor 8.0

## v0.12.0

- add support for SPM

## v0.11.0

- migrate to capacitor 7.0

## v0.10.0

- migrate to capacitor 6.0

## v0.9.0

- migrate to capacitor 5.0

## v0.8.1

- iOS - calling clear if storage if empty is not throwing an error

## v0.8.0

- migrate to capacitor 4.0
- for Capacitor 3.X.X install version v0.7.1
  - `npm install capacitor-secure-storage-plugin@0.7.1`

## v0.7.1

- iOS - access when a device is locked, but after first unlock of device

## v0.7.0

- based on current Capacitor 3.5.1 plugin template
- iOS - access when a device is locked
- fixed keys() on Web

## v0.6.2

- fix keys() serialization error on Android

## v0.6.1

- fix keys() serializable error on iOS

## v0.6.0

- migrate to capacitor 3.0
- for Capacitor 2.X.X install version v0.5.1
  - `npm install capacitor-secure-storage-plugin@0.5.1`

- import plugin in web project in Capacitor v3 is `import { SecureStoragePlugin } from 'capacitor-secure-storage-plugin';` directly, instead of import of Plugins from capacitor/cor

  e

## v0.5.1

- fix Capacitor version to 2.X.X

## v0.5.0

- added keys() method - warning: returns just keys saved from this version up
- iOS: instead on standard keychain, wrapper service is used
- migration is not needed, plugin saves new values to wrapped keychain and get method uses standard keychain as a fallback

## v0.4.0

- rebased on Capacitor v2 plugin template
- added getPlatform() method

## v0.3.2

- update Capacitor dependencies

## v0.3.1

- fix long string handling
