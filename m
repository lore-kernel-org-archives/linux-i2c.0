Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629840;
	b=0BgEgM98rugDNh7JsBc2eAh9UnVun5s326nOSPLOdztF2AddIHM75/Dyxeh4oj3g+By3
	 HyVNR8ZkWmULU3mb+wtnwfLB9SUPyfXGjpKDQG5CFCeyO2MK4X3LypPwcWZS9j9jTurJ5
	 eUBW78KS3U/7EJeO7tGVxNEJ8wpqox/SItYkYzfMNeqmBnwtXCsefMbFvblnjH7MGI/E9
	 i3GL6qrXQz5fZ0FwHQL2dgq1cfNkUVkbYCw1gUhB4Zd1Nr1PhqVkDXN77mTin5Mhr70QU
	 79oYOgOmqMnGYLkcIg2SD/ebgBY1D/re/l7SLOI80vGgfHq19UtOu9GjFRl+G9qZ3Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gw1DnN7G3xEY1Mam/ih5hOdndwUR/GMrfT0OLN5ySGk=;
	b=218J1jAxoFsiF0K7Q6VkHB7q47eoivvpN6gls+ZKoC3vjftCgS4ChFXJx+7ph4kwIs6h
	 9wuvsA0RdsHUoAp65Yrm06sNQ3tdf8mJ3gIeTpAncNL+QhvZg0TC4YzCt0oGdnGUVhb1X
	 lQhOXj95w1+rUT5cA+gQbQbpkF+h39cWcRxPyeR0NOqQgX0mu//U9P81E84h0AudN/Jbr
	 OFKxhktd5442wBWspDsLUHjPxKH4whq3OsgesNl3+70iWNjfM57MSRUqiSw6QstZO6Pqr
	 Jbhn8EBMENVdOzA1e5TdgjV7mOqwAGEZAnW9YK4UJenm5GxAjQAucfSIz2SOMWMyd0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfGUmkn4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A71606A33C;
	Mon,  7 Dec 2026 07:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfGUmkn4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629840;
	b=s54hYi4mOMY6PUjaMAaYdt+GbbTSRTcemUHK5kerQqD219VYEY5dZIl2/8P1nuuCRvyH
	 /TvqCAWIQkD3sy+FDGoJpPLJBb0L3/2kQ0OVJVDvlHV5r2ZRcUlqPbeBeE5iqnw2OJr1u
	 nqq8JnzLSKLsm56SKwAIwJtCoWn/bbME20gCcs5uaMYqV40v3nscHxO6k73XfLpwtH/hF
	 Dl02Bz9TsZqKNtu2SnfYq5UQwAUP6tEGpmkVuhWGl8f1MQn1uTJUjLC2rSMzqb1Zkued9
	 zwB823DGKkhZck+LrjrAStpx2UKXNyx4K5p/Xs/lKUxCSNSzGeX54UpoLRnmqINl0ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gw1DnN7G3xEY1Mam/ih5hOdndwUR/GMrfT0OLN5ySGk=;
	b=uQKut3TYWqy5pdVw/A12c1XaUaeyW39VwGe4jCxSzjbR7Ngne3GlcRO8YB7v4b6cifRG
	 CjrRtoKKKOPWiYiS0IaLR3bzEK++KPYJrY1xO8EzzPmFoswWDtzGiPgVQ5PjRCMwRGxaM
	 cCir0ru7jnpG+Om0i5qdUhfYxN7CyXZz5gSgR7YqsFfmPo0QxD0TwZApX8tMYkFP+okII
	 gC9X63MRuKoAghIggQq+mh/lKyEpyXn+XTPA8xj9lxRlrJgTV0fKDpdv2/9+mFMpWiPvA
	 vFkPVWnsLf74cXleL22uIi0WSm8mSLepIFQl7OtcI09qm8AUO9DD8cYq7E1rBbHZn6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A70D31F00A10;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629840;
	bh=gw1DnN7G3xEY1Mam/ih5hOdndwUR/GMrfT0OLN5ySGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EfGUmkn4tasrzND5Oc4I7ji4/r6kvfSpcPe3q4gjcnwWuTTxM5BdtfUQUUPT4nPnG
	 Ol2Uf1rNFDj/vo/gHHqffuCiUp/YLLdM3rV78uo2sCQDMTnfhT4XCznmbNT2kzQc6L
	 I+BaYKhOMFD/x4edujt9XXItscxAebCLFOhqP25zgdxQwC4yiZjtL66yT5ktT+JWkv
	 s844evNWuCYFHZNxTXnEnFnvt2w0F11jS0kh98TIFgyzgxK/rXuQ4PCi7hkSj1fYKN
	 6xBZX7CQEZ9/xiI54BtGkkKHZ+gT48r5G2rwcm/oNd3EeLISTWUD3tYBrISn8hVy+/
	 oisalOIcMzjUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3376B50B87;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:50:38 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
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
Message-Id: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629838; l=4513;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=9dzv6Z0unPZiHFYCFXuUrfcYK0yZ4bkG/2hrpbZ8PTY=;
 b=5eEfVnQKHEu5yff06GlTeoDsbc5Pf+AgSkAR/OZ2+/4HK9jhb38Fac8SAdSo2FDaypUfLGGtu
 FRh7a7eCjchC9oDJRzMfFwv9pNFAr8hzQQLLtSB08yymXweq2VJnt7d
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
their TLMM pin states to sc8180x.dtsi, left disabled by default for
boards to enable.

Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
OV5693 camera sensors.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++++++++
 1 file changed, 140 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..401b4db6a4d5 100644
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
+				bias-pull-up;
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
+				bias-pull-up;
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
+				bias-pull-up;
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
+				bias-pull-up;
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


