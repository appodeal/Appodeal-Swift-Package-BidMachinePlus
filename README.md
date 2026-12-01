# Appodeal BidMachine Plus Adapter — Swift Package

Swift Package Manager distribution of `AppodealBidMachinePlusAdapter`.
Version **0.2.0.12** uses BidMachine Plus **0.2.0** and requires Appodeal core
**4.4.3 or later, below 5.0.0**, and **iOS 15 or later**.

## Install both BidMachine adapters

Add these packages in Xcode and choose the exact versions below:

| Repository | Exact SPM version | Product |
| --- | --- | --- |
| https://github.com/appodeal/Appodeal-Swift-Package-BidMachinePlus | `20012.0.0` | `AppodealBidMachinePlusAdapter` |
| https://github.com/appodeal/Appodeal-Swift-Package-BidMachine | `3080002.0.0` | `AppodealBidMachineAdapter` |

Add both products to the application target. Appodeal core is a dependency of
both packages and is resolved automatically. To reproduce the 4.4.3 release,
pin `https://github.com/appodeal/Appodeal-Swift-Package` to `4.4.3` as well.

BidMachine Plus 0.2.0 and the direct adapter 3.8.0.2 both use BidMachine SDK
3.8.0. A direct adapter requiring BidMachine SDK 3.8.2 cannot resolve alongside
this version of BidMachine Plus. Keep the compatible exact versions above.

Add `$(inherited) -ObjC` to the app target's **Other Linker Flags** so that the
static adapter classes and Objective-C categories are loaded.

The BM+ package can also be used on its own. Its `BidMachinePlus` product already
includes BidMachine SDK, MediationAdapterAPI and OMSDK; the direct Appodeal
BidMachine adapter is needed only when the app uses that network separately.

## Release

The AppodealSDK-iOS `adapter_spm` lane builds the XCFramework and generates
`Package.swift`, checksums and the wrapper source. This README is copied from
`Adapters/AppodealBidMachinePlusAdapter/README.md` in that repository.

Adapter version `0.2.0.12` is encoded as tag `0020012.0.0`; SwiftPM resolves it
as `20012.0.0`. The release is available to consumers after the package PR is
merged and the tag is created.
