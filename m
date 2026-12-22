Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927410;
	b=s6QLIB3fofogICf6c2ZGSVeVWeRsy3nuO04zDE79QRladYP2Xjhm5tkG8oW/hbmw7/l0
	 uzosV2ri1PTvKpt+qvZ0W4LFJkWDR11t2beE9JzrNsT9Ew8b7b1Ve9nIUi9LtSFp2KnMm
	 weC8v4K+xgF96Ik8pKVfH4ZBWO877DywNizjGnZBTk3HmoYoCJ5nqXT8IQNVtJvAIM8nQ
	 /6W8yMlMLLxTmTD1OsonN0xr9cCRtyUbpotp0VM6BbRWPciRGwwqYgTWBNPuaTfTp7rIb
	 kL/HIU8JxCKIa/CnQVwxEtNbDRuTeI+HwR/WufZXz5ri/FK4TIFzbGfBXO4EfDKF/VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NLYTwURRlIjmXO14z9y7/lZHITPTjcxPSdHRtPC+5BE=;
	b=gWk9M0+e7zbW4uqf6ZjzbNL2+loczEIgtara9vmZLdyOjuRqr7S7PHtU1y4HvshtROac
	 7KPJQb1wHKlllG+1k9WujDpJ8bEsTe9jq8seLSbW8MgGa/7/jVNMBt9FMXeFzaDdFL57+
	 7aXdow1jmVvqAEAWOqPLs4jIwVa9zZ8flFEzSElHjSEF4saENLJ9m4TQ3nMRJWh+FabDm
	 Hkgf4pVZp/cueJr1dNJYuWkfrQ4ZMDpiATF5JamUCaTah0ge1ALq8DDsg4Xb8W9oi97Bl
	 I6LErY/BeGGzwDUFzHwCRCrXCvQUvzpGK2R1TqqzfMnn6slCxVdIgL8fkLdrnpg1TKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq1+lQLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCDC60A3814;
	Tue, 22 Dec 2026 08:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq1+lQLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927410;
	b=pKAHCOHhECb/ZAc0m4qJJPAjXkZLBIbZ9Hhwm30aoAfY0yGDG7hJHhcIGLPtQBcfvNhn
	 Xei4CnJYVbzRp1FoLCsqsO6AcUGmGABy3rgHTm1sxap+GnfMdRAqtWOQwrCE/ueUR52y+
	 i20OIL3F6mjNeKHrwrbCh2b1eZ7Bnh5GVwgHZvMdZQVL9dcrh+nrI8AAsq2PQpdLfVVk1
	 DssVHFBoEHDSJCuKsCjbcuefHAs2/11kqS7q3FXJJmbi6v5QwKu5WmfxC7WRJSMGvESvb
	 WQaEewCYDULfYXUGQqGtw6dAyt4L+JI3n66j1Z1iNVRixX0BCq2JYZ6RyazxRDl5W0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NLYTwURRlIjmXO14z9y7/lZHITPTjcxPSdHRtPC+5BE=;
	b=MKBgWevAtolBtobcNGnC8goOCL9WXJ/0CL4VIyKAsRUNp0eGTINYyW16aU5MXeeCVeOc
	 Q3d7/MTuvdAtST9Ro9on90LF0X0PXrhk7n2V1UQ3sJYguCLmhVwEq0Se40E9KGWYbzxQI
	 s+0Kgg7WZ+gDfGRREzJgPloQ50fR3O+CfSg86q84GlOeNHqa8hZhj0LFa+oZeT5hvVABe
	 ojxewz/d7LEvauRdVFKBzqbeDtSxTRchbqV7ak3SxFvu3iiF/QHaGYcoluwwo2AuMkLil
	 GUP0GElfAHVA44r5+t5ybicICP+AFQte871qMs2mpQA/YVmdu3Lf2kiVUtlA8eN6ZTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFA3B1F008B3;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927410;
	bh=NLYTwURRlIjmXO14z9y7/lZHITPTjcxPSdHRtPC+5BE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fq1+lQLDcSQPtVYRunESj5aTbg41j6Unii95pg2cXfVJzfkRIcANgocOPdS8ZgdTf
	 tQBT4cuU+G+Yo0BECY6oVv+GGbcPqUuF8eab0tI0evUToNsaQQzrLr888ln3avzTds
	 +AscFA2TjL4kp1DG6MaTGcsVPXsRztH30xPitnp4gw07vax8du0cPRP7m1Nc1BFY1n
	 dgcy2TWEi+twQz5vvuTLZ9zgYIQkg+WQIto2bqMup8jshErIxoozCzg//99KN+bF64
	 BiO2JWOdlmvKShsXfjZxUcq/JuVPf3iLDTFg7LbEorzS2fU5VeY0jHQSgDT4DTEEch
	 nyRY+y467/brw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 176DA566B6;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:21 +0300
Subject: [PATCH 8/9] arm64: dts: qcom: msm8952: Add camss and CCI support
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
Message-Id: <20261222-msm8952-camss-support-v1-8-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=6375;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=H7q4eVp8vX4BTlUzQPS4akLKVUrpjkc2cx+KUd8r3fs=;
 b=WK1jUxs4VCLF8tfCdJBS3gpvXcng/p4esO9UYziXPfkJmFisZIsI548TQVy+NSFX1rs5IL7dL
 ceZ/DvjJ9QHDZLIfsojEzWK3OS20XNEp3D/WnHBchO+0AzL/2Bidg5y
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
index c94abdd24415..77608beb42e7 100644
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
 
+		camss: camss@1b0ac00 {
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
+			power-domains = <&gcc VFE0_GDSC>,
+					<&gcc VFE1_GDSC>;
+			power-domain-names = "vfe0",
+					     "vfe1";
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
+			iommus = <&apps_iommu 0x15>;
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


