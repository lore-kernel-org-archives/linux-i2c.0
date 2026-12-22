Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973826;
	b=NXi0vz9LPCa/rI+Wep2jF5cxk5/BOWr7GjAvAVVgWke5z22kce6IG+IAe6yO2jsHmDAX
	 zDp75LblETvDPdEM1IcaaxzU0ntBOMRoWWKdbLVq2VLyY9/omrSs7Pm4VuJ99owWoL5/k
	 k2bqxC3NUflXBXV7jkwIJdRKVjOWyoOl4VLsucusrbO4LnG38ecBUees0JAdZv6SJVMx3
	 bkh3LGI/AVHs1fZFHZpK5lL4mjK3AkXjGGVyzhiP4Lffw2xZ4XUlRSXB58cJueA4DUUiK
	 wpd2ZqC89XSjcjapNB73Deu0NBAB13aPpC8utaE3OtmC4aOG9SfXj+HxVtifrBE94WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QeFMjTndape2atv6uiDHkCg7RgrsgJ6oT3dfK1ugrY=;
	b=ShDMpcwUzrg6dDDEklN1xYMVzGDrM8t0psS0VTzlFPJ7+iRAq0i8QrhXtP3d0UxfcE6S
	 QbYm/O+6XGHJxpdCcNxWbZWHEn+UsG/cCoBNury0DlRfSIFv1WBGMfuvqhKtGq6uUh0kC
	 WDT0g2I90lGsMSVd/eB0MTLoArlZHeqIo9k2HmFr1O1TEPGFLqECNdv/6RydbWNXkn87F
	 46vEIVDx7ehdDjk1Mt84QOKR+a6/5yJ0EgTxt0YJ9bQC4G6L8V1BxXZ9asLI6cDo+hCUt
	 G52dsvp+xQpm7BIULoT4gsUWK7n4Ph7NkooyfkhYwfbitSVejei42juphDsvRfVJj2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMQh6mVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6018260A2612;
	Tue, 22 Dec 2026 21:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMQh6mVt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973826;
	b=QOfZwQoIfTRiZfvmr8lo2dvHAillEiB5pS7xhYnXjbcQjndkCFruWQ7kfYQ9zxP1AHsg
	 VxipQ/B3EmUaaiNLp+Lx24baj8hefn3EXJk/llBy/hSKsaJoh+ideHWq/OxA9vEEkJ9t+
	 nKBqtIS/tnUaAnTiPyCHBS+Rz/C4D1zp7y33QlwTvr9q2qEDeVYJ2rS0PtwpqEtpsMbNI
	 XWfm+UY6HH7uaubRqcP1yfZ5D0UGvV3UTPAzXIgIBwbmqKB0aRik3yIokGL0HI2EnB5Ct
	 g7EJDaOHY8fbD119Vjv2dWftFCc4AMrUDYasBYtGNHxSsTBv5coEA8FWYTAgaz6B78g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QeFMjTndape2atv6uiDHkCg7RgrsgJ6oT3dfK1ugrY=;
	b=U0kVvQXk5awH/J5dtprWIzJt3PuEXEdfQ05ekzcsd8YN10udxGEm8kULzQsZ2Ij41/TT
	 Twc4g931+/09NH9knCaFlP/GuElnYmndLIn65YnjG5DYhHQCF7EzMsj4tC9pabYdrwgxm
	 Cj+3P0lKYLW+HDV5XBqJMbzGda996TMt4YDe4j86pAbiNhsqD0Y27F0iyjkC1eLOh9IIe
	 C5bwlPkZvmPZroB794lA5nFtARF5dAuNSVi+RmyfSwMIGptHk4tr4iKy9/2LorPB6omnD
	 zy17A90JmG5k4sO+aOxvginjPLa4iJaI/x5WGjNzBNLBBIbiiP6Z/5d/TQdMRgGGTZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6558E1F000DC;
	Tue, 22 Dec 2026 21:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973826;
	bh=1QeFMjTndape2atv6uiDHkCg7RgrsgJ6oT3dfK1ugrY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eMQh6mVtI1iGvJbkj6TIBVlsdjtTX+n4xihKTJJcnjMgWcCXwzw5UU4V3zS39x0nq
	 3BcisRd1VU+khcofbPnDjOsUmjRO/YhISL513eWAusD2oaggeahtnRJ/9PK0t9YGcj
	 hO6EbI2YagoiBp4CrCAQPRqr5aEXDvgYDlRd39LCuq/MYa6NkqVRD05K18VesjqHyh
	 7HdJVqBGcQVkm+7cwhitc8zDYt824IGMxxiyx/pmnLvVAt44l2N6dYxkZ/mv4bibTO
	 YLdghdWAkJyxrOC/Rt0QSZv0UHPANbiQAlHOj4NdRA/v0SXX40hqrwOoqhy8/Zc+kA
	 q+SctISAlIh6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0BED56B17;
	Tue, 22 Dec 2026 21:10:23 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:07:58 +0300
