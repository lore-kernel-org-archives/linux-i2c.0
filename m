Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900491;
	b=Y69x18cf2mYMQOV/NIjyRO4KvRDy1On9GZ3H94s5cs5otXIekVRe/9gy3yDfQPIF6kEC
	 nH2youpzOd4DyCd9aUQOXTHkDfUsSQMUQRwsxesKE4F+w9z8lbwTv5hCg5vWT55wgLwer
	 /1PGaU89U4nHfd+UEu4NUPasSMg2LOUrqbzlngYO6mSZ3rZXM91MLKJq9WvkW+UApMHIe
	 cNNtxZobQFkCYnyJ+rym80wRBYQqsPOE4C3UjK+oERMVpdQXq4/m0RR8AFziwKo0fr6/u
	 pLpkNHob/be0BINpolYW4mkZI7Jp03o0ghwzXCNcNCmCYXJHMCP0f1A4cfFurgsAnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
	b=JJIyLf1M1RuQPZo9OY7ArTqxYeSeYpmMJKX/Lk6m3r2Hp4xArcl0orWrAZNalsIMKFb9
	 DudDu6z3vhgKPQa+Bqe6Tsh1kXOD7zE0FC/FCO/3+JbZ6uJQCPLGQzKJj4DYKTAGbQgY4
	 y3oruyDfH1m6lXCFbLHCpB8b0FtPThubTlwA8k+IOehZroMQSNEqCd5BgVF4912VpIWdI
	 AGMQvfJGqx/e1fEXseiGIHr3iSM8nmJP0ufZW6mSsF2iwSSaczC3bEQD0Q7bGC1hN21fZ
	 5CB+BVihHIpAE86vngQz5D4RDIr9wTZWxakNVchJ9NDJNvacZy/026whO3x5GIMHrnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B754606A32D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 11:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B754606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso673754eec.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 03:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900490; x=1797505290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=0X33sQEKweru5+6lcCwILIhbaqtZHNjaciutv1dr/S0y/9NqUJs7Yo6ToT7hM42c8T
         PiifE1W54GroycF67dr+mk0afAzjL9z3wa2uedMFq71XgNNyjE4AEvH8qKN/jVW/8Uzt
         3wb/c6WgvwA+vVGbqAbm52SqKUBdAa1bz3kD5KthyBEz/MnoJX5qsU7ICEiWHJj2/kB5
         4W1zaKv6EJnBkqRZ5qf2Mj3xtjppsdQZs4pzm7r66RwXE4fUryjCQLqcLcxroMg2bpky
         EZKDmZNXMFf4ZmjHI/Y8vbN0XiXEz8Wl/uEOzB+dOfM0gtOdTeqVYriM2O3gLnO4HgNe
         FFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900490; x=1797505290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=UqnrqnQuu4sqnSuDlPwhNNPipjEa5h8xsVr1YG7NduLgY/3AlyVKl1jDG/iB/uw5yw
         P6eS6kdlkslSz8u4S8WY3G6LpubbAX8ayyXbv/d2kFQihFSX4yUxLGTJAl/dZ2+nNIX8
         DU6nV0oFzrvKl7CedGpkpTA4W5h3QhLs73kwJMJI99axWV70G+Sa2lJ68w5jttDr8gLx
         7hg+J6gkSFOXZ8NPuEO3jYKi2n05gNatViqjK0UXkNd4XJfPPC2IFGWlt4JGlFmHhX76
         YZQOvNBmrJw6SP50qQL7CVCJx1OV0itpZ2vtU0DRFr0Y7dkDdbsKCarVegXoyurSciJq
         GyZA==
X-Gm-Message-State: AB4q+uHWkV3VUM6Yj8pq3wKzuxC7V0A/X2PNS7jKFTX1tE3AnndVqnxV
	RQOEw+OppUXPumgpJ4Ve3cZqpvwikIQOQuVMh2m0TtqhfkMSnTqi8lmP
