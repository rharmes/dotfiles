#!/bin/bash
#
# macOS settings for a new machine.
#
# Derived from the live machine on 2026-07-17, plus settings from the old
# script adopted on review. The OPT-IN section holds the remaining old-script
# settings that still work on modern macOS — uncomment to adopt. Safari and
# Mail are sandboxed and no longer scriptable this way.
#
# Some changes need a logout/restart to fully apply.

################################################################################
# General UI
################################################################################

# Expand save and print panels by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true

# Speed up window animations and resizing
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# "Inspect Element" context-menu item in app web views (legacy WebKit views;
# WKWebView apps must opt in themselves since macOS 13.3)
defaults write NSGlobalDomain WebKitDeveloperExtras -bool true

################################################################################
# Keyboard
################################################################################

# Key repeat rate: Fast (the System Settings floor); delay until repeat: Short
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Full keyboard access for all controls (Tab through dialog buttons)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

################################################################################
# Sound
################################################################################

# Don't play user interface sound effects
defaults write NSGlobalDomain com.apple.sound.uiaudio.enabled -int 0

################################################################################
# Finder
################################################################################

# Show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Avoid creating .DS_Store files on network volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Disable window and Get Info animations
defaults write com.apple.finder DisableAllAnimations -bool true

# Don't warn when changing a file extension or emptying the Trash
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder WarnOnEmptyTrash -bool false

# Show the ~/Library folder
chflags nohidden ~/Library

################################################################################
# Trackpad
################################################################################

# Tap to click, for this user and the login screen
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

################################################################################
# OPT-IN — functional but not adopted
################################################################################

# Key repeat everywhere instead of the press-and-hold accent picker
#defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Finder: show the status bar (item/selection counts + free space, bottom of window)
#defaults write com.apple.finder ShowStatusBar -bool true

# Finder: open a window when a removable disk is mounted
#defaults write com.apple.finder OpenWindowForNewRemovableDisk -bool true

# Dock: no reveal delay/animation, no launch bounce, translucent hidden apps
#defaults write com.apple.dock autohide-delay -float 0
#defaults write com.apple.dock autohide-time-modifier -float 0
#defaults write com.apple.dock launchanim -bool false
#defaults write com.apple.dock showhidden -bool true

# Don't prompt to use new disks for Time Machine (needs sudo)
#sudo defaults write /Library/Preferences/com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true

################################################################################
# Apply
################################################################################

# Dock isn't touched by the active settings but restarts harmlessly if opt-ins are adopted
for app in Finder Dock SystemUIServer; do killall "$app" > /dev/null 2>&1; done
echo "Done. Some changes require a logout/restart to take effect."
