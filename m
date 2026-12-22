Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973829;
	b=a7QbN2VL8Doz0VN1fQKDlQRLy/csqHmuUFjjZwxjJWJfLQeAsC6RbKRXKIcANCu19Gin
	 j4DCt69DSZbjTgdwjVulHFK5GU7TipOx9nyMYGWWq7S745GfB0Cs076C5jGLIol2BjpKS
	 gv2h9/Jm7jmAet0bq6ALav9/noyOi45Z0Jo6z5Tev2+v9v/Umj4qiUU9ogiUnlHvjBdyO
	 cuVkj9l441FWKC3Q5pTFMybav/1kWTZIS9A7zo0VsvQQwKlDRJSl/dYdNGdL8vYrC0IJe
	 13TxQ8JroPobcHO/KO6Fk/1xC2Mk0XZBRrxDN7qDag26qLscfwj/oZefd3iurupgDLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbTiOCKJ0Ww3IldFA+6XFVhlD0fYc4WUamm5yFIsM=;
	b=cOgzwf8wbTDUbgeewHemLq+WmBZYtVuYEz3ljsBwDiJBPNhP+rG99uK9pOZcZhNB09WJ
	 w1ZrLJfeG8+CzWRPiyOaFsg4F9xDqlN4tBMipnEBtV101zwnykjGn1hNh+3shlvgKqfe4
	 EJtL9iQTzs8d3+DCOdfwyS4OduI5IUgvB/IL9RC2gQOm5uN1XRDiQkqe2b2LJNCZphq3b
	 cSpQZTVBozeu7gvZYesPALD54FO7tVMbu4i0JaetWDQp5ZHWNLoQFRbUJITZim7Yhjpun
	 2RTwOIdt8hfsbkmjXcE7SIfmMUem14QowXonf10zRrGs2ZWbAKldnUDgJmQSoerJWEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsZ9rl0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4945F606A6A1;
	Tue, 22 Dec 2026 21:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsZ9rl0S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973828;
	b=2QRuckBZGMwQqlDi3DIejs6lTcmxvV/YbCq8r8q88KZTNciaC0eInGQjRXwvUIbtGy72
	 awOW4/7tqktWWLPMgoR+KBxqfSKk7dq/5eKurcSNmwnbPpLyAMRuAtoKOLNOLNMkmsCBx
	 +41hLCeZlE2qjgFMPibyhv5yGGRIqEXFt7UrTF3+F19X6u8jfunT20RZVutecw8xY8yAL
	 7Ccr8c4QdgiwgHOe40eon5VoegnUULqedgzcHMMyQ35/SigUETq8sbpvkQrT/d6dhhZ05
	 ZzC/fn65k/pw3UdWFAM3EqDF3M0fFPx6VKBk03B4l5wOBXnyFSEFntPKrkZNF/dzQEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbTiOCKJ0Ww3IldFA+6XFVhlD0fYc4WUamm5yFIsM=;
	b=kYdnjLMWrK+j9jsNAib4+XnmpKboBonaQ/IREoXuDRSrlaszSGHfFm0MhHZc3AwtydYC
	 SREsaWiKPwAxPmFvuYrAfDCKZRmg/EekO5wbqms4VOfH+UoV5l8jazs85KGEweWUGB4Qz
	 C2yuQp9qBI3kykOIOy+IUVTiFqqcwGCvtO0zWTRkT2Vqge1Gm3WsCheTd905pNRgCRNHT
	 2ygTm+42ziB5tJXAkSbGI/31pG80iBKfLtOfcGL8+bWxijLSaSWDDOsE91AOMhakVgmQH
	 mx0+sBVrdWN4RpEBCZCYQ2yqwck9QxpNopReGEs2wXnW5vwpi2wmhFbEHo8rVIkqTGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 110F41F000DB;
	Tue, 22 Dec 2026 21:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973828;
	bh=5YPbTiOCKJ0Ww3IldFA+6XFVhlD0fYc4WUamm5yFIsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gsZ9rl0S17aX1myh0XeDudd40NZ8UyubcZuZNyhEZrlvqjj8K85ZGK4bXgxBFolMu
	 77per8d/0q7xh7Q6yx3mptHFk5unfP37LpMJKxZ269hjnY4RrekFhyCnL8uNfFatOv
	 C71sRU93LmBa1y0BxBLE0jB4CpaFJiFA2nU9LFzVajoVzHAo/GPF+xNPOc30Ki4yKe
	 FgBR+CWgUmzJSvo+VTPjufudj9F1kyEm1eD7e/Emq/gPvh2AqwlNGtO1/db/ykECf+
	 yloW6fF8b/bbmRTr+3sKWVzoaJlIAFziDSBRY1XGYkO82giWcOLSPhHYN5857CGIqo
	 FtPujjAtrNInQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7328B56B2C;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:04 +0300
Subject: [PATCH v2 09/10] arm64: dts: qcom: msm8952: Add CAMSS and CCI
 support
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
Message-Id: <20261223-msm8952-camss-support-v2-9-840b98d8183a@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=6373;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=1NoGeIiI8Qn9tprFHmqQ8TkO6iMI0YZ5w9XRqigLbnk=;
 b=GDgwCbHzw0yGMSR8JEtrc702kkxXAim0vzHnEyGIH1mwFsO14dtujP2bi14qp1sgDZZ/jtjJ+
 a24XNrq1lXXC3f67DMnVjZbMTUkb+9ia1ECMtSfAifvqUrGqJd6DDed
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

