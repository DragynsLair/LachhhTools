# Building LachhhTools

LachhhTools is an ActionScript 3 app for Adobe AIR. Lachhh shipped builds from
lachhhtools.com and never committed the app descriptor, so this fork adds one
(`bin/LachhhTools-app.xml`) and a build script. Adobe handed AIR over to HARMAN,
who still publish a free AIR SDK. The art, sounds and music are already compiled
into the `.swc` files in `lib/` and `platform/xSplitWidget/lib/`, so building needs
only the SDK: no Flash Pro, Animate or FDT. (The `.fla` art sources are in
`Visuals/` and `platform/xSplitWidget/visuals/` if you ever want to change the art
in Adobe Animate.)

## Windows

1. Install a Java runtime (11 or newer) if you don't have one. The compiler needs it.
2. Download the **AIR SDK** for Windows from https://airsdk.harman.com/download,
   accept the license, and unzip it, for example to `C:\AIRSDK`.
3. In a Command Prompt, in this folder:

   ```
   set AIR_SDK=C:\AIRSDK
   build.bat
   ```

   It compiles two things: the OBS alerts window (`lachhhtools_widget.swf`, from
   `platform/xSplitWidget`) and the app itself (`LachhhTools.swf`), then packages both.
   The first time, it asks for a password and creates `cert.p12`, the certificate the
   app is signed with. Keep the file and the password: later builds need them. Both
   stay on your computer (`.gitignore` keeps them out of git).
4. Run `build\LachhhTools\LachhhTools.exe`. The folder carries its own copy of the
   AIR runtime, so you can copy it anywhere.

The build starts at `StandaloneInit`, which goes straight to the menu.
`ReleaseInit` first checks lachhhtools.com for updates, and that server is no longer maintained.

## Giveaway entries from chat

Twitch shut down the list of chatters that "Add Viewers" used (April 2023). In the
Giveaway screen the button is now **Listen to Chat**:

1. Click it and type your channel name (no Twitch login needed).
2. Everyone who types the giveaway command in chat is added to the list. The command
   is the text field next to the "auto add" checkbox (`!here` by default). Leave it
   empty to add everyone who chats.

The channel is remembered, and the app reconnects to it each time it starts.
The chat indicator shows "Reading #yourchannel" while it's listening.