Subject: [PATCH v2 03/10] dt-bindings: media: camss: Add MSM8952 CAMSS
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
Message-Id: <20261223-msm8952-camss-support-v2-3-840b98d8183a@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=8593;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=VoHEVEwNlZ/ut85qVFITlpNe6TOJw2Jpl6kMjulnnDs=;
 b=LjOIMqvpJgUOppeuWQlgvzfmNWZgWABxWk9v7+RgTTRZq2CU+vMZVlarJP2l0v2aNz57oCKO+
 8eBGmvzBZIwBgBmUiXLfDLqUohQ/wkNxeVMfEqSeKFM09KVEOqkvoZ8
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Add bindings for qcom,msm8952-camss in order to support the camera
subsystem for MSM8952.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../bindings/media/qcom,msm8952-camss.yaml         | 274 +++++++++++++++++++++
 1 file changed, 274 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
new file mode 100644
index 000000000000..aff5e9c3a597
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
@@ -0,0 +1,274 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,msm8952-camss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8952 Camera Subsystem (CAMSS)
+
+maintainers:
+  - Muzaffer Kadir <muzafferkadir@mainlining.org>
+
+description:
+  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms
+
+properties:
+  compatible:
+    const: qcom,msm8952-camss
+
+  reg:
+    minItems: 13
+    maxItems: 13
+
+  reg-names:
+    items:
+      - const: csiphy0
+      - const: csiphy0_clk_mux
+      - const: csiphy1
+      - const: csiphy1_clk_mux
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: ispif
+      - const: csi_clk_mux
+      - const: vfe0
+      - const: vfe0_vbif
+      - const: vfe1
+      - const: vfe1_vbif
+
+  clocks:
+    minItems: 28
+    maxItems: 28
+
+  clock-names:
+    items:
+      - const: top_ahb
+      - const: ispif_ahb
+      - const: csiphy0_timer
+      - const: csiphy1_timer
+      - const: csi0_ahb
+      - const: csi0
+      - const: csi0_phy
+      - const: csi0_pix
+      - const: csi0_rdi
+      - const: csi1_ahb
+      - const: csi1
+      - const: csi1_phy
+      - const: csi1_pix
+      - const: csi1_rdi
+      - const: csi2_ahb
+      - const: csi2
+      - const: csi2_phy
+      - const: csi2_pix
+      - const: csi2_rdi
+      - const: ahb
+      - const: vfe0
+      - const: csi_vfe0
+      - const: vfe0_ahb
+      - const: vfe0_axi
+      - const: vfe1
+      - const: csi_vfe1
+      - const: vfe1_ahb
+      - const: vfe1_axi
+
+  interrupts:
+    minItems: 8
+    maxItems: 8
+
+  interrupt-names:
+    items:
+      - const: csiphy0
+      - const: csiphy1
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: ispif
+      - const: vfe0
+      - const: vfe1
+
+  iommus:
+    maxItems: 1
+
+  power-domains:
+    items:
+      - description: VFE0 GDSC - Video Front End, Global Distributed Switch Controller.
+      - description: VFE1 GDSC - Video Front End, Global Distributed Switch Controller.
+
+  power-domain-names:
+    items:
+      - const: vfe0
+      - const: vfe1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    description:
+      CSI input ports.
+
+    patternProperties:
+      "^port@[0-1]$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+
+        description:
+          Input port for receiving CSI data.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+
+              bus-type:
+                enum:
+                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+            required:
+              - data-lanes
+
+  vdda-supply:
+    description:
+      Definition of the regulator used as analog power supply.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - iommus
+  - power-domains
+  - power-domain-names
+  - vdda-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,gcc-msm8952.h>
+
+    isp@1b0ac00 {
+        compatible = "qcom,msm8952-camss";
+
+        reg = <0x01b0ac00 0x200>,
+              <0x01b00030 0x4>,
+              <0x01b0b000 0x200>,
+              <0x01b00038 0x4>,
+              <0x01b08000 0x100>,
+              <0x01b08400 0x100>,
+              <0x01b08800 0x100>,
+              <0x01b0a000 0x500>,
+              <0x01b00020 0x10>,
+              <0x01b10000 0x1000>,
+              <0x01b40000 0x200>,
+              <0x01b14000 0x1000>,
+              <0x01ba0000 0x200>;
+        reg-names = "csiphy0",
+                    "csiphy0_clk_mux",
+                    "csiphy1",
+                    "csiphy1_clk_mux",
+                    "csid0",
+                    "csid1",
+                    "csid2",
+                    "ispif",
+                    "csi_clk_mux",
+                    "vfe0",
+                    "vfe0_vbif",
+                    "vfe1",
+                    "vfe1_vbif";
+
+        clocks = <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+                 <&gcc GCC_CAMSS_ISPIF_AHB_CLK>,
+                 <&gcc GCC_CAMSS_CSI0PHYTIMER_CLK>,
+                 <&gcc GCC_CAMSS_CSI1PHYTIMER_CLK>,
+                 <&gcc GCC_CAMSS_CSI0_AHB_CLK>,
+                 <&gcc GCC_CAMSS_CSI0_CLK>,
+                 <&gcc GCC_CAMSS_CSI0PHY_CLK>,
+                 <&gcc GCC_CAMSS_CSI0PIX_CLK>,
+                 <&gcc GCC_CAMSS_CSI0RDI_CLK>,
+                 <&gcc GCC_CAMSS_CSI1_AHB_CLK>,
+                 <&gcc GCC_CAMSS_CSI1_CLK>,
+                 <&gcc GCC_CAMSS_CSI1PHY_CLK>,
+                 <&gcc GCC_CAMSS_CSI1PIX_CLK>,
+                 <&gcc GCC_CAMSS_CSI1RDI_CLK>,
+                 <&gcc GCC_CAMSS_CSI2_AHB_CLK>,
+                 <&gcc GCC_CAMSS_CSI2_CLK>,
+                 <&gcc GCC_CAMSS_CSI2PHY_CLK>,
+                 <&gcc GCC_CAMSS_CSI2PIX_CLK>,
+                 <&gcc GCC_CAMSS_CSI2RDI_CLK>,
+                 <&gcc GCC_CAMSS_AHB_CLK>,
+                 <&gcc GCC_CAMSS_VFE0_CLK>,
+                 <&gcc GCC_CAMSS_CSI_VFE0_CLK>,
+                 <&gcc GCC_CAMSS_VFE0_AHB_CLK>,
+                 <&gcc GCC_CAMSS_VFE0_AXI_CLK>,
+                 <&gcc GCC_CAMSS_VFE1_CLK>,
+                 <&gcc GCC_CAMSS_CSI_VFE1_CLK>,
+                 <&gcc GCC_CAMSS_VFE1_AHB_CLK>,
+                 <&gcc GCC_CAMSS_VFE1_AXI_CLK>;
+        clock-names = "top_ahb",
+                      "ispif_ahb",
+                      "csiphy0_timer",
+                      "csiphy1_timer",
+                      "csi0_ahb",
+                      "csi0",
+                      "csi0_phy",
+                      "csi0_pix",
+                      "csi0_rdi",
+                      "csi1_ahb",
+                      "csi1",
+                      "csi1_phy",
+                      "csi1_pix",
+                      "csi1_rdi",
+                      "csi2_ahb",
+                      "csi2",
+                      "csi2_phy",
+                      "csi2_pix",
+                      "csi2_rdi",
+                      "ahb",
+                      "vfe0",
+                      "csi_vfe0",
+                      "vfe0_ahb",
+                      "vfe0_axi",
+                      "vfe1",
+                      "csi_vfe1",
+                      "vfe1_ahb",
+                      "vfe1_axi";
+
+        interrupts = <GIC_SPI 78 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 79 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 51 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 52 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 153 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 55 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 57 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 29 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "csiphy0",
+                          "csiphy1",
+                          "csid0",
+                          "csid1",
+                          "csid2",
+                          "ispif",
+                          "vfe0",
+                          "vfe1";
+
+        iommus = <&apps_iommu 0x15>;
+
+        power-domains = <&gcc VFE0_GDSC>,
+                        <&gcc VFE1_GDSC>;
+        power-domain-names = "vfe0",
+                             "vfe1";
+
+        vdda-supply = <&pm8950_l2>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+        };
+    };

-- 
2.56.1


