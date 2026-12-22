Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927410;
	b=LXbUFv95/IPCmvB+t9Dpo+1RTkIo1UXHyRixjsldinJLutLi6i7rRD9H3gDq/YQWs5fx
	 x8J/GVQY8RdvD1YAwqeTSBfOoR/R4ibSNt4iSc6halOnulnUbGNpxUURE13Zed5A3ajwk
	 LNtnFH4+uSDiprUjL0mr6WEWQFM8UkGte2P9jGvDPXVOAFpBzK7Lu16RewOHMV3Gz9a+4
	 McI3Xs6bEzKPR56gS/dpIf8JHRphJROjNs0kP6UTI6W2k2JtK8SWs2wGIym35AmTwfKud
	 PbVl7ZwCYCud0/HSJRBrCFmu0JTBT7ELI5sYOZ3SwXBc3Ig/c4WwKl6j/1KxceaCN/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qkd9ZBLp4pIi18eURq13y7ZOWwFGT1Fj/K/PEUp5Eis=;
	b=e8VUaaQCKaL5q+EyKr5Pm2KyUS4EeM0JhX8cF4/3Ln3X1FyYZlw86yaGXz0OtkGTtwBM
	 QXjrwAPRxeimlqH63/F98kMNZGLnw41HZtrXebn5mPYu+M6NLjERwsOKRN0cJswKDQhJG
	 56bHO/DpKxJxr7eJ9hrn/j5YZpG6LDbqtthFbMNK/7D6RJUCkpP8n8HAZhP712Q2gjBkn
	 8oKUEBZeaHGm7vY58TBWiNfwmxyEJMTvNmpCU7dj6p/REM6ozpKZ86QaE2qaQ5CjJA4QL
	 KjX0OR9heCxBs5CMkO7RmzAKG8yrTARw7bwHKSurUGXqwWQOVNgI8QksVsaDqi87gdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae7RCzWq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B8C606A69A;
	Tue, 22 Dec 2026 08:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae7RCzWq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927410;
	b=v2Euiu9yI6UU9jGOGY4j8f6xoI5WZp2YMKPUaHaxu363KOvlzAYfnJNk157Jp1Y2FGQ8
	 FtfSgCcE8PeKOPX5Oj2nuCpSWsESZIKDqCIJovdJPJ+l+IQFXeaR1GxvP8ifPCgKTaye3
	 8gLioFjOFSL9UBC3dU1XyPo1iPYy40mWwjxLFTirELPE2mMDeU7YaOUKia1DWCo1lJqqI
	 CqeFz6bD9u+yfz8/Ki/vzKFWzIq4uQ9chHgb/XXcljta754PkM97dLXEOXrM8Hpo7tS1i
	 +K9qHDjJt28cFGMVXwjTdQ6NMQhBKv2nlylexHSNGHbN0zV+Lhyhq2WWqGwUXl0d/Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qkd9ZBLp4pIi18eURq13y7ZOWwFGT1Fj/K/PEUp5Eis=;
	b=IO5OyoZDPDDXU/9OlMdjPqq09k0MqxD1EzYLi5yjBaBs7QLF7z/xSBPJnI90jDBlZuz7
	 zmKKPqLKes9m2bhFjggWiIEekWF+3jfxnVzcPTDaXcsRmHA7ET2sZe5Cfxv6M/tuGNRh4
	 QWh6TRU/y9Cf9uKV+JjqNBA2e4wDv7T6KWV2JOGowinpVMZXUW0rIpjwkAZl4uJkNJgix
	 P/8qoeLqcs1M0jJbBsP1KjiStAuhHWdeYpZZcVohzlA1fng+auZf7llEapx3B72lJwGzF
	 f+pASXQxNuDNg28dhEtWhZQbpv8Wy3FLHtr19vbU5tLFpbw8jT6jeU9/+aoeqAroKqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC3B71F000E8;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927410;
	bh=qkd9ZBLp4pIi18eURq13y7ZOWwFGT1Fj/K/PEUp5Eis=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ae7RCzWqIGWQMHMX3WXdbEc1iuUqTsMRwupfFZnn+nhOAJfOWoRcCF794R4zl8pxh
	 PTH/WnL74txDDcYoCCKenAhNHWNFHImO4poLu2ccG1Fss35xY6o6SaVemxjllYhFo7
	 N62pGgcUFvBiFQJO6virj5nwni238lINBiv97Sc4j+BR+kxwJZEfWPuz6M1O1epST6
	 gfNQte5lw/9At3wZQpWWWvvlpvoEBhzLZz5AxUhZ+zM7pEp3jtDDj5aElJ2fnUeb4x
	 MLW0VCrvDUeQyUl8YLBLR98moddMYXvwZcXRE8urbii1eJVK+ZA3CB8WOZPCplKojc
	 MpqHIroHYGbMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B5F0566BA;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:22 +0300
Subject: [PATCH 9/9] arm64: dts: qcom: generalmobile-shamrock: Add support
 for rear camera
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
Message-Id: <20261222-msm8952-camss-support-v1-9-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=3234;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=vwKYU48geMVdbnFrfMofMXYV3xSzkC3/yVg7JFcUtzg=;
 b=wH4EMRjOX1JT5xJM6jWgvWvyBzA/kVlO9MUFhOj2JHuTbi67Wcny26CuTxPCytZFIMpMOxRvt
 JxO63tMFfbpBMcC53IXXaAp13uv5OYSFWN0sFeYfX4hUFYyKFucJHv8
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
index d9ffdcf24634..992bb8f62a51 100644
--- a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
+++ b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
@@ -7,6 +7,7 @@
 #include "pmi8950.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interface-devices.h>
 
 / {
 	model = "General Mobile GM 5 Plus";
@@ -32,6 +33,16 @@ battery: battery {
 		voltage-max-design-microvolt = <4400000>;
 	};
 
+	cam_vana_rear_vreg: cam-vana-rear-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "cam_vana_rear_vreg";
+		gpio = <&tlmm 133 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam_sensor_vana_default>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 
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
+				clock-lanes = <7>;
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
+		vana-supply = <&cam_vana_rear_vreg>;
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
+		pins = "gpio35", "gpio36";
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


