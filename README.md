# Power Dost

Vishal ka battery aur phone-performance app. **Made by Vishal.**

APK download: GitHub Releases me `PowerDost-1.0.apk` (ya jo latest ho).

## Ye app kya karta hai (aur sach me karta hai)

| Screen | Kya karta hai | Kaun sa Android API |
|---|---|---|
| Battery | level, charging speed (mA), time to full/empty ka andaaza, temperature, health, voltage, capacity ka andaaza | `BatteryManager`, `ACTION_BATTERY_CHANGED` |
| Apps | aaj kis app ne kitna screen time liya, kaun background me chal raha hai | `UsageStatsManager` (Usage access chahiye) |
| Purane | 10 / 30 / 60 din se jo app khula nahi | `UsageStatsManager` + launcher list |
| Safai | cache folders, `.log`/`.tmp` files, khali folders dhoondh ke saaf karna | `Environment` + file system (All files access chahiye) |
| Suraksha | SMS, call log, accessibility, device admin, overlay, install-apps permission wale apps | `PackageManager`, `AccessibilityManager`, `DevicePolicyManager` |
| Alerts | charger laga hone par 80% pe yaad dilana, 20% pe low alert, live "45% -> 80% tak 32 min" | `JobScheduler` (sirf charging me chalta hai) |
| Widget | home screen pe battery %, temperature, time to full | `AppWidgetProvider` |
| Trend | pichhle 7 din ka drain per day, charging comparison, safai ka record | local history (SharedPreferences) |

## Ye app kya NAHI karta

- **Virus scan nahi.** Android kisi app ko doosre app ke andar ka malware dekhne ya
  block karne nahi deta (root ke bina). Jo app "virus mila" dikhaye wo jhooth bolta hai.
- **Task killer nahi.** Apps ko zabardasti band karna battery bachata nahi, badha deta hai.
- **Internet permission hi nahi hai.** Manifest me `INTERNET` nahi hai, isliye koi data
  upload ho hi nahi sakta. Sab kuch phone me rehta hai.

## Build

`build.sh` poora APK banata hai (aapt2 + javac + d8 + apksigner), Gradle ki zarurat nahi.

```
KPASS=powerdost2026 ./build.sh <versionCode> <versionName>
```

Zaruri cheezein: Android build-tools 34 (`aapt2`, `d8`, `zipalign`, `apksigner`),
platform android-34 ka `android.jar`, aur JDK 17 (ya 11).
