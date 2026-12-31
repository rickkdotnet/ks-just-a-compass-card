#!/bin/sh
set -eu
cd "$(dirname "$0")"
: "${JAVA_HOME:?JDK 17+}" "${ANDROID_HOME:?Android SDK}"
export PATH="$JAVA_HOME/bin:$PATH"
rev=1536a3a03e8cc8d600dbe41bf7de44316c1ceda1
sdk=.tooling/sdk
if [ ! -d "$sdk/.git" ]; then
 git clone --no-checkout https://github.com/jxlarrea/kiosk-satellite-plugins.git "$sdk"
fi
git -C "$sdk" checkout --detach "$rev"
python3 "$sdk/tools/build.py" --android-platform 35 "$PWD"