MSM8952 has a CCI with 2 i2c bus and a camss with
2 VFE, 3 RDI per VFE, 3 CSID and 2 CSI PHY.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 arch/arm64/boot/dts/qcom/msm8952.dtsi | 208 ++++++++++++++++++++++++++++++++++
 1 file changed, 208 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8952.dtsi b/arch/arm64/boot/dts/qcom/msm8952.dtsi
index c94abdd24415..2c400d9acbb5 100644
--- a/arch/arm64/boot/dts/qcom/msm8952.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8952.dtsi
@@ -1182,6 +1182,41 @@ blsp2_spi2_sleep: blsp2-spi2-sleep-state {
 				bias-pull-down;
 			};
 
+			camss_mclk0_default: camss-mclk0-default-state {
+				pins = "gpio26";
+				function = "cam_mclk";
+				bias-disable;
+				drive-strength = <2>;
+			};
+
+			camss_mclk1_default: camss-mclk1-default-state {
+				pins = "gpio27";
+				function = "cam_mclk";
+				bias-disable;
+				drive-strength = <2>;
+			};
+
+			camss_mclk2_default: camss-mclk2-default-state {
+				pins = "gpio28";
+				function = "cam_mclk";
+				bias-disable;
+				drive-strength = <2>;
+			};
+
+			cci0_default: cci0-default-state {
+				pins = "gpio29", "gpio30";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_default: cci1-default-state {
+				pins = "gpio31", "gpio32";
+				function = "cci_i2c";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			blsp2_i2c3_default: blsp2-i2c3-default-state {
 				pins = "gpio94", "gpio95";
 				function = "blsp_i2c7";
@@ -1551,6 +1586,179 @@ mdss_dsi0_phy: phy@1a98300 {
 			};
 		};
 
+		camss: isp@1b0ac00 {
+			compatible = "qcom,msm8952-camss";
+			reg = <0x01b0ac00 0x200>,
+			      <0x01b00030 0x4>,
+			      <0x01b0b000 0x200>,
+			      <0x01b00038 0x4>,
+			      <0x01b08000 0x100>,
+			      <0x01b08400 0x100>,
+			      <0x01b08800 0x100>,
+			      <0x01b0a000 0x500>,
+			      <0x01b00020 0x10>,
+			      <0x01b10000 0x1000>,
+			      <0x01b40000 0x200>,
+			      <0x01b14000 0x1000>,
+			      <0x01ba0000 0x200>;
+			reg-names = "csiphy0",
+				    "csiphy0_clk_mux",
+				    "csiphy1",
+				    "csiphy1_clk_mux",
+				    "csid0",
+				    "csid1",
+				    "csid2",
+				    "ispif",
+				    "csi_clk_mux",
+				    "vfe0",
+				    "vfe0_vbif",
+				    "vfe1",
+				    "vfe1_vbif";
+			clocks = <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+				 <&gcc GCC_CAMSS_ISPIF_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI0RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI1RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI2RDI_CLK>,
+				 <&gcc GCC_CAMSS_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AXI_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AXI_CLK>;
+			clock-names = "top_ahb",
+				      "ispif_ahb",
+				      "csiphy0_timer",
+				      "csiphy1_timer",
+				      "csi0_ahb",
+				      "csi0",
+				      "csi0_phy",
+				      "csi0_pix",
+				      "csi0_rdi",
+				      "csi1_ahb",
+				      "csi1",
+				      "csi1_phy",
+				      "csi1_pix",
+				      "csi1_rdi",
+				      "csi2_ahb",
+				      "csi2",
+				      "csi2_phy",
+				      "csi2_pix",
+				      "csi2_rdi",
+				      "ahb",
+				      "vfe0",
+				      "csi_vfe0",
+				      "vfe0_ahb",
+				      "vfe0_axi",
+				      "vfe1",
+				      "csi_vfe1",
+				      "vfe1_ahb",
+				      "vfe1_axi";
+			interrupts = <GIC_SPI 78 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 79 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 51 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 52 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 153 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 55 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 57 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 29 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csiphy0",
+					  "csiphy1",
+					  "csid0",
+					  "csid1",
+					  "csid2",
+					  "ispif",
+					  "vfe0",
+					  "vfe1";
+			iommus = <&apps_iommu 0x15>;
+			power-domains = <&gcc VFE0_GDSC>,
+					<&gcc VFE1_GDSC>;
+			power-domain-names = "vfe0",
+					     "vfe1";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci: cci@1b0c000 {
+			compatible = "qcom,msm8952-cci",
+				     "qcom,msm8996-cci";
+			reg = <0x1b0c000 0x1000>;
+
+			interrupts = <GIC_SPI 50 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CCI_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CCI_CLK>,
+				 <&gcc GCC_CAMSS_AHB_CLK>;
+			clock-names = "camss_top_ahb",
+				      "cci_ahb",
+				      "cci",
+				      "camss_ahb";
+
+			assigned-clocks = <&gcc GCC_CAMSS_CCI_AHB_CLK>;
+			assigned-clock-rates = <80000000>;
+
+			pinctrl-0 = <&cci0_default &cci1_default>;
+			pinctrl-names = "default";
+
+			power-domains = <&rpmpd RPMPD_VDDCX>;
+			operating-points-v2 = <&cci_opp_table>;
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-37500000 {
+					opp-hz = /bits/ 64 <37500000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+			};
+		};
+
 		gpu: gpu@1c00000 {
 			compatible = "qcom,adreno-405.0",
 				     "qcom,adreno";

-- 
2.56.1


