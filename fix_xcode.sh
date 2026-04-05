#!/bin/bash
# Fix Xcode crash issues

echo "Clearing Xcode caches and saved state..."

# Kill Xcode
killall Xcode 2>/dev/null
sleep 2

# Clear saved state
rm -rf ~/Library/Saved\ Application\ State/com.apple.dt.Xcode.savedState
rm -rf ~/Library/Caches/com.apple.dt.Xcode
rm -rf ~/Library/Developer/Xcode/DerivedData/*

# Clear preferences lock
rm -f ~/Library/Preferences/com.apple.dt.Xcode.plist.lockfile

# Clear workspace data
find . -name "xcuserdata" -type d -exec rm -rf {} + 2>/dev/null

echo "Done! Now try opening Xcode and select 'Don't Reopen' when prompted."
echo "Then manually open: TravelPlanner.xcodeproj"
