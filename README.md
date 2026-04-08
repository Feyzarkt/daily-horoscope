> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS-Wearable Index](https://github.com/Explore-In-HMOS-Wearable/hmos-index).

# DailyHoroscopeApp

Daily Horoscope App is a horoscope application that saves user's horoscope and send daily reminders each morning. Users can read other horoscopes' daily comments with swiper functionality.

# Preview

<p align="left">
  <img src="screenshots/output1.png" width="24%">
  <img src="screenshots/output2.png" width="24%">
  <img src="screenshots/output3.png" width="24%">
  <img src="screenshots/output4.png" width="24%">
</p>

# Use Cases

- User can select birth date and see her/his own horoscope.
- By clicking the horoscope the horoscope is being saved to the storage.
- Swiper page is shown starts with the user's horoscope.
- By swiping other zodiac's descriptions can be read.
- **Improved:** Support for Digital Crown rotation to navigate horoscopes.
- **Improved:** Haptic feedback for interaction confirmations and state changes.
- **Improved:** Dark theme optimized for AMOLED efficiency.
- Daily notifications come to the wearable device.

# Technology
 
## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Vers 5.1.0.842
- **Libraries**: 
- `@kit.ArkUI`, 
- `@kit.NotificationKit`, 
- `@kit.BasicServicesKit`, 
- `@kit.PerformanceAnalysisKit`, 
- `@kit.AbilityKit`,
- `@kit.BackgroundTasksKit`, 
- `@kit.SensorServiceKit`

## Required Permissions

- "ohos.permission.KEEP_BACKGROUND_RUNNING",
- "ohos.permission.INTERNET",
- "ohos.permission.VIBRATE",
- "ohos.permission.PUBLISH_AGENT_REMINDER"

# Improvements Made

- **AMOLED Optimization**: Implemented a dark theme (#000000) for better battery efficiency.
- **Hardware Integration**: Added support for Digital Crown scrolling in `SwiperPage` and haptic feedback via the Vibrator API.
- **Logic & Persistence**: Refactored horoscope calculation for better accuracy using the `Horoscope` model class and used `PersistentStorage` for zodiac sign persistence.
- **Code Quality**: Centralized haptic utility, simplified ViewModel, and improved page lifecycle handling.

# Directory Structure

```
entry/src/main/ets/
|---components      
|   |---HoroscopeComponent.ets
|---entryability                   
|---entrybackupability   
|---model      
|   |---Horoscope.ets
|---pages
|   |---HoroscopePage.ets   
|   |---Index.ets   
|   |---SwiperPage.ets                
|---utils      
|   |---Logger.ets      
|   |---Notification.ets     
|   |---Utils.ets  
|---viewmodel      
|   |---HoroscopeViewModel.ets                                               
```
# Constraints and Restrictions
## Supported Devices

- Huawei Watch 5 and other HarmonyOS Wearables

# LICENSE

Daily Horoscope App is distributed under the terms of the MIT License.
See the [license](/LICENSE) for more information.
