Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705388;
	b=q6cnCyj5Fg6cajzGCk8/iyMg8YOKwdO7aRAUoTQJSnzVfYk/QdG+ifmABkiBfPcML5Vr
	 rMlOjwzH4j5Yej8OEwno2DN7JeyX9y6ABold4rWITl+c1kwDV9bvHFRjV9G4bFo/1ayrG
	 TaG9Izz/UT8eOtDL86QiHT2uE0d9uAqFvHzr7mabEuStwLOPP+R1Neleg3O8BfDkkGHuP
	 M6XjW68rgL1QgrufixwwPc2GXDTOXMr3vbMSLBo8BjxzzzycMmDxIO1Y7H7AVC0FdXSbg
	 BXnol17VRGbrQGsohYY5M2JxxYO+3FuAMUSU01tnhe/YD1j/frqiPgNpsyTJSizxsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705388;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+rbG/aOmqvqYpDPA++ETDXkJfyTXM7hx6nF4ckeRXRI=;
	b=tyrQO+MxTMm+ywUjt29k/CHeDdawad/hlm/v0RLoOVP2jd3bSSIHubGZK1117Ks5sRyL
	 E4ah/DrabcDRbDQXBJgbhSlc6qPUWixdJRI9xB7k7TsM8A5ThkXdI8K/pyd0rGShkyKf6
	 EyBRQ8TD3NrvBQgk2ew50boxdJ0OFVbBacL9v+pgJQdU5mwYkcvfPUfX7iQ0P0oFCkz3r
	 ffBulybyz52khny+X7OVVKgb4J6m9qS2ZbxEa7jXSZuXWO9FzEI8p867QiXUVvml/AHyG
	 WcZ32A+6L3J8gsjsmyplb/4kwdzgXjJBKq/kEDwGvPd7CJ4bQTvYoK040+WqjscZFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=MUobCAWs;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B298606A6B9;
	Thu, 31 Dec 2026 08:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B298606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=MUobCAWs
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 7B54F6000093;
	Thu, 31 Dec 2026 09:23:01 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fhy5tQLhuyEn; Thu, 31 Dec 2026 09:23:00 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 69255600008C;
	Thu, 31 Dec 2026 09:23:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 69255600008C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705380;
	bh=+rbG/aOmqvqYpDPA++ETDXkJfyTXM7hx6nF4ckeRXRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MUobCAWsCMr56zT1ZZg/YUNtONgzkoJAZX0b0dbdREgAoggn/azkFCLgMQ9hor+gF
	 soay2BYNDdzjM/s4q+IOrrDJ/4fPwXFkJzzs6Ltf6GsfhspFYtCj0g91RNPywRF6A/
	 FKxE8FV5L1noGi8+Ef+JkJ2Sp7LPBuGPibfNEvuAGag7ac7EBZwaYeZyCdwnXAwvlt
	 TfNfMrH7o3JMs6J19vBeFCBZuMi0fV2Ujb/StKRpoN7r1izuOM9YVZb9zl05IUizAn
	 U2CD8KOAecIdD58/DtmfU9LjzyqLmz5PreCtoOU5/GccI03tXd/LgEUNQKFi1GyuTS
	 cuosfe9Lr6yog==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id CAD0F18000B6;
	Thu, 31 Dec 2026 16:22:57 +0800 (+08)
From: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
To: andi.shyti@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	peda@lysator.liu.se,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Subject: [PATCH v6 1/2] dt-bindings: i2c: Add NXP PCA9641 I2C bus master arbiter
Date: Thu, 31 Dec 2026 13:52:52 +0530
Message-Id: <20261231082253.1969712-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231082253.1969712-1-shivprakash.gupta@nxp.com>
References: <20261231082253.1969712-1-shivprakash.gupta@nxp.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add device tree binding schema for the NXP PCA9641 2-to-1 I2C bus
master arbiter.

The PCA9641 arbitrates between two upstream I2C masters competing for a
single downstream slave bus using a lock/grant ownership model. The
binding describes the optional INT0/INT1 interrupt output, the shared
RESET and VDD pins, and the INT_IN interrupt input.

Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 120 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 126 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml b/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
new file mode 100644
index 000000000000..9b5c3a16e8b7
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nxp,pca9641.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP PCA9641 2-to-1 I2C bus master arbiter
+
+maintainers:
+  - Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
+
+description: |
+  The PCA9641 is a 2-to-1 I2C bus master arbiter that lets two upstream
+  masters share a single downstream slave bus. Each upstream port has its
+  own lock/grant control registers and active-low interrupt output (INT0
+  or INT1). The active-low interrupt input INT_IN can propagate a
+  downstream interrupt to either upstream port. RESET and VDD are shared
+  by both ports.
+
+properties:
+  compatible:
+    const: nxp,pca9641
+
+  reg:
+    maxItems: 1
+    description:
+      7-bit I2C slave address of the PCA9641 on the upstream bus. The address
+      is set by hardware pins AD0-AD3 at power-on or hardware reset.
+
+  interrupts:
+    maxItems: 1
+    description:
+      Active-low, open-drain interrupt output INT0 or INT1 corresponding
+      to the upstream master port. The output can signal bus arbitration,
+      mailbox events and the downstream INT_IN input.
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Active-low RESET input, shared by both upstream ports.
+
+  vdd-supply:
+    description: Supply for the shared VDD pin.
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 2
+    description:
+      The first cell is the interrupt input number (0 for INT_IN).
+      The second cell contains the standard interrupt trigger flags.
+
+  i2c-arb:
+    type: object
+    $ref: /schemas/i2c/i2c-controller.yaml
+    unevaluatedProperties: false
+    description:
+      I2C bus node representing the downstream slave bus controlled by the
+      PCA9641. Downstream slave devices are declared as child nodes here.
+
+required:
+  - compatible
+  - reg
+  - i2c-arb
+
+dependencies:
+  interrupt-controller: [interrupts]
+
+additionalProperties: false
+
+examples:
+  - |
+    /* No interrupt output connected */
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        i2c-arbiter@74 {
+            compatible = "nxp,pca9641";
+            reg = <0x74>;
+
+            i2c-arb {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                eeprom@50 {
+                    compatible = "atmel,24c32";
+                    reg = <0x50>;
+                };
+            };
+        };
+    };
+
+  - |
+    /* INT0 wired to SoC GPIO */
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        i2c-arbiter@70 {
+            compatible = "nxp,pca9641";
+            reg = <0x70>;
+            interrupt-parent = <&gpio1>;
+            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
+            interrupt-controller;
+            #interrupt-cells = <2>;
+
+            i2c-arb {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                temperature-sensor@48 {
+                    compatible = "national,lm75";
+                    reg = <0x48>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 7985b68b7ac0..58a872444701 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20562,6 +20562,12 @@ L:	linux-i3c@lists.infradead.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/nxp,p3h2840.yaml
 
+NXP PCA9641 I2C BUS MASTER ARBITER DRIVER
+M:	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
+L:	linux-i2c@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
+
 NXP PF5300/PF5301/PF5302 PMIC REGULATOR DEVICE DRIVER
 M:	Woodrow Douglass <wdouglass@carnegierobotics.com>
 S:	Maintained
-- 
2.34.1

