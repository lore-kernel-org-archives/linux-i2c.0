Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973829;
	b=j5zcChraLuAb18oWXBUluR3rvEgNrHbfmyO+t2U2mgNH1YRqTERY11wyCTZEswN9uCpg
	 rhd1umP3i5nA3xpyL+90HhYplUW/Dqdf/QnwJi5Y+lvL49ZovvJaS8KlsnWPn8/Xa7H1q
	 2EnlKMOm4Vms/9rTwMi5S6TBM14QYNKLoTSwXXwm5RZV1LVXEnBuW7R97BaxzKRAG5uAG
	 X+g9asgG92ge8fQfbrxlXCKADV1KKLkzgzQr/YwdlNJwEX4W6Z2PY/uIJ+jH8ABHcam5i
	 1LsZQt+dGLrvcvaIozALkBgGcCnS+rGYUGfgNDQwvQhGDWEvbH3eR/kFOVjIS8ThCkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2OZWp5afOuP21jD4UvPSVJhd0WC34g6GNYhl83DQtv8=;
	b=gVxlbmSvNKj9scLEkI0FNvSxRX5SpcISh+qSLxOkSiHM7Xzro6/Grh3eKNdzdeoQBUXD
	 acIPLOvcpzv7ediWq2J+4jjcXfV18JFXWYVsewhnVW8lqzqCPTFVVPuhVnNORZpfKLIQ2
	 /oDjgyoXWy0wAlcpiHJylSOPDBWPBdBa0OXZKrnMj+kVjjnTXAO2qrnCZWNKY0xWqWuo4
	 cl4CDuMV3kU51+uMh7o+1C8wXBGEx5vr0i12jHHD5ThSFysiTXeOKxwYhNPcmaoqTtEwr
	 6bxow0C9f0ooJv5Ves8UJzI9vbfloqEqcvS/61Ga4CMACg3gEmAM4L73vlBYnjwtn2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzctc0me;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBC760A3811;
	Tue, 22 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzctc0me
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973828;
	b=RGx+wV7eMaq0SgpfnmLQ1yGoMONk02WgxQNhMqg9esBm+ItJ0IkjD+aDcVQ4fTof/ACH
	 ZuypHcH1WNGUCBlP1KF4o5C51qqNPfLII4W40kDAOuBveKSKJQAB3Ic1hIrADXhioVkT6
	 M3h/rrD6g0Rez2rRTFQGDCRaPNu0MVuHSOdcQ9gVsN3bptPpMrGe1vITCl4LKIuXcFS9q
	 xksQmzbxoxgzNBW9P0LDuJ+vGBU7X4Zd2zs7qjXzE67M+zEJG2pTzTAKkOiKbQCZp/elz
	 viRrWTNin4nFkLlDW9mHmleWIhxp7e6DSGZBUzm2f2QLJQ3W/0PyrK4sRiAZSa8ybcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2OZWp5afOuP21jD4UvPSVJhd0WC34g6GNYhl83DQtv8=;
	b=oqQMROwqnTQJFirKFqHYEMASkqeK1C//9qbxqxj0OFaJTxTHin/wigK7R/fUD3JOlk6S
	 3u0NZqqYRexNwmIInATWiV+CcoL+3MTyYPUT6vAND+F/bVoXDGwnUaHnkdxQ7nLz0JZVQ
	 w5uysh+BsFffWiQ9JYorbhaoJz6QlLZV6U05ZUTnHQxeqNcWbifvrb6mVY+mTHFFfU5gI
	 ZVhnzuQyyzvru26uHcFPFm4nIfb3yQiHZ0a8tmOVPpeOKPzccLKUVOpvrOOz7o4Nco6WL
	 R0IimBFsZnzjzumfpFdvdd93e6RCMLMkp2fBDmLVcnF3CAh7SkmCD4F55NJGZGhrbnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 620441F00AF8;
	Tue, 22 Dec 2026 21:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973828;
	bh=2OZWp5afOuP21jD4UvPSVJhd0WC34g6GNYhl83DQtv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qzctc0meB/wvmiUli6okLhgvE568N2HfaYtBECUPflEZebLxX9E3L4XqoWj+BUshb
	 1GX6RaioLKHOSgTbQgsIUe4jsAYYl0Ag0Qt4KiNB8RHDBCeGmz6k3iZq/MTJyqUm7U
	 KGBdqy/UVeQ8R6+f9pL0qkrPILQxRYknyfaFjBkRUrfFkxxGLbo0cOYY82wqsl7BY/
	 EXhvzWwSKQ+m05gIJEvt9nsZ5qKDWUbk2BgZEm7SytdLQC08y373mhw5enmAFxjpfh
	 97kNcnStcCVVM2c7LxEOJxcKiVPxmvUTY2dg6OfYvd57sCrXixMZmoTkXnUjbnnAeH
	 CeRQhs3XmkUXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE93556B30;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:05 +0300
