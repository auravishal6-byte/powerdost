#!/bin/bash
set -e
SDK=/downloads/sdk
export JAVA_HOME=/downloads/sdk/jdk-17.0.21.1+2
export PATH=$JAVA_HOME/bin:$PATH
BT=$SDK/android-14
PLAT=$SDK/android-34-ext12/android.jar
PROJ=/downloads/powerdost
OUT=$PROJ/build
VC=${1:-1}
VN=${2:-1.0}
KPASS=${KPASS:-powerdost2026}
rm -rf $OUT; mkdir -p $OUT/gen $OUT/classes $OUT/dex
$BT/aapt2 compile --dir $PROJ/res -o $OUT/res.zip
$BT/aapt2 link -o $OUT/unaligned.apk -I $PLAT --manifest $PROJ/AndroidManifest.xml \
  -R $OUT/res.zip --java $OUT/gen --min-sdk-version 24 --target-sdk-version 34 \
  --version-code $VC --version-name $VN --auto-add-overlay
find $PROJ/src $OUT/gen -name '*.java' > $OUT/sources.txt
$JAVA_HOME/bin/javac -encoding UTF-8 -source 8 -target 8 -Xlint:-options -nowarn -bootclasspath $PLAT -d $OUT/classes @$OUT/sources.txt
find $OUT/classes -name '*.class' > $OUT/classes.txt
$BT/d8 --min-api 24 --lib $PLAT --output $OUT/dex @$OUT/classes.txt
cd $OUT/dex && zip -q $OUT/unaligned.apk classes.dex && cd $PROJ
$BT/zipalign -f -p 4 $OUT/unaligned.apk $OUT/aligned.apk
$BT/apksigner sign --ks $PROJ/keystore.jks --ks-pass pass:$KPASS --key-pass pass:$KPASS --out $OUT/PowerDost-$VN.apk $OUT/aligned.apk
echo "=== VERIFY ==="
$BT/apksigner verify --print-certs $OUT/PowerDost-$VN.apk | head -4
echo "=== BADGING ==="
$BT/aapt2 dump badging $OUT/PowerDost-$VN.apk | grep -E "^package|launchable-activity|sdkVersion|targetSdkVersion|uses-permission|application-label"
ls -l $OUT/PowerDost-$VN.apk
