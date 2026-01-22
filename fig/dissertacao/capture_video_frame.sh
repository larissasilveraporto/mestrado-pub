#!/bin/sh

# capture frame #50 (videos are at 25 fps)
for file in $(ls *.avi); do
	ffmpeg -i "${file}" -vf "select=eq(n\,50)" -vframes 1 "${file%.*}.png"
done