Subject: [PATCH v2 10/10] arm64: dts: qcom: generalmobile-shamrock: Add
 support for rear camera
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-msm8952-camss-support-v2-10-840b98d8183a@mainlining.org>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
In-Reply-To: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=3295;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=4PM7Xdyqt9Kp0FTUJ4QTuhIZJqAr3O2YRw8Z4hCo8OQ=;
 b=UE+DE+OxWhB0tBIcWJmxYrJSsm6vooS/75pZ5yvqsbw5cybGGS8wLn/xf0uEjr07B7d6IZUrl
 5FSgEPCb1kAA7eDN5ch643cIYLjq3RiDDsXv9Twn1crbXliqlkZl4fy
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

General Mobile Shamrock has 2 camera, imx258 for rear and
s5k3l2 for front.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../dts/qcom/msm8952-generalmobile-shamrock.dts    | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
index d9ffdcf24634..7885e4f97ed7 100644
--- a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
+++ b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
@@ -7,6 +7,7 @@
 #include "pmi8950.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interface-devices.h>
 
 / {
 	model = "General Mobile GM 5 Plus";
@@ -106,6 +107,16 @@ multi-led {
 		leds = <&red_status>, <&green_status>, <&blue_status>;
 	};
 
+	vreg_cam_vana_rear: regulator-cam-vana-rear {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_cam_vana_rear";
+		gpio = <&tlmm 133 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam_sensor_vana_default>;
+		pinctrl-names = "default";
+	};
+
 	reserved-memory {
 		cont_splash_mem: cont-splash@83200000 {
 			reg = <0x0 0x83200000 0x0 (1080 * 1920 * 3)>;
@@ -209,6 +220,70 @@ blue_status: led@3 {
 	};
 };
 
+&camss {
+	vdda-supply = <&pm8950_l2>;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				clock-lanes = <1>;
+				data-lanes = <0 2 3 4>;
+				remote-endpoint = <&rear_cam_ep>;
+			};
+		};
+	};
+};
+
+&cci {
+	status = "okay";
+};
+
+&cci_i2c0 {
+	camera@1a {
+		compatible = "sony,imx258";
+
+		reg = <0x1a>;
+
+		clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
+		assigned-clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		pinctrl-0 = <&cam_sensor_rear_default>,
+			    <&camss_mclk0_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 36 GPIO_ACTIVE_LOW>;
+
+		vdig-supply = <&pm8950_l23>;
+		vana-supply = <&vreg_cam_vana_rear>;
+		vif-supply = <&pm8950_l6>;
+
+		orientation = <MEDIA_ORIENTATION_BACK>;
+		rotation = <90>;
+
+		port {
+			rear_cam_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <636000000>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+
+	/* actuator@18 dw9800w */
+	/* eeprom@a0 gt24c64 */
+};
+
+&cci_i2c1 {
+	/* front camera sensor s5k3l2 */
+	/* actuator@28 bu64297 */
+	/* eeprom@20 gt24c16 */
+};
+
 &pm8950_spmi_regulators {
 	/* PM8950 S5 + S6 = VDD_APC supply */
 	pm8950_s5: s5 {
@@ -383,6 +458,13 @@ &sleep_clk {
 &tlmm {
 	gpio-reserved-ranges = <20 4>; /* Unknown, TZ Protected */
 
+	cam_sensor_rear_default: cam-sensor-rear-default-state {
+		pins = "gpio36";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_hall_sensor_default: gpio-hall-sensor-default-state {
 		pins = "gpio46";
 		function = "gpio";
@@ -435,6 +517,13 @@ flash-pins {
 			bias-pull-down;
 		};
 	};
+
+	cam_sensor_vana_default: cam-sensor-vana-default-state {
+		pins = "gpio133";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
 };
 
 &xo_board {

-- 
2.56.1


