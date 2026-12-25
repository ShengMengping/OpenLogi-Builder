# OpenLogi-Builder

Unofficial, unsigned Windows x64 portable build of [AprilNEA/OpenLogi PR #2230](https://github.com/AprilNEA/OpenLogi/pull/2230) for the G502 X LIGHTSPEED. Hardware behavior on Windows still needs testing.

## Download and start

1. Sign in to GitHub, open [Actions](../../actions/workflows/build-openlogi.yml), select a successful run and download its ZIP under **Artifacts**. Artifacts are retained for 60 days. The run summary lists the upstream SHA and ZIP SHA256.
2. Extract the entire ZIP into its own folder. Keep the GUI, agent, overlay and portable marker together. The CLI lives in a separate bin directory to avoid a Windows filename collision.
3. Quit the installed OpenLogi and its tray agent first. The Windows agent pipe is shared across profiles. Double-click **Start-Dev.cmd** to use the separate openlogi-dev configuration. Launching OpenLogi.exe directly defaults to the production profile.
4. For the CLI in the same profile, open PowerShell in the extracted directory and run:

~~~powershell
$env:OPENLOGI_PROFILE = 'dev'
.\bin\openlogi.exe --version
~~~

## Build

Select **Run workflow** on main. Leave commit empty for the current PR head or supply the full 40-character upstream commit SHA. The build uses the upstream lockfile, stable Rust, the MSVC x64 target and a static CRT. BUILD.txt records the actual revision and toolchain. Pinning source does not freeze the hosted runner image or stable compiler.

The Windows job extracts the ZIP, compares all packaged files to staging, checks all four PE machine types and runs the CLI version command. See the [upstream PR](https://github.com/AprilNEA/OpenLogi/pull/2230) for button layout, host mode and hardware limitations.
