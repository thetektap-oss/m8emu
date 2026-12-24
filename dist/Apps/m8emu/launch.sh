#!/bin/sh
app_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$app_dir"
exec > "$app_dir/launch.log" 2>&1

governor=/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
restore_governor() {
    printf '%s\n' ondemand > "$governor" 2>/dev/null || true
}
trap restore_governor EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM
printf '%s\n' performance > "$governor" 2>/dev/null || true

export HOME="$app_dir"
export XDG_DATA_HOME="$app_dir/data"
mkdir -p "$XDG_DATA_HOME"

export SDL_VIDEODRIVER=kmsdrm
export SDL_VIDEO_DRIVER=kmsdrm
export SDL_RENDER_DRIVER=software
export SDL_FRAMEBUFFER_ACCELERATION=0
export SDL_GAMECONTROLLERCONFIG="030000005e0400008e02000014010000,TRIMUI Player1,a:b1,b:b0,x:b3,y:b2,back:b6,guide:b8,start:b7,leftshoulder:b4,rightshoulder:b5,leftstick:b9,rightstick:b10,lefttrigger:a2,righttrigger:a5,leftx:a0,lefty:a1,rightx:a3,righty:a4,dpup:h0.1,dpright:h0.2,dpdown:h0.4,dpleft:h0.8,platform:Linux,"

"$app_dir/lib/ld-linux-aarch64.so.1" \
    --library-path "$app_dir/lib:$app_dir/m8rt:$app_dir/aot:/usr/trimui/lib:/usr/lib:/lib" \
    "$app_dir/m8emu" --fullscreen --no-keypad "$@"
