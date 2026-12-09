Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802295;
	b=1Dioi0RBJ946Xpf5SsHD2qdD/wV/MrDqTQkBr8iuHh4fMUdfAkE6bgseMCPo/u+v/h+N
	 quIDAE/xC//a4YAHdGY/dg9XpHAQrZcoqlC1y2gWaqwIAQlkHTc91f+3nl81k7A5BWKbr
	 nEpzVxA7+YssswkzOOHVLezQoRNnQGRvoaJfR5Hp6uJ5Ks3CRYzMx+76SmbEnt8uNMOCm
	 7CyOnnzCSqUcNSYb9oZ2bBjj+3CCXJ4AXdaIW/gQtMcekMDapYotxUQILdWtvdexQS9AD
	 8EaabA46g+gPtaAQbGWhJDMBwcNxL9E6yVMSlb4bRTh+ryYMcnXSqjZc61S+cwDtg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=UWde/mhE88hspJbOw6dqDLcJEN7FbS98eLUTSJftNWcA6xC0ZpWl1HOn2JTLgqakia3a
	 zm0EQ+wuX6cEwYvbf7JGtsKsvuEBSAsDlsJlr0LvPlvVIeTZyuCI4kikE/vviRmnYEujb
	 IgtZnRgCvQviyPpKBG5VeuwFl6A8bUa/hmF3YPBgItD/xTfKTGxFR8AhGZan4h3pF5vOB
	 Ub1gtslDio5CUsQsaoj7vhrYAxdfB2jWC3UzNcnWrv+Rbu1lRCHZz232Hs11wRihRy5A2
	 J3qnY0nOEs17hL1vPyRhXBb2+Ema5rFZ8WBrPGfxwrHT/RWKi383RE7laYSQS+2As/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71E4606A330
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 07:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5751745ad.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 23:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802293; x=1797407093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SwOY7gDFmMJe1TSzjpmv1fnST3qg+SmkM++nlYHbEYGTH/1uB9BSWwskU41gylBwaB
         rQqGTReAaIdl9hGdeRbQwuVyN3HPh8GWt/XJqGrhqgTP9rg1hQuAHf6KH/6uI5DsXW82
         ewIiARPG0lQhHR1givXrR60E/yS+4MBK5H5E2WCc64kTGMSq4cv3hBRgks+wZv66G3V5
         99ANQupobeu3pBSCrsFBoCq8sX3PrKxiENd/qunRLZAbZVmyTxPOVCgAxyfiFpAw3V9m
         ZgQmiAuP+k/QweBwZZooWwiD3rxwzLUNJigrEoOKUJ+5Eq7BUIGn+s/djsHKsAq4cx7u
         Jz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802293; x=1797407093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=1MsHw0506JIL7eTGtyphGOGOTSeOaMcVtWbvxGhD7mjNApy5VmgTlEDZ0WWvo30M8L
         oGN2WquyFvnj+zrXBjoEycZ1jqOU6EuJsjoKydrdNNvgwC2/H+zOdeq8kkWNHOdSzbey
         WsJJSmu6BcWA2OEquEtAqxt1fcV0p5acj9Z5WxjZsX4FtbnWCIiWiYO5ZH21PYtjZJGZ
         /sMDvrvXdQEpt1G/J4Pk7UIfDMftQFOEQWfHaVBOErbOhCZ3rDxO4egb9Tp+QeEYZ42m
         b/unhNdNY4MJLrA6TQ0RvBx0dS5Bfc98Gj0sCHGdyK/O3aD1uJ7bdTaBSkdBWsK7fSMQ
         sNuQ==
X-Forwarded-Encrypted: i=1; AL+hErGwcxI/ylDgMr2NUa53HpRebkzqdat4wYUGJLdG6EGYx26ct/AE7cwoJug6I+QVKbhCgqacefgG584=@vger.kernel.org
X-Gm-Message-State: AB4q+uG258iQ46jB7obbUKZGNyb8LeC46VF8A7cW/aocpvOM4V2t+1gu
	UUnKzkWcNGD/6bnuBhp/DbT4mF9Rbx5p+NWXb8UdB3pgNIURY56BJPhT
X-Gm-Gg: AZFdTZfaWCMCA7Jj/glPPSeTv2ipiuEDyLNLDKLFnXOUZ8vGERelCVtMviyIY5Dk09D
	znE6xwvEj3zVSEpYvmkpaFxySVWcr+FoGONYXlvSm+IoPmxwlNyOZ1nKteqVf812SRvy2F8YRCe
	z6hAQLV/qrL72a2DS6DXMbYQy/HZ7SGlnm+IX3h9cDwIxcVT8uU/M8OvwJo/llfge8LwTsEP/ys
	aKYFR8pGSt9jLsoMJHlAClwmZQ77CgSR/jTMqyZ3l/kPdRBuaOzoejA28ow3spI4AsIAqYqUOPu
	ggLx1GxG4euDEW8zlzD82IKMYNvmHgeFAKeXOA7V42A2mgBddVWNte2SsXE56ZChjtHp1m6QSzV
	31AiUStcQLRqBrPs9YEacKnS52AG4sEXG86O7/NvCKJHO2YXijiCnXGZzA1QPBVF5oMWbTKBUeU
	IdOMJHsFzFxDrtbuopGbYctM5l8PiHmQraS1fmh3Sr85GEvf2vdoHLDSV3kUfBYj60cjNUIGKjG
	HQ/HS47o50w9ku94rA08eaHf9BMtaxQo2qJrXHPADt1MhadNQM+5gfwQdQcwo5w+Oinax6/3pCu
	4iaZ96Z3smANEyg4M74tOgOmxukZM6QoW3KliUnB7/3vp3fZGpH7OocZ+K9PaiPu1kVgUP12cPr
	+XGyWpRj9JiY=
X-Received: by 2002:a17:903:906:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f42c53ab42mr23777765ad.45.1796802293206;
        Tue, 08 Dec 2026 23:44:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:52 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v13 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:39 +0800
Message-Id: <20261209074441.2726458-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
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

Add device tree binding documentation for the I2C controller
found in the Nuvoton MA35D1 SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
new file mode 100644
index 000000000000..0713e1c1ecb8
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nuvoton,ma35d1-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 I2C Controller
+
+maintainers:
+  - Zi-Yu Chen <zychennvt@gmail.com>
+
+description:
+  The Nuvoton MA35D1 I2C controller supports controller and optional target mode.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Desired I2C bus clock frequency in Hz. The absence of this property
+      indicates the default frequency 100 kHz.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    i2c0: i2c@40800000 {
+      compatible = "nuvoton,ma35d1-i2c";
+      reg = <0x40800000 0x1000>;
+      interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&clk I2C0_GATE>;
+      clock-frequency = <100000>;
+      resets = <&sys MA35D1_RESET_I2C0>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+    };
-- 
2.34.1

