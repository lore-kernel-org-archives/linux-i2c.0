Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649513;
	b=JSMZ69AWSO9rBDR8aG4EoFPixD2wwSmaYnVMAhRZ8N5/ba8SUHbXMg27gyXamU2/Pqdl
	 +G5z8ugS4qTEgLkrcfX5fCQ53K/lNsWbuxZK0vUUsGHAmojM0LGDkGGTqaaxCwnRRYDX1
	 G7ATvwVD67GxTef17vmJkD9wYM0LSE/r151WcWojj4+4z47VwTCY/UTC0PbsVCI4gQEdl
	 Ug5MSP6zzYO8BgBxHR17R96gNlnp+VpYXKl9Qs0/32auUiyjvl47ALvewxRlD1UYBgLKO
	 vgXiGNjtaLi7wgt73NekEMAx7kbgUnGZXxqoVSsmw3e4rAnrfg1eyghijZcPg25BL9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649513;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eHtScAw09JTBx7nyWBfKz84wcpU+K7b4U1I6XWghQ/g=;
	b=uZsGtcqaJtf0BP66kK6fkAfdBTQeU8dQXh7J/5fK3O1ufZnBbUeHoSZzQu/Q5NLiiwAQ
	 6AC7xTYqkxfASPGyTfBSUbbQoHiBOj7FbKBdVnnwoNtiUN9X5AYrTr834ovaRSZdAykXd
	 jV6tFGMlbsIXcDHS/75TFwy/mtHZtR41k5W458+fKCaiFVwYNY8ABI57qlbE2zI4CuRPS
	 WPxrHRgNzOdV53qhztvWHuK4SmOpakCb6LReNWUUaNVY0lXupzo02ublJp+QQ1CorK/Ml
	 1qkoamVEvwdjF9mqydEwCcTbzaMgIAQU0k0mVCaGfL+sg/8rX4Jyd10rC0S6NgTkF/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL4pC8Y3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A540606A337;
	Mon,  7 Dec 2026 13:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL4pC8Y3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649512;
	b=3ihGIYRQNF1/uA4lMrHeY6yte56dVmfT662ts9VJ09xd878mnGMh2lHKYiEqROl0dkZi
	 KF51r0PEjCcgAkM8pp3+zcdLpLMLLBnq1hKQCUzNUyUbaJLxBM/Q1oCn6u/3zYcjKCgRD
	 3c7oNi5qQsSajmxsz3tCG5uYJyyFm6rROpswKTSSHX2/Bs8/xRKVN0UcIvVLYlVP2ahho
	 Q6tX6D1CLBfsQldCWh9lFVDoLHCy/p5DXzpFoseds7IKsX9T1JGeQfbrD7+YgOEE4hJO4
	 6icNOy1k6UgRgH2XuAcfJEjcH5cqrAzQO34KCoHkVOUB1HcNbla+NqFHPAki86y0BCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eHtScAw09JTBx7nyWBfKz84wcpU+K7b4U1I6XWghQ/g=;
	b=q5xku/OWthtsqP71Dv8JEFyJVn9QGckl4qcDrlEwKIcFByT8auLe8uPe1As+R3nKlswu
	 ZQe1LKnwzExWgMMvFV0LkkdaGa0LGtlduwtW1btgyVv6xHAouBZ3BwXn0lYH+biIwftfE
	 qqgfy3hyonb8ZCE8kZpi2WaczdRnG9W0DYnxSv56fzWQQotKRjzX2Sxeq7Ifm7cbLUhfy
	 EARoMaSZm95fhfqmgfVefH8r89l0xoKQ8uDDGa15QAXx/Lub5rq7kVjFpbG+hxuv4j81y
	 OKnK50HL7ofiFqT9aw9x86JQ+XZCTbQ4zdhfUHr6fjYZR9zTUrVcHt5LSi/89X4DhWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 378FF1F00A07;
	Mon,  7 Dec 2026 13:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649512;
	bh=eHtScAw09JTBx7nyWBfKz84wcpU+K7b4U1I6XWghQ/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FL4pC8Y3p5uAxOs7bNYd/lwc+wPuM7PZGsaWPCA02CTDIt7SSRvC7LiA4fsg4DSwg
	 qaHVwuD1kOLIrWQGilosyOz2LBF1DXpkzIJnbs0/Zz+dYPeOvQx9LBUoDEd5W8+kiN
	 Y8Rs+/C7PdlVB4zATAQ1Qk9vFjR8GBPM80zvuGNjq66z4GRwacxIdn81QWOVEgzs0k
	 mqnDN1Xxh33gf9Db7sndNWMe8mAL37iPwpTS6GdmOPSUWiYNNxV9GTxuBe3aGGeqMm
	 sKU89bwFdG8uG4UpK7fHkyA3VgwM9H6/l95SpSaCkvHpO3Ng4bi/6wl5rwEM0Qf0Qk
	 Q4ARWF2Xe54Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBAEF50D31;
	Mon,  7 Dec 2026 13:18:31 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:18:31 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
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
Message-Id: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649510; l=4622;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=4oH3gk84SOBUpzeaeDRVyrMkEe5rQpl20+QQ3MFKxAw=;
 b=LxaGMHpoIvGEBirfHyxAx40dRaudQpw9Fz0fJyQbHRBns/znAcI1tV3fU12lcw3eSJowaa67u
 uCoxUMz+Rc5AE8v1k2lAfjPMb5H81yWRqnD0Xw0P33eFJHWBl6PFqm5
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the first two Camera Control Interface (CCI0 and CCI1) I2C
controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
default for boards to enable. CCI2 and CCI3 are omitted until their
register and interrupt assignments can be verified on hardware.

Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
OV5693 camera sensors.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++++++++
 1 file changed, 140 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..56011c3429d6 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
 			#interrupt-cells = <2>;
 			gpio-ranges = <&tlmm 0 0 191>;
 			wakeup-parent = <&pdc>;
+
+			cci0_0_default: cci0-0-default-state {
+				/* SDA, SCL */
+				pins = "gpio17", "gpio18";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				/* SDA, SCL */
+				pins = "gpio17", "gpio18";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				/* SDA, SCL */
+				pins = "gpio19", "gpio20";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				/* SDA, SCL */
+				pins = "gpio19", "gpio20";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				/* SDA, SCL */
+				pins = "gpio31", "gpio32";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				/* SDA, SCL */
+				pins = "gpio31", "gpio32";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				/* SDA, SCL */
+				pins = "gpio33", "gpio34";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				/* SDA, SCL */
+				pins = "gpio33", "gpio34";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
 		};
 
 		remoteproc_mpss: remoteproc@4080000 {
@@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
 			#power-domain-cells = <1>;
 		};
 
+		cci0: cci@ac4a000 {
+			compatible = "qcom,sc8180x-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac4a000 0 0x1000>;
+
+			interrupts = <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&camcc TITAN_TOP_GDSC>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac4b000 {
+			compatible = "qcom,sc8180x-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac4b000 0 0x1000>;
+
+			interrupts = <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&camcc TITAN_TOP_GDSC>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		camcc: clock-controller@ad00000 {
 			compatible = "qcom,sc8180x-camcc";
 			reg = <0 0x0ad00000 0 0x20000>;

-- 
2.56.1


