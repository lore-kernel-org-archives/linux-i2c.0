Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087614;
	b=A3C8TRxVdKRZsg8xDFvKapQYQWLnFy1MQOzOKc8Fcz5R0Y7JtBvsZqqo1Y4HdFXq7/5x
	 OMoiLV0FrVb5LDq8BiCaOVa0j/BLGzc8DUfudxF+vXla4AZEFpIfPEwCVIzkkTSBL3LlI
	 Pq1wNprVKqP2p9mo05pcYkepDS7zzmjDCfcjpAlNXKom5DKUnBa8+ZtTr6tp3drKIARcP
	 7KhlQOE2VfJs0pYsS+qB0zWoiJIsg+HU6rAZJpQ7vBVvBiTt4yuY8iVGWTXpVwUCaPM4n
	 2rv7nKStWjFMSHaIUer/+dNfnkfqvoH1wa7h93umC8Zdb4Eb/nQDEKLehG0bB1kjhdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
	b=NZv41Pf/KI7NtoN6P5BiFyobnFUFX7hSWcDdlsB+RNbi57qbMjwkkhzURx4tmABDEOrW
	 BFK+DFz+YXnX96QqkBAmkV9DMy/VVq63/nln6dw4HkX9eMhjeRPRCyuicx54qcGYCw63t
	 O/tq/6NFp4LZWzRiAazibYibSOp3yAdT/GbggodBZGfN5QhYEzk88mXmAIbvqPW3B+LQU
	 O2XVc6XbHLl+7q+PfMM1ElywIwRcjW3OUoaa+CkX7W8PEtBJR9EMyuPvyA6gTiKsAEbn3
	 4VAs3GDNPD02gVbvSBSMwesdAaXyLll7ecAQpW0dAVg1ASflhakz5l6QHHMBxhGTkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D035606A339
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 04:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D035606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so903162eec.0
        for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 20:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087613; x=1798692413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=FMdQyLRjoIR4/Z6/6swRWXZ7gdU8j0U2WWh3bNsi1pnd2CTIVr2dHWQ8v4gJlMS2Ji
         eY/Bld7HHIaQ4FxTZzMW4VDU+V8TpHhBvyu8Mo25G3RAwK/vZ+5N4ps25vYfGFsAR93R
         wyOQgIEnddHTyIkqALd3P4GrtbBbMTXh0WyI3jIpt8G618+04ZPbKB4HVx9b4+Be3VM5
         tkPpGYbKcR+ryHE/rXUQI4nBGDzGk+ClCnHS7SnCqNXeoM1jj40mnQQrklPfE0D0ga4B
         z5J/X3UhHQ7LW2EkO5bezmhaeINs+imZcaY2KxIzCUYJ2/GukaAROzlffMIsb7hWf8+Z
         txRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087613; x=1798692413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=XLoyFg8pGocNmlgR86QkQSXtTfSwhMKiv+mPLdzWGxGASRf7EyPt6pPBekHn8kGo7X
         dZ4XEIDA1dxK9PEHyzr8/9tOwMhoVtYufgFNpHVevJKm2cCYYu6+9/lsjam3336ITaWp
         x930RKsQ8ZztgCCR8obOzncirgQkBMIJp7lNukHVNfM0hAetigx8xTiUo0FXdxN67eUt
         +V7yQJ1wVtpOtXXRwCoER0ORLF5a+2Ff6CW/ssDu134tjqDcyOMBvgRcFB83cE5lcn5X
         SRdQko1rOa5BJPyynxhgOwTOP+in92Mu3ePlIjEWDGRPRiVWxVpA79GCXVo3JZPIj5ss
         TSZA==
X-Gm-Message-State: AB4q+uHR8JZZraAXwBUYsjjLIPXzVw+ADZb0V5yPwgT9K/BKNDvScytC
	DFL7pUy2N9ehlGbZjy5qZCK/vvGjV0zova/0T7V3UVtRpLaqLcG1BvxV
