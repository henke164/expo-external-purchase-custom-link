# expo-external-purchase-custom-link

https://developer.apple.com/documentation/storekit/externalpurchasecustomlink

# Installation in managed Expo projects

```
npx expo install expo-external-purchase-custom-link
```

# Settings

```
{
  "expo": {
    ...
    "ios": {
      "bundleIdentifier": "com.your.bundleIdentifier",
      "entitlements": {
        "com.apple.developer.storekit.external-purchase": true,
      },
      "infoPlist": {
        "SKExternalPurchaseCustomLinkRegions": ["se"],
        "SKExternalPurchase": ["se"],
      }
    }
    ...
  }
}
```
