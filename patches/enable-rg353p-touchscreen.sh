#!/usr/bin/env bash
set -euo pipefail
DTS_FILE="$1"

if ! grep -q "goodix,gt911" "$DTS_FILE"; then
  cat << 'DTS_APPEND' >> "$DTS_FILE"

&i2c3 {
	status = "okay";

	touchscreen_goodix: touchscreen@14 {
		compatible = "goodix,gt911";
		reg = <0x14>;
		interrupt-parent = <&gpio4>;
		interrupts = <9 IRQ_TYPE_EDGE_FALLING>;
		irq-gpios = <&gpio4 9 GPIO_ACTIVE_HIGH>;
		reset-gpios = <&gpio4 6 GPIO_ACTIVE_HIGH>;
		touchscreen-size-x = <640>;
		touchscreen-size-y = <480>;
	};

	touchscreen_hynitron: touchscreen@1a {
		compatible = "hynitron,cst340";
		reg = <0x1a>;
		interrupt-parent = <&gpio4>;
		interrupts = <9 IRQ_TYPE_EDGE_FALLING>;
		reset-gpios = <&gpio4 6 GPIO_ACTIVE_LOW>;
		touchscreen-size-x = <640>;
		touchscreen-size-y = <480>;
	};
};
DTS_APPEND
fi
