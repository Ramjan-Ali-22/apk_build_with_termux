APK Build with Termux

A simple Android APK build system that allows you to compile Java source code into a complete APK using Termux + Ubuntu (proot-distro) without Android Studio.

The entire project can be built with a single command.

Features

- Build APK directly from your Android device.
- No Android Studio required.
- No PC or computer required.
- Compile Java source code using "javac".
- Convert ".class" files into "classes.dex" using D8.
- Compile and package Android resources using AAPT2.
- Align APK using "zipalign".
- Sign APK using "apksigner".
- Automatically generate the APK using a single build script.
- Modify source files and rebuild whenever you want.

Requirements

- Android device
- Termux
- Internet connection
- Sufficient storage space

Installation

Step 1: Download the Repository

First, download the repository as a ZIP file.

1. Open the GitHub repository:
   https://github.com/Ramjan-Ali-22/apk_build_with_termux
2. Tap the Code button.
3. Select Download ZIP.

Note: Do not use "git clone". Download the repository using the Download ZIP option.

Step 2: Extract the ZIP File

Extract the downloaded ZIP file using any archive manager.

For example, extract it into:

"/storage/emulated/0/Download/apk_build_with_termux-main/"

Step 3: Install D8 and AAPT2 in Termux

D8 and AAPT2 are required for compiling and packaging the Android application.

These two packages are installed in Termux because they are not available in the Ubuntu environment used by this project.

Open Termux and execute:

pkg update && pkg upgrade -y && pkg install d8 -y && pkg install aapt2 -y

Important: These packages can be accessed from Ubuntu without any additional configuration.

Step 4: Install Ubuntu Using proot-distro

Termux does not provide "zipalign" directly through this setup. Therefore, we will use Ubuntu through "proot-distro".

Execute the following command in Termux:

pkg update && pkg upgrade -y && pkg install proot-distro -y && proot-distro install ubuntu -y && proot-distro login ubuntu

This will install Ubuntu and log you into its environment.

Step 5: Install Required Packages in Ubuntu

Now, execute the following commands inside Ubuntu:

apt update && apt upgrade -y && apt install openjdk-21-jdk -y && apt install zipalign -y && apt install zip -y && apt install apksigner -y

These packages provide the tools required for Java compilation, APK alignment, ZIP packaging, and APK signing.

Setup Completed!

Your build environment is now ready.

Usage

Step 1: Login to Ubuntu

Whenever you want to build an APK, first open Termux and log in to Ubuntu:

pd sh ubuntu

Step 2: Navigate to the Project Directory

Go to the directory where you extracted the repository.

For example:

cd /storage/emulated/0/Download/apk_build_with_termux-main/

Step 3: Clean Previous Build Files

Before every new build, remove the previous "apk/" and "build/" directories.

rm -r apk/ build/

Step 4: Build the APK

Execute:

bash build.bash

Wait for a few moments while the build process completes.

That's it! Your APK will be automatically compiled, aligned, and signed.

Output

After a successful build, your signed APK will be available inside the "apk/" directory:

apk/
└── signed.apk

You can install "signed.apk" on your Android device.

Changing the Package Name

Important: If you change the application's package name, you must also update the package name inside:

"cmd/coclass.bash"

The package name is hardcoded in this file.

For example, the default package name is:

com.example.hello

You will find it in the following command inside "cmd/coclass.bash":

javac -source 21 -target 21 -classpath "sdk/platforms/android-29/android.jar" -d build/classes build/generated/com/example/hello/R.java src/MainActivity.java

If you change the package name, update the corresponding directory path in this command as well.

Also make sure that the package name in "src/AndroidManifest.xml" and the Java source code is consistent.

Project Structure

apk_build_with_termux-main/
│
├── build.bash
│
├── cmd/
│   ├── apkalign.bash
│   ├── coapk.bash
│   ├── coclass.bash
│   ├── corsc.bash
│   ├── d8.bash
│   ├── dexadd.bash
│   ├── signapk.bash
│   └── my-release-key.jks
│
├── sdk/
│   └── platforms/
│       └── android-29/
│           └── android.jar
│
├── src/
│   ├── AndroidManifest.xml
│   ├── MainActivity.java
│   └── res/
│       ├── layout/
│       ├── mipmap-hdpi/
│       ├── mipmap-ldpi/
│       ├── mipmap-mdpi/
│       ├── mipmap-xhdpi/
│       ├── mipmap-xxhdpi/
│       ├── mipmap-xxxhdpi/
│       └── values/
│
├── apk/
└── build/

Note: The "apk/" and "build/" directories are generated automatically during the build process.

Build Process

The "build.bash" script automatically executes the following operations:

1. Creates the required directories.
2. Compiles Android resources using AAPT2.
3. Generates the unsigned APK.
4. Compiles Java source files using "javac".
5. Converts compiled Java classes into DEX files using D8.
6. Adds DEX files to the APK.
7. Aligns the APK using "zipalign".
8. Signs the APK using "apksigner".

All these operations are performed automatically with a single command.

Important Notes

- Always execute the build script from the project root directory.
- Run the build environment inside Ubuntu through "proot-distro".
- D8 and AAPT2 must be installed in Termux, not Ubuntu.
- OpenJDK 21, zip, zipalign, and apksigner must be installed in Ubuntu.
- Remove the previous "apk/" and "build/" directories before every new build.
- If you change the package name, update "cmd/coclass.bash" accordingly.
- The project currently uses Android API 29 (Android 10) as its minimum and target SDK.

Author

Ramjan Ali

GitHub: https://github.com/Ramjan-Ali-22

Repository

https://github.com/Ramjan-Ali-22/apk_build_with_termux

---

Build Android APKs directly from your Android device — No Android Studio, No PC, Just Termux!
