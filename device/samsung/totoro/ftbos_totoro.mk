# ftbOS 1.0 - Samsung Galaxy Y GT-S5360
# Android 4.0.4 / ICS tabanli urun tanimi

$(call inherit-product, device/samsung/totoro/full_totoro.mk)

PRODUCT_NAME := ftbos_totoro
PRODUCT_DEVICE := totoro
PRODUCT_BRAND := ftbOS
PRODUCT_MODEL := ftbOS Galaxy Y
PRODUCT_MANUFACTURER := ftbOS
PRODUCT_CHARACTERISTICS := phone

PRODUCT_PROPERTY_OVERRIDES += \
    ro.ftbos.version=1.0 \
    ro.ftbos.device=totoro \
    ro.ftbos.base=Android-4.0.4

PRODUCT_COPY_FILES += \
    vendor/ftbos/bootanimation/bootanimation.zip:system/media/bootanimation.zip
