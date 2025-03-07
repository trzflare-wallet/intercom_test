
## Prerequisites

-   macOS with Xcode installed (recommended: Xcode 16 or later)
    
-   CocoaPods (if using pod dependencies)
    
-   An active internet connection
    

## Cloning the Repository

To clone the repository, run:

```
git clone <repository_url>
cd <repository_folder>
```

## Updating API Keys

Before running the app, you must replace the placeholder API keys with your own Intercom credentials.

1.  Open `ContentView.swift` in Xcode.
    
2.  Locate the following lines in the `checkAPIKeys()` function:
    

```
let apiKey = "INTERCOM_API_KEY"
let appId = "INTERCOM_APP_ID"
```

3.  Replace them with your real Intercom credentials:
    

```
let apiKey = "your_real_intercom_api_key"
let appId = "your_real_intercom_app_id"
```

4.  Save the file.
    

## Running the App

1.  Open the project in Xcode:
    
    ```
    open IntercomTest.xcodeproj
    ```
    
    or, if using Swift Package Manager (SPM):
    
    ```
    open IntercomTest.xcworkspace
    ```
    
2.  If using CocoaPods, install dependencies:
    
    ```
    pod install
    ```
    
3.  Select a device or simulator.
    
4.  Build and run the app (`Cmd + R`).
    