X-Gm-Gg: AZFdTZePx3A/Ds0ApzVewaXmGa7G6Ynd+PF5lhO2N2JlceNvE1DMC6WJQrO9GAjY6Hr
	wFGYjBSJpU66rfyG5SHS8RE/q+JfTcSw8k4W7M9tjKD889mS6W0duE8m6rYO2ESKLXyM6eVdHW5
	8vyRV0BYSgchYw4+Twg6yhWzBzDQA1NI9E16ELa9cLqMjxFV87qIT1N/Lue+TVwEyYmtAVVZdcu
	hWocGB/PvcGxNHbHqZ/Cl8FZfV5mJvWKIVaZzbfnIcGlrVWwc4VBcmfvjh2ps2KesFKZzFjIKFv
	7hysQ8C542RaWgjKtwOkeU2l76a12HvxXokdB3ch+gE5vOXM9pEFI3ZkUcWUUzFJOaRruD+ni0l
	U95BXAb2so54HvGtP5ZYF3/RUGp9f7wUE9H/6giXuJ2lJVI7mobhab2qfwY/UID5kUbwI9rfPS3
	x7oV8ikH0Y7p1c14O6p+atEY8r68F28h2u9ImEwF9Mv/JDIraAPWEXDEODwns81E53HmhenvKxz
	5DDHDjuJErHlHm+AXLMflI7QcTay46tkHPYVuBoW6cBTyTF9lemUUnFCQ5slKxNqSlGh/kRPErO
	JwO3kGLQFam7nLIcrgDJcPmIOy8KtdwdwRTME9/UQp2Z1esHrDX4AeFPSQ==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr10009134eec.8.1798087613161;
        Wed, 23 Dec 2026 20:46:53 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm22867004eec.15.2026.12.23.20.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:46:52 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rahul Bedarkar <rahulbedarkar89@gmail.com>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Date: Thu, 24 Dec 2026 10:16:34 +0530
Message-ID: <20261224044634.40757-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Convert the IMG Serial Control Bus (SCB) I2C controller bindings
from legacy text format to dt-schema (YAML).

The clock-frequency property was listed as required in the text
binding, but the driver(i2c-img-scb.c) treats it as optional and
sets to default bitrate when it is absent, so it is not
marked as required in the schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
Changes in v2:
- update property order in properties, required and example node
- add Rahul Bedarkar as maintainer (maintains Pistachio DTS, which uses this binding)
- Link to v1: https://lore.kernel.org/all/20261211122116.279507-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-img-scb.txt   | 26 --------
 .../devicetree/bindings/i2c/img,scb-i2c.yaml  | 60 +++++++++++++++++++
 2 files changed, 60 insertions(+), 26 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt b/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
deleted file mode 100644
index b6461602dca5..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
+++ /dev/null
@@ -1,26 +0,0 @@
-IMG Serial Control Bus (SCB) I2C Controller
-
-Required Properties:
-- compatible: "img,scb-i2c"
-- reg: Physical base address and length of controller registers
-- interrupts: Interrupt number used by the controller
-- clocks : Should contain a clock specifier for each entry in clock-names
-- clock-names : Should contain the following entries:
-                "scb", for the SCB core clock.
-                "sys", for the system clock.
-- clock-frequency: The I2C bus frequency in Hz
-- #address-cells: Should be <1>
-- #size-cells: Should be <0>
-
-Example:
-
-i2c@18100000 {
-	compatible = "img,scb-i2c";
-	reg = <0x18100000 0x200>;
-	interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
-	clocks = <&i2c0_clk>, <&system_clk>;
-	clock-names = "scb", "sys";
-	clock-frequency = <400000>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-};
diff --git a/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
new file mode 100644
index 000000000000..457c5cf0dacf
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/img,scb-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IMG Serial Control Bus (SCB) I2C Controller
+
+maintainers:
+  - Rahul Bedarkar <rahulbedarkar89@gmail.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: img,scb-i2c
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SCB core clock
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: scb
+      - const: sys
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/mips-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c@18100000 {
+        compatible = "img,scb-i2c";
+        reg = <0x18100000 0x200>;
+        clocks = <&i2c0_clk>, <&system_clk>;
+        clock-names = "scb", "sys";
+        clock-frequency = <400000>;
+        interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.1

