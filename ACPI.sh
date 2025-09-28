#!/bin/bash

# Скрипт для работы с ACPI таблицами

echo "=== ACPI Tables Information ==="

# Проверяем наличие ACPI
if [ -d "/sys/firmware/acpi" ]; then
    echo "ACPI is available"
    
    # Список таблиц
    if [ -d "/sys/firmware/acpi/tables" ]; then
        echo -e "\nAvailable ACPI tables:"
        ls /sys/firmware/acpi/tables/
    fi
    
    # Информация о DSDT
    if [ -f "/sys/firmware/acpi/tables/DSDT" ]; then
        echo -e "\nDSDT table info:"
        file /sys/firmware/acpi/tables/DSDT
        echo "Size: $(stat -c%s /sys/firmware/acpi/tables/DSDT) bytes"
    fi
else
    echo "ACPI not available"
fi

# Проверка состояния ACPI
echo -e "\nACPI power states:"
if [ -d "/proc/acpi" ]; then
    ls /proc/acpi/
fi

# Информация о батарее (если есть)
if [ -d "/sys/class/power_supply" ]; then
    echo -e "\nPower supply information:"
    ls /sys/class/power_supply/
fi