Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927408;
	b=x3Iv8L5jWNKy4xl7Cb0OV+UyJ3HVUhORtRWTpU3kIkhOLWo0llu6i1CMLw739AA9RKxt
	 g6DPPX8MRqHqCTKhzPcWL7k5OdNnxF4j7CfTS+94CNCPlZ8IIE6w3A+SpeYXDYJSMdlXi
	 Ixyxm6Aqh0nIJmN5XlRVEpqs5nFEt89Ncm/NnSSqwP5gKkXAXGbddwmx04asaEw59ATR2
	 TJHk8GqMR2WguvnMFrNbD/p7yth2tlNtV50kqyPHLW4r91hCRas4YKGRZd8u7YbHp+j8j
	 rg3i+Gt/YOpbUfr73xLWSGJdZv5qp8xHbt6vYn+RjueLuGJpjThADFkGA9vyE8+C9Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/5/eSAHAtEg3hSv99wc/5JkkUZMN2Ywko2pst0CkMcw=;
	b=30AeCTHJvwBiBKafUEgqRHBPpusQSuFuzWs/N4yME1tpF0VOod7gsS85hTi/y3gtHwqe
	 5Pa+C1j3U9mDKX86oaQTT14YFp2NhVn/sMZ/nlvacmZr4p0CgGOhXlFe1gThTkvHdNxv9
	 8pnLAmOHkcN/fY26DQmYCmhgyQHKHb///UHczLa15UpLNGgmkmS+Hk5lBs9ciS1ZIRFc8
	 4ayv3T79K3/2FhwGGoXXgjnE3CoJniSCsKA+HI9BIwJ3XfNACE/eeLmqQsbFot4ckUpvu
	 gmD7Zh/rojP1CPU/yq19kSkUvDqvNKKOkaA4xohEwu5Sg/jiqRp+DdKDa9WqKiKaASA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ga0iaSBo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62C5606A6B5;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ga0iaSBo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927408;
	b=G041wpWB5cZ44C5WjXlOvnOzYqz00dsJaCZIxNSH/vuRsQUpNp3fLiPXeo093IPYjYCI
	 oWZEsbTxwBbVMepiD/8hjAAw4t1aAQNUrjwRTidRiAtYXCJTO4f+7o/9xDBxfqtGkSmKe
	 +bnfQo7nToA32Nn6MBvdKaKRWj+U10c+ZvUKVSkOFPGbvIg9xnkyphyokhSIIxvFLzO1b
	 8/Ey1RyZKRsyeLi+xSdS614g5M6qDXuZ4TG0awAxp8knqy4/c/6FWaz9E+CFfmmjk0nsu
	 HONL9XUCs8XwWLxpn/t8YiaP1rnRklJmLL72BKs6CIkosoIT4+T6y7cjj1gofVvGmfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/5/eSAHAtEg3hSv99wc/5JkkUZMN2Ywko2pst0CkMcw=;
	b=M9tnbTpbwDyTcNrLunYxvC3ePea2OseKsrmYpvFhGneTWmJwDOPYRUvEEU1i3gYAFWOP
	 k0EH/xo+RNKNjj75ohYJ58giAwTHRi1HbTKZDw766OuVuOnA4qtOMqM9N4GAOa1CKUSW4
	 n5df7P7uPdb3cwbgboAalI3Fz/eiNfzwRgzIhP8xHIJ7I7s9Me9F78UDpxiw9lbCgr4gm
	 QkBHRpWuYN+sB0XS1AdG5AWPbyQJMd35Wz6bnEFsFWpywENDJX5LMVW7WU86q5/P09K0B
	 Qrf9KHXyjaiGyw4ZUhOSF3sWipVk8KpF0h2U6eTmYUyr0Wq6FjY5tUk+/PSxhVT4Wgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C8751F000DC;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927408;
	bh=/5/eSAHAtEg3hSv99wc/5JkkUZMN2Ywko2pst0CkMcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ga0iaSBoE7TKzdGRDP+PzAOFXKFkR9lbrgXinA9N/y0RHX6wx8pDAPQIMURlLNZtc
	 0eWCEDAavjOvrjN98/74jgQ2GOvWVfM6xVjevqv6yOAyNXfVrEoDfYU8Eh2cCcsWec
	 KtQ6MjzwBylZUe6cRZBatwObyE/ju9OW/FMIf+8ds90Ck51NES41qPxe9eXL7xu00M
	 QFWTU0uV7u6l8CskJOsT/NVHLaOaoadihCtFh/OTa4HkP6JCr9GWe9z6A171uE+VXF
	 Js4WEqqoD3VG2lMYGC6EhJrVoTHWIzvB7uTrhWvbpIV+xn+t84N1VPd6Lox7ijU/ul
	 eLH6DEUzfsrgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C85A05669F;
	Tue, 22 Dec 2026 08:16:46 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:15 +0300
Subject: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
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
Message-Id: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=8578;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=CLSrV+xWStOY73TO1arR+O85Zc7fM3fqUDo7bhKfWDc=;
 b=mrDkZ5RPtgaKnw1j9DWjyI5Oxb8Pb44OX08IHmKnOw72dP4UgyvarUMEMZvFk2haU+yc7bN23
 Ljcl3NSL6knBzbc/SYpe8Aloz+WnM3GLe2Y4MlA4IskNWMLZaOD3LeU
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
 .../bindings/media/qcom,msm8952-camss.yaml         | 270 +++++++++++++++++++++
 1 file changed, 270 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
new file mode 100644
index 000000000000..7298f5ba5ea6
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
@@ -0,0 +1,270 @@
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
+    camss: camss@1b0ac00 {
+        compatible = "qcom,msm8952-camss";
+
+        reg = <0x01b0ac00 0x200>,
+             <0x01b00030 0x4>,
+             <0x01b0b000 0x200>,
+             <0x01b00038 0x4>,
+             <0x01b08000 0x100>,
+             <0x01b08400 0x100>,
+             <0x01b08800 0x100>,
+             <0x01b0a000 0x500>,
+             <0x01b00020 0x10>,
+             <0x01b10000 0x1000>,
+             <0x01b40000 0x200>,
+             <0x01b14000 0x1000>,
+             <0x01ba0000 0x200>;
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
+        power-domains = <&gcc VFE0_GDSC>,
+                        <&gcc VFE1_GDSC>;
+        power-domain-names = "vfe0",
+                             "vfe1";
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
+        iommus = <&apps_iommu 0x15>;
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


