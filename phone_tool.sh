#!/bin/bash

echo "=== Android ADB & Fastboot Linux Helper ==="
echo "1. Check connected ADB devices"
echo "2. Check connected Fastboot devices"
echo "3. Reboot device to Bootloader (Fastboot)"
echo "4. Open interactive ADB Shell"
echo "5. Install ADB & Fastboot tools (Debian/Kali/Ubuntu)"
read -p "Choose an option [1-5]: " choice

case $choice in
  1) adb devices -l ;;
  2) fastboot devices ;;
  3) adb reboot bootloader ;;
  4) adb shell ;;
  5) sudo apt update && sudo apt install -y android-tools-adb android-tools-fastboot ;;
  *) echo "Invalid option" ;;
esac
