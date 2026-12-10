Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889809;
	b=Ewus1eiAwJKhAk10p6WsINq5DDSsxgKWYy8FxQN/tM2gYJoAm/JUVs1+vxirNcIrUOHY
	 M0wsTlIibc5l+FXHBy8slraQkS8iX8Or2BmqVpa17eUFaYlzbfIBTuFMT5CUhCrQSQ3vb
	 DbMM8tTaZgji1f6SoL6Qt24ViAJJNMSgAgooFj8PPnVWOKv8qKVaIkxygNT2tWVwGAIgz
	 vsocprAncQHkmKg9NDiPS+9i/u3PHRFN3+BEb4SwL7BYdfWlUby+Soth/4u7v66ulo1OT
	 hB+BL+k9hYJvG8EO7oOLi/wNC62Gc6WSJqAByonZTagba6Sbv/UotX0dbWdiBxmOR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
	b=h1lGgZvWlJF5MLDldWbcQTu7C7JreOOKEmUinqjg3f6t+rGuqq5NApfT/SubzZwzU7FO
	 Cmeygq0uCoINpvvZEcUF9Wejp3VUI7ONYkEpuLnDvtKMUUfJ7NxpHqasgFw5E6HvrkKRZ
	 OaZU5/xfiNNuze90RSFybugU5sZAD3qH6ylG74JLRow2MdydceYu+TRQCycXaLZdwSN5u
	 3Q2H+iZ3q90rmJiFE2v8RVg96T2hXvUjy+HaAIAc3kVVcB+4o87ZU5jPhXjxbqnzwYcsr
	 fAkTq8Cz0M1NHY2m/rbKnBLTGY2gf6NPYY2Fo947VJ0zK0PuoyAPBqtCUB+x94mxb4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnS6AivK;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9416F606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 08:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9416F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnS6AivK
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso443446eec.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 00:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889807; x=1797494607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
        b=GnS6AivKeTX3au1CAiN0vtI1InWITwDdMxoPca0IifgPEmVRmFAFb1MdPAV/RmwN/a
         gmhBfOrvFfQsjyhhxLb0F4aRZHIUTCtt+PYvJDXZ2AAguACAJEv9zTOFXAR7GZHAnTsG
         juS4+33xQgHgdBnOdBAKhmlN5VdfKdSRPENzekUsGUjMVuybTCGzUKWK/MtXbDdab45D
         uLF4voVQFFz6Pgy9cGR9WxpbZYaZKAsFdo8hAi6fN1ofzACOqTlUcpIwls3wPQu00JK/
         1wsjRb/V9xOo5i8lIy+/u7yCu2kNRPQnTyWupLN9DfmEBJTLQw+zCDDWGghDf/iFI7ek
         s2Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889807; x=1797494607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
        b=FEbgtKfMrjxAx7NHFTSNPHk4N+2FnQVaa1G6ILPdxQjVyT7FcCA75/vz8W8s4fC638
         0zMKKX4xhEy6pN5QiPNXBEjdANuFKE/Vv8ztZTd0igwKbNwpcSn1fkvhYUwW7M4VDx6H
         sJcehTKe89Xr/k8XeOt2eSPDswqauEvoVw46rLi3661MD4qlecbM3CXQcnOCLXQIH+Lr
         +oVHFq+1k3YybqdXnOS0ljLNSWzwAXQs6/d0sUhuXczohJAU4Jc02BUq3SfNkQx5R3qF
         8Ovpr5qDPdfIfaVIin1768hR8ftNLVrenhs62E8QCV9trezSHp/yKFxwgIblzJ8UzaBd
         yuOg==
X-Gm-Message-State: AB4q+uEegzt6yWqc6e//O+WKRuOJCmTGqwW7omG9U1Kgl2c2DYYU0b1h
	syBwY/qsAwlGp/aaBHBpBXgQs8ElmUQsEFmwRHJ3s4avPf9sQMG556lSNRbvCHOw
X-Gm-Gg: AZFdTZe9TiVPeM9MmbFuFzvEaBzJaqLAQR3v2x4Odm5SF7OM4TsTU8qJKqqDvP9u588
	XIKOUImoq1jpvvjc47x9dH39NOf1BtuCzwArrQmeliPGFgblc698IraT1p0S0YDcNYA2gRAHOtA
	KeXWxbUWCSS4R10hyyINeVvgwxebumrWjeIsR5l7ETli6BeFAg1MZLu4yhKPkGsgsBj5TP2UMb4
	2Fntbq6fOvYD/HwZ4WOszJG359lhs26gVv3JK7P+nYSJmWGIvrC8qUjee6epfRnUxRQRdBO8pb6
	nS7eNvfXyWcodrD8TUQ6LACTdObJEMBD9vrZ0xctki5PfIkfwwHgfku5FP6NMfKBJSiAAHQtIqv
	/G/q7AHYv4RQXFL7+uPRIIDBb34esgcba50UEgPQ1OU3J+pY4kRjo4ambX6t/ZcgXw8GldOB19E
	26atnUY1ITn7/ra+1GBvGlQ0+08coH/xBj9s2wqeT0DPTjR0rdL3e3yEv4MLjmK6hjV29KHc3Hd
	76OL07YK1EWMCV464koxAxgwTv2ZbO2Bv2TJMC7cTgo/pXI13lWXeFGpZ/6G+bYpXf0OBY+rk0Y
	cTs3XPSdWBPHtR6vOZttwBryLxkkdpmqb39p
X-Received: by 2002:a05:7300:1c1a:b0:387:474a:c46c with SMTP id 5a478bee46e88-389bc32a70emr4995054eec.12.1796889807330;
        Thu, 10 Dec 2026 00:03:27 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm17651748eec.12.2026.12.10.00.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:03:26 -0800 (PST)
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
Subject: [PATCH] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 13:32:56 +0530
Message-ID: <20261210080256.479846-1-ankitkhushwaha.linux@gmail.com>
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
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 51 +++++++++++++++++++
 2 files changed, 51 insertions(+), 27 deletions(-)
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
index 000000000000..b73acebe517d
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,51 @@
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
+  The controller is exposed through the Linux I2C subsystem.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: i2c-cbus-gpio
+
+  gpios:
+    minItems: 3
+    maxItems: 3
+    description: GPIOs for CLK, DAT and SEL signals, in that order.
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
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 0 /* clk */
+                 &gpio 65 0 /* dat */
+                 &gpio 64 0 /* sel */>;
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
-- 
2.56.0

