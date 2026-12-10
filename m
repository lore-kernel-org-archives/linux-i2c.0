Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898637;
	b=NOH1YUCJ51CCQGXI7iqOyqO8LNBvEay0Hj7MqYv3pLNSLYkNhmNjyHtN8/2QngqfVGbU
	 LJ1tx6OpvvN773NKfAgsya9UQImn7v3XFEkICmnvuwV/4e9Mxwl0ca7SnYb0ADkNzU0ko
	 tu23CiwwKIxX8x5shuZH/zVOL4IzOcjojuq6rYLJo2f+caNcmEA3mDLIiBAq4H+Ai2Gk3
	 85JQwaNPjURaSnVaeEzjeCszm9QTYz30CoNYYTsAJKz3y0HS82UJXnwuBe4D7Sx4XECWv
	 LUSO6hFmCt6cNWcOo9sl/gQvwYpySDTLE2Ma59odvJZa268TQvzcBPk8n3xUVpz54Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
	b=5rMDjx8xXzIaPa0ArUkBDiNZhjWRz8FRdwH1HqSLjb5J4pFR43kPPfkUHjh3bfqlUHe3
	 W+ajKY8hO3Ckt/F13qI67/mHrvYgNbqoJ2V/qjZOfYEK/SSdlHS2zEdnpNtW3cCJW8n0s
	 NVHrsy2sZMTHR9vKBVR8Jge2BDPGzplK5oEZe8JRqCLdIrBvaD4jgEXagYOL/vkUMDt9N
	 4NXl3789TUbfpNav5DK+DpvoYfQBkBV89lDczMAHWiGQ/TtVu3g9vuQnqIZKQs57Q6lTA
	 pi2oq4Kw3L5SN9Cmdi0rBS6jeWpipJ9FBLBYSqirPDNKfLBfUBAuXkVSj7j0PXoc7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80418606A331
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 10:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80418606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso334188eec.1
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 02:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898636; x=1797503436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=M8JtYeUsf1aAN9kHLShjWb4HCNHzFx26+jzjdE5BkXM/tQgQN+u+VBxok0WA/wYYmJ
         03BA0iWDcDV8reevwY4rKxRsOR0rJG3WucIWBQjtlsPPGvyA1S4Q7ihyinbB6obH660p
         YfA/YwA0vukOKnBkg1Gzb6/+kpqx6vmwfF34kaS1vlq2tCLGZd7ruaqeRnrPZtrakG2Y
         uuphcdJLRFxNpyJ2TYxYS8IqG0Gixbvy6y/GAD/dcsqTFlT92NTnanHA+N/KVvLxrp67
         dV1MB/fIH5IuMe1hxDT+AEqu7XlQc2TF0YeKofzvFYOWN556Yz0HY9/v1oVoxAJuLeuX
         gGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898636; x=1797503436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=1LKrbu8tJhFavNSj1cWtRtLuqee2s6JTtS9McGKArZFYBcZEW40wM75SJybAkKy6G7
         c2l8WvUSnd3azN2zGGLfQnanOoDMh3y2lIgWyEpVpuimYrPmBvZ3K7VxYEVyjutKnScd
         y56UkCI/DxkME9Yx8nu4xVFVIhtMlsfVBl0/XRAbwg9YBJs+uPpNUSU+CkNNuBGXctWL
         ZJH5J5f3rjtS84fdx//MZH/7w3klmhpO3c6TB/wsFPz+kOvdj71d/REioBkTukhJWWDd
         jHmG9gqWIm/aUJGFPWPHxpwPxpXciTKJS5Ktu3mS7M3Rwrd2abNhZodXeZv/DMb+hgqJ
         ayuw==
X-Gm-Message-State: APuU4Z8hjU4PVWm2GNGU7ZtnilH5TqiGoSJ0GdPaod9FE6O5p+j23gKp
	zeQADZ43BQEo8hL3hswxzEtQv8VdUIfRiqFrVLEBQvb/9fcW/BTHa8zBeBo+9SfV
X-Gm-Gg: AZFdTZflQdRgnnUdGK77BOJU1dVjRcRHWASJMtvNj//NbYTbHwOfQWFNqwwzGi0Kaw+
	IPooOpJpcHanpN5SKyAzlVNReFOXE2Us8t/RBU1rP0kTTvicyDo6MEEQl3CZBU4VspNwTQVaFIy
	2Xn5R/o/fj2EV64h96LmJEUdcdx8gFMenf24mXY62I3wwIyLWHRNguoIR0iyWPdVwqubKNx6jZ2
	7DyfAO2YivF56lgNrGgjP589MNOI6uQVdxG9n7T/GYLkDnPhBdHvjnXY83Msm89TFLH7AOZQBOD
	eo8tMe9BRjfP+FYA671q+CHj7FknVpAiEL5AhZb3pZc7lxM+FmV8njk5OPjZkn8ISDo8lIEPvtg
	gc3uwrlEgPob8r1zA9wOuBZlP9sRLQhPnxs0wR+JKpKkIkrPDkNLSnBl8uUiQoUf1o0ZaYOv8DT
	lDFBn3awA01G2dv3/YUYI1KPDkJiyU/eafz1sO3iDcYF2jnuPuruKxPH1D97mv8GgyIYL4digTn
	GDvfqb4dvM9kMmtpFH3E2e8krYWwhNPesReF7lkUvNk6TlpgVniwo4LdEwnI8lmp4fct+Lckep0
	lfexJuJBWr/mT61kADU8MBkME9KcxpDppMYx
X-Received: by 2002:a05:7301:1885:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389bc393320mr5478802eec.28.1796898636265;
        Thu, 10 Dec 2026 02:30:36 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm17997021eec.1.2026.12.10.02.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:35 -0800 (PST)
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
Subject: [PATCH v2] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:00:20 +0530
Message-ID: <20261210103020.539494-1-ankitkhushwaha.linux@gmail.com>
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
Changes in v2:
- Fix GPIO specifier descriptions.
- Correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 52 +++++++++++++++++++
 2 files changed, 52 insertions(+), 27 deletions(-)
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
index 000000000000..47fd2f872419
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,52 @@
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
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 0>, /* clk */
+                <&gpio 65 0>, /* dat */
+                <&gpio 64 0>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

