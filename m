Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009052;
	b=g39ChOrFiQ5Sb2eQgz7+2dD0G/g21dWDGA/yJaY+dvwSP+VfYIIxphaob4tXsupJVuD7
	 47FIs34XHNUaTxUWBBMeyKiAuv085xF9gacc95vUf0HZGZkjlT0TKcaApCfyqtHlpKJSI
	 1hXGiJXQlEMKejgJmcswjZXpg/tdPyxUT0JAPHHnOpzcuD9ADVngaxzp/Cx8VFtm5hqQ6
	 8chwkXtT/tvwFMrSx6nSuC/uhq69K1NO+f/8K2tVxRfH5tCv1yfEL40Ux7oAhXtrqvDiw
	 TOcToNx1NMWY0acaru3E+4ootBurZ0PZvBhkOzMwD5hma31BX9ytLLYmmJus1eWFvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=UYQwrO4osDDqq4RxEixKFYBBHkDCn9EhE6F14bnL1gVq4mHretuuBZk3fCB4SBtazaEX
	 URADxTFHPHqKS+wlT6Gs35vb5SnMOajJYLVyv3G8dhoKsEcxqIMMd8RbkCm9G+vWFm/BX
	 6KaZmJ93Tc8WK+etywClOCxr1VUL4A6WJYKAVycA6CYTLgzegef3jg0gXOdd8p40F8JBR
	 yLBpPv8Qp7PmDcCyAYYgQb+axuXur9Esgl3nHnJV/fWJuBJJU8cu7mTfLmrkdRvu7degY
	 UcBd5BAz3AM7zs56WWzh0DlX1z9ikQowHB9ibfe1VWrrexpecZh7SaRAVGsCWqM5siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CF2606A32E
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 03:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CF2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso3780827a12.0
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 19:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009051; x=1796613851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SpFm+TUagjwa4Ql1KYl8Vx7af8A3XP3wSK0DJFyT7DD5iJ7yDdW3MyzTFSTe719YZn
         Uj1B/tVWNuin4OE4F7b4WJN0NYV6sv/GikIM/3DeSUSI+tDGj96tzB3BS7+pJSe7utYh
         cSzzENz2yKfAX1U29otEZm9gpYi5CMgNHhVydUem+P02uD8Psu7I5hGE6wJ8TdfVb/Z6
         rM0QgmVTD0LLjUUozf2EWS8qt6bmS0sXd4EqBNz+Hzz3rL1n7PyAGwnLmJDskAlt2j7v
         HlkhCYkpP6uWJhyOooFD4fN3IfAYlG7dAr2YiClxZXrZD60qj3EuPRiNNZIEy4J1Vk/b
         lKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009051; x=1796613851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=ku4BlIGD0eJgKfJRhU/UP/CRFv4mZP7F7qwKZCUYtn3hUry98zVptal1X0Nu+g7Juc
         FkFQXGuhXdy0yRWNqpvtX3w1sAkeaZMpJT8xTiTpbFULmcGfxqjtb+VRuKat8+8jQBQG
         oL7uLyhRbzL0XJ4OwkjkHTjgTbI/saOhr4MwSZ2XSqCLoanT/hyF4NjjPe8AJMabk6wf
         xqNansaGodot0uLxeJK09Pz6d9CzTIfspzS2Uz2VRxpqBZWkW/iCYFhfAhp83Q87Lh1C
         d2fbOYAmgoxndQkekhF2UxNQr7JtkEmiAoQQ9H5fZm5mRVhcKI8A2EFw5W+NQS8g/Hfk
         5TpA==
X-Forwarded-Encrypted: i=1; AL+hErFG0Cq29BSbA2kCVSmE+A7rlBMO4XoX9hj6/dWXvnmTMl4xRDb4PC75M422AoOmEiVWOAoUKuW/7FI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y5Hmz+q3hiyxitqg/lXUP8pSCA6VaOhGn/vwsS1FltOM+JtrU
	RpMZlNQMKWDi4WC2SuqgjfknZjF2j8VKTMkeLRKOS/IF6AVP5aV8Opy0
X-Gm-Gg: AZFdTZd7xnU4dmhS2/Tup2hM/OZXoGgqVleN5SIWFEWY/2iLnnbunRrcr7AV0nITsRs
	DTqj79xp5bSJ+kwVo3guMkyS5v1xtVoUbVUMnxQz/ofSS+AJv3rfGGf1zevrOxu2QUlOGg585S3
	wvr8LhgNv1PcneER+432Ep4lAKoHyweVl5eTJIueRLIufYTP44Eqd8UilcEI7TVq0gPxAQaq66U
	CiB/UWaULxQYW31CpwzBLEMqJ7RuF/3Knmw1EbI8JPxDc8X6WagJ6KWV6C5tHvfIgWj7lbc0/Qz
	pVESZZmUz7ReKXgHN0iCRsGSD64CSDi1KSP6B6hH1Hq9EwKoIlytktcFErPBPunih6OBTbgvKk3
	773DRHxFHqrmZwyB3pwBYaC1681PezI73YDaFVSWyzmrP4kbr901uizfvxZTAONiT+TibXXF5mY
	IbXgHPLEB8P0QQonG55fRsjjFKFR6Gus+m0ZafcRnuQfRHlZ/V7AvJ0FvhxYDahbd+x2SSM5ZFu
	Ez81Y4ad/0+UbiQoXhJp2SFnlwaSPAaWz0+2PuPE9jS29LjBJ11cWRrTdqsnHSS0jQNLEL2taJ7
	ZAYTJWHsTNTjCBMLZYvwySrM7h263Yli6fE0Igr1YHC6l80gH5O6XPqU20h4DAm6UXnrhUmGE0Y
	oPWc87Kgh0qM=
X-Received: by 2002:a17:90b:4a48:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b41c7b60b5mr29738962a91.6.1796009051375;
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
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
Subject: [PATCH RESEND v12 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:44 +0800
Message-Id: <20261130032346.1720769-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