X-Gm-Gg: AZFdTZcZzaxe2W0T4EKUostrkdSvpVB266pSHnS0rAztN8xlRth0Xfvg7pOcY9BIN9g
	2rDVLnmWX8zLq7Aib0BnTn0yNbBX+3SXRsAIHiAWKuGGGTzavr+H6XO4girLgbQ4CVHNh2NnSal
	zpY4U42fnH83hKnFqQ/d74u+WT767m16Yh8mZtG1loitwZ3Mu7WLM2GhI8AE+xpdShpNhwdDm0I
	9h7NIboVfTwNi87JHl8BgXkvX85wzlJzLAkk0kL1VvCH9FHhfjOUyxxxcHvPI/j1dTnvLbuhQMR
	vdvPDe+RE1EvmGnOKLA8UXEORfEvENB5LT75D0gd0nZ30V5oXhZRgAi6pyEypN+Rf/5YhEF8lYf
	v6l6+KECVRT2Fun4kyIgvJGUo/el+BeveAtJCyGCKPfTI+jS6T4X/sr9Xg0Vm/tl6v9vtcAiMtQ
	B/oQAbPoUU9flJ8I4W1DCzRu4an47hxXS5AR3srS7+z754TkhT31jKKBk1YZi+GiSfEtrfM+y8H
	qLuSF4lQL7rncp+YaG0ukvKrJz2aRtYo6bvxxJ5wEYxvqrxvLaITIghRx5HhtFKHy1RoyZ2AVcs
	AOqoX7f5d9F7f2cghtLPXd1SfYwqfvTquzWR
X-Received: by 2002:a05:693c:810b:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389bc3b2b03mr5568744eec.36.1796900489953;
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm19567266eec.12.2026.12.10.03.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v3] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:31:04 +0530
Message-ID: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Convert the Nokia CBUS GPIO controller bindings from legacy text
format to modern dt-schema (YAML).

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
Changes in v3:
- drop linux reference from description.
- use GPIO_ACTIVE_HIGH instead of raw 0 in example
- Link to v2: https://lore.kernel.org/linux-devicetree/20261210103020.539494-1-ankitkhushwaha.linux@gmail.com

Changes in v2:
- fix GPIO specifier descriptions.
- correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 54 +++++++++++++++++++
 2 files changed, 54 insertions(+), 27 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
deleted file mode 100644
index c143948b2a37..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
+++ /dev/null
@@ -1,27 +0,0 @@
-Device tree bindings for i2c-cbus-gpio driver
-
-Required properties:
-	- compatible = "i2c-cbus-gpio";
-	- gpios: clk, dat, sel
-	- #address-cells = <1>;
-	- #size-cells = <0>;
-
-Optional properties:
-	- child nodes conforming to i2c bus binding
-
-Example:
-
-i2c@0 {
-	compatible = "i2c-cbus-gpio";
-	gpios = <&gpio 66 0 /* clk */
-		 &gpio 65 0 /* dat */
-		 &gpio 64 0 /* sel */
-		>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	retu: retu@1 {
-		compatible = "nokia,retu";
-		reg = <0x1>;
-	};
-};
diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
new file mode 100644
index 000000000000..7f1882f774ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/i2c-cbus-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nokia CBUS GPIO controller
+
+maintainers:
+  - Aaro Koskinen <aaro.koskinen@iki.fi>
+  - Andi Shyti <andi.shyti@kernel.org>
+
+description:
+  Nokia CBUS is a serial bus used in Nokia Internet Tablets to communicate
+  with peripheral devices such as the Retu and Tahvo ASICs.
+
+  This binding describes the GPIO-based CBUS controller, which uses
+  three GPIO lines for clock (CLK), data (DAT), and select (SEL) signals.
+  The controller is exposed through the I2C protocol.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: i2c-cbus-gpio
+
+  gpios:
+    items:
+      - description: Clock (CLK) GPIO
+      - description: Data (DAT) GPIO
+      - description: Select (SEL) GPIO
+
+required:
+  - compatible
+  - gpios
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 GPIO_ACTIVE_HIGH>, /* clk */
+                <&gpio 65 GPIO_ACTIVE_HIGH>, /* dat */
+                <&gpio 64 GPIO_ACTIVE_HIGH>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

