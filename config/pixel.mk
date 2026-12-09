WITH_GMS := true

# Pixel Clocks
$(call inherit-product, vendor/pixel/clocks/products/clocks.mk)

# Pixel GMS
$(call inherit-product, vendor/pixel/gms/products/gms.mk)

# Pixel GSans
$(call inherit-product, vendor/pixel/gsans/products/gsans.mk)

$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)

# Pixel Launcher -- intentionally not included.
#
# vendor/pixel/launcher ships NexusLauncherRelease, a prebuilt dumped from the
# Pixel 9 Pro XL / Pixel Tablet OTA (caiman-ota-bp4a.251205.006,
# tangorpro-ota-bp4a.251205.006) by PixelOS. It is A16 (compileSdkVersion=36)
# but its resource table was compiled against Google's own framework-res.
# Upstream uwuAOSP does not inherit it either -- this file in git HEAD lists
# only clocks/gms/gsans/sounds/themepicker -- and uwu's own home screen is
# packages/apps/Launcher3 from uwuAOSP/platform_packages_apps_Launcher3 (AOSP
# plus a QSB overlap fix), which matches the framework it is built against.
#
# Forcing the prebuilt in here does not work: 86 of the 140 framework resources
# it references resolve to a different name against this tree's framework-res,
# and dimen/taskbar_size, taskbar_phone_size and
# taskbar_phone_rounded_corner_content_margin do not exist in AOSP's resource
# set at all (Google's adds a whole taskbar geometry block). Launcher3 then
# throws
#     Resources$NotFoundException: Resource ID #0x7f07012d type #0x5 is not valid
#     at com.android.launcher3.DeviceProfile$Builder.build
#     at InvariantDeviceProfile.initGrid
#     at com.android.launcher3.taskbar.TaskbarManagerImpl.getDeviceProfile
#     at com.android.quickstep.TouchInteractionService.onCreate
# and kill-starts forever (709 crashes in one boot). An RRO cannot fix it:
# overlays cannot add resources that do not exist, and the 81 misaligned colour
# entries are Material You palette slots that would be wrong even if shadowed.
#
# The launcher modules stay declared in vendor/pixel/launcher/common/Android.bp
# (minus a duplicate WeatherPixelPrebuilt that collided with
# vendor/uwu-prebuilts/PixelWeather) in case a source-built path is added later,
# but nothing here installs them.

# Pixel Launcher -- not installed (v10).
#
# NexusLauncherRelease is a prebuilt dumped from the Pixel 9 Pro XL / Pixel
# Tablet OTA by PixelOS. It runs, but its resource table was compiled against
# Google's framework-res: 86 of the 140 framework resources it references
# resolve to a different name here, and dimen/taskbar_size,
# taskbar_phone_size and taskbar_phone_rounded_corner_content_margin do not
# exist in AOSP's resource set at all. It works only because it happens not to
# dereference the wrong entries on this device; the home screen is not the
# launcher uwuAOSP ships.
#
# uwuAOSP's own launcher is packages/apps/Launcher3 from
# uwuAOSP/platform_packages_apps_Launcher3 (AOSP plus a QSB overlap fix), built
# from source against this same framework. That is what the official builds
# use, so it is what this port uses. It is already in PRODUCT_PACKAGES via
# build/make/target/product/handheld_system_ext.mk (reached through
# full_base_telephony), so nothing needs to be added here -- the launcher just
# must not be overridden away.
#
# Re-enable by uncommenting once a source-built Pixel launcher exists.
#PRODUCT_SOONG_NAMESPACES += \
#    vendor/pixel/launcher/common
#
#PRODUCT_PACKAGES += \
#    NexusLauncherRelease \
#    FrameworkPixellauncher \
#    PixelLauncherOverlay \
#    SystemUIPixellauncher \
#    FrameworkPixellauncherPhoneDimen
#
#PRODUCT_COPY_FILES += \
#    vendor/pixel/launcher/prebuilt/etc/pixel_launcher.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/pixel_launcher.xml \
#    vendor/pixel/launcher/prebuilt/etc/preinstalled-packages-product-pixel_launcher.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-product-pixel_launcher.xml \
#    vendor/pixel/launcher/prebuilt/etc/privapp-permissions-pixel_launcher-se.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-pixel_launcher-se.xml

# Pixel ThemePicker
$(call inherit-product, vendor/pixel/themepicker/products/themepicker.mk)
