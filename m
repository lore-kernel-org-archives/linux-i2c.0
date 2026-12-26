Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323056;
	b=n8xmytRHrbIdbzRam0s3vV/0+mYuZXBCNjiujThWmBb/8k89NvZk9EjK724BZla8YJLI
	 PWStSrXHnj2HZaUdjwNlcdlP/ZfLFkSbFt/kXKCeFJzyzyHRNKEueIgRuAptmwnQj7AHY
	 zTLEzxoJ92Pkys7iP7MrRtTN4Ok8R7E35VLNAFSYndzfLkvxpQGtHNJeWMhnf0Ta+bK7d
	 xbjJdosDBExARwd4s57waV2R5Ex5hYpRwiaZfCaVN2K3ZcDQTNpNzQEWRMcI4VSepgWJ6
	 kqCuNuiBsBpWNdfjf0cW8iGymtBrqos9AOloaxg5exzpc4vqaQ0hO0w/qbU5/fGtIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323056;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6nl9hZFyUXrQWnjaVjrkjGdnpALI3BsoiiNsP8acZv8=;
	b=E6qgQlarGJ+AaAt+O5+kbi0j7c54/VS2kT1kd8lXTTBqPoHABuQUUYe6f0McWUPTNabo
	 rkYtXc7lR854eHlo4rXG8ZLcHadq31I828KqcilQk9OD+jLT4XQz3uIsTOuhjr4EdJboT
	 pKBJZhYQpAzEewx0sdlDQd6QJ4aXvfEHKMfZAfYvZvyjI15gRI3hGcfdXP6ErGL5M0JnI
	 fI2XjaYfscDM/QDZXgoF7pZm8cp7CiFlMhW2cD6lZxGzxbGFBPOihJgUt9M/XyY6HRkkE
	 81ostMg/iAY+vnuXmNZLInCV+vgBvYBgwRsBgQV1FavF3sYEE6+6KdKZz7IcFCA9qmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="j/4zcg54";
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979AC606A32E;
	Sat, 26 Dec 2026 22:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979AC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=j/4zcg54
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 4429D6000098;
	Sat, 26 Dec 2026 23:10:48 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H9f2MuUcatJ1; Sat, 26 Dec 2026 23:10:47 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 4CCDC600008D;
	Sat, 26 Dec 2026 23:10:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 4CCDC600008D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798323047;
	bh=6nl9hZFyUXrQWnjaVjrkjGdnpALI3BsoiiNsP8acZv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=j/4zcg54o3jzyxEk6zQR7+c5tlkvS3A1wT7RuXBYoSkK2ulJDPexa485SFcD04bBl
	 GY4hPPWN7iduiZ4K/bAId5WP8nQzmnvh1Q7sVQckYV1kwKs9pJ+hwFL0zoXz16hubm
	 Xp9mHnLes1/lV3OjcZS3DwNLPquE6Z87a0A4du6OhJ6MqB+Lc08E7sq9QpzEgsA9rO
	 Q7PQjP+wiWBqyLXpBUCmgOZhrDRbXrPIvc6OZrA5Jinx4ANWiL2nl4rF9mbls87PkK
	 5udcPwNpMn9yqcaHBP0ZDK9DT7NEXMKgUHWVCHHaEWZW91JqZ0Oh6HSeNb/bFL8qze
	 t4MtTBwOaQdRQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id BB6D118000B7;
	Sun, 27 Dec 2026 06:10:44 +0800 (+08)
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
Subject: [PATCH v5 1/2] dt-bindings: i2c: Add NXP PCA9641 I2C bus master arbiter
Date: Sun, 27 Dec 2026 03:40:37 +0530
Message-Id: <20261226221038.4069835-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226221038.4069835-1-shivprakash.gupta@nxp.com>
References: <20261226221038.4069835-1-shivprakash.gupta@nxp.com>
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
 .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml b/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
new file mode 100644
index 000000000000..586ce15db07d
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
@@ -0,0 +1,119 @@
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
+  interrupt-controller: ["#interrupt-cells", interrupts]
+  "#interrupt-cells": [interrupt-controller]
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
-- 
2.34.1

