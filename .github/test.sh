set -ex
mkdir -p out
PKG=com.dragony.sesyukseltici
adb install app/build/outputs/apk/release/app-release.apk
adb shell pm grant $PKG android.permission.POST_NOTIFICATIONS
adb logcat -c
adb shell am start -W -n $PKG/.MainActivity
sleep 8
adb exec-out screencap -p > out/ekran-kapali.png
# "%60" düğmesine dokun: servis açılmalı
adb shell uiautomator dump /sdcard/ui.xml
adb pull /sdcard/ui.xml /tmp/ui.xml
XY=$(python3 - <<'PY'
import re
x = open('/tmp/ui.xml', encoding='utf-8').read()
m = re.search(r'text="%60"[^>]*?bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', x)
a, b, c, d = map(int, m.groups())
print((a + c) // 2, (b + d) // 2)
PY
)
adb shell input tap $XY
sleep 6
adb exec-out screencap -p > out/ekran-acik.png
adb shell dumpsys activity services $PKG > out/servis.txt
tap() {
  adb shell uiautomator dump /sdcard/ui.xml
  adb pull /sdcard/ui.xml /tmp/ui.xml
  adb shell input tap $(python3 -c 'import re,sys; m=re.search("text=\""+sys.argv[1]+"\"[^>]*?bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"", open("/tmp/ui.xml",encoding="utf-8").read()); a,b,c,d=map(int,m.groups()); print((a+c)//2,(b+d)//2)' "$1")
  sleep 3
}
tap "%2000"
adb exec-out screencap -p > out/ekran-onay.png
# Onay düğmesi ekranda büyük harfle yazılır; kimliğiyle bul
adb shell uiautomator dump /sdcard/ui.xml
adb pull /sdcard/ui.xml /tmp/ui.xml
adb shell input tap $(python3 -c 'import re; m=re.search(r"android:id/button1\"[^>]*?bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"", open("/tmp/ui.xml",encoding="utf-8").read()); a,b,c,d=map(int,m.groups()); print((a+c)//2,(b+d)//2)')
sleep 3
adb exec-out screencap -p > out/ekran-2000.png
adb shell input swipe 500 1900 500 300 400
sleep 2
adb exec-out screencap -p > out/ekran-alt.png
adb logcat -d -b crash > out/crash.txt
grep -q BoostService out/servis.txt
! grep -q "$PKG" out/crash.txt
