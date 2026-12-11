Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959426;
	b=dtvLPatvUjBpoNje5UZu+Cb4REiwEUGKo9YJpkRQ6bwD+vl4JoFGzqdhIUsrgG1WlfKn
	 jA84YWlOP+sfmyVVinaIDiHah8ALi1+yXWbPxSS1UifUYZNwGHylfoK4oOZzSGA+U8Pv2
	 9TBLczKiFIgl0miHpxlUSUc4q8hclvv0YqlDY0Xh7mD/BnwjtD/NTh8ktdrmWmbJPicdT
	 BFzJz1rVMYro0AV/q9Vwgdt8eL9mpAfxbgI0GIHinDaLzprF5w8lVs2CRGIKrNlg6EP7Z
	 6TpJxubgASZVYy5qheWW2pVk5vEzhJ7yG/8HsJT50zdbzSQ48z2ITq5TUC0ENlP/wFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959426;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zhqVKW78IsVSo/xxxITMweMjOylvGKZBxUx2VVamPk0=;
	b=jziutcGOpdaVyx9wei9GKJE1GR1OT7tGbY3i73VKGF0oe+0KIRw8Urfu85aaCOwBvfdA
	 fOeaxCJ/zRVob1OdvTNGQHwGEmu8JS8q6A0toNJwKFcWdHfEOsMWJvS0WjT+oe6E05Y0I
	 EFs4CMzshpLNA252LdMk8fNUiyNLtZaR7QRceBOz5h6DaWhd9IctxLAiFtidw8UNoedH4
	 EsDVnbOccyYGrkGpiiJT6BE0HMxV+nAxfqGs/huG/agzgduxRStKUT/xERu1Pi6H80m5Z
	 E5IfyQ2UhaJuQiDuvp/a992TyDiUIaiEwNEHmO6wrPOG75w6Li0CUXXPZ/iKQqYHh7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAHq1+b1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF6C606A31A;
	Fri, 11 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAHq1+b1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796959425;
	b=2PUlLARqzvj4LajyebOutbVkbEMwgpPSd4vWxMufvxUkSWZ8LiS6Xc/9M0gLQVx8jgCC
	 nTPt7692gCWym+lENTSe3kkDnwWMSsFLqngtuBkS57M29XiVkkv1Muq+n40QjsZKnbEXo
	 vMlCSgvswBjQNGnfHmOv5PngXq/XeY+buHV6nP43B8dOOxSK7xoqo4qkJ33JPqK/B0OsZ
	 SJCIzRLtg0AM6qL7xBD9r7CKYHEUcXt0BZsgyDFdICSpvccNAoWCi+drdskPZmB+11tiE
	 00Wak+EnlK0uS6Gj+kI8OeLoOEnG3e2GvSWyZ+W0yom/RRNeTw0s9/AXKpjVNRaTOCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796959425;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zhqVKW78IsVSo/xxxITMweMjOylvGKZBxUx2VVamPk0=;
	b=yWsejbbMcBIjmuwPBxMLCtV+5oZMig1Pa3iTE2IYXvshi43KKrofNu1EBTl0VhX0t2uH
	 eEhMJyE8CWfNSBhi0mtACd06ezc5DlZu/XI5fmFskvL3/tQOvVhEScXGBAjr9CUAEtVk2
	 4bYm+9yv0zuUzoCudEttp9wUWpz8WuHW2W15U8gCZj04Z47kPhCKmHbzSiQcxinzEkSfM
	 omRXmBZXlxw7IfuJl0+3T8eWX9x23t5mYCmZNAbRGzsxK6J+hjnLA5c9J5SkUB8afCQsa
	 6PiMW1Ad/3fg1v3KJmh+BJWhWR5rtmhUBzLtn2Ookn2+6ksx46V9ED/e1YBlqDG0RJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24C6D1F0093B;
	Fri, 11 Dec 2026 03:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959425;
	bh=zhqVKW78IsVSo/xxxITMweMjOylvGKZBxUx2VVamPk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BAHq1+b1Obkv/p1okenag0If7/Qpf4ycvgqTEAe47K8K6bqWdqQUrbLV0nT1lPCdC
	 9nnao0gwgzWvj3UQld/m9p9PQof442jnSaMpnnyxnU6BOqbO/beG+1FUEnETVs9Odp
	 /Nj1QsjjMK3JSFf5KiJ2kK2sMY2eFOm96En2XV8ZmK6vQo8ehJ+fmXqPQUmvSYeA9H
	 S7A9tmRwAOWbtbxXghwrrT4ofdxCaAymRN0VTK8XV751nKj7+/Au+tA/BxaXGRojsv
	 0XcnGTTIp5Nzyiz3PYYjAeNsFjGxlxz8hPlDLEi5hoCsAyL6rZ1racv1nBJDD14JZ+
	 jA4OuHrID6Qpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D49D52477;
	Fri, 11 Dec 2026 03:23:44 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Fri, 11 Dec 2026 03:23:31 +0000
Subject: [PATCH v14 1/2] dt-bindings: i2c: add Amlogic A9 I2C controller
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
Message-Id: <20261211-a9-i2c-v14-1-bcb1047581a3@amlogic.com>
References: <20261211-a9-i2c-v14-0-bcb1047581a3@amlogic.com>
In-Reply-To: <20261211-a9-i2c-v14-0-bcb1047581a3@amlogic.com>
To: Junyi Zhao <junyi.zhao@amlogic.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Xianwei Zhao <xianwei.zhaol@amlogic.com>
Cc: Junyi Zhao <junyi.zhaol@amlogic.com>, 
 Markus Elfring <Markus.Elfring@web.de>, linux-i2c@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796959422; l=1771;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=esNib6Pd+qDIMo/qiM5L3Tv0lFF6FFp/SPxb1xx3C/8=;
 b=9XKJxngv2DOzB5zWNVilWo9MkiRMMjrDMBnot8W4T3K0/sPH17Wnog8aPrmpSTSig4VkaHbu9
 H25ymPUemKvAiQwG27qejJNOktBxPPHrQjHoCFiYXqvVA6ICbmFdsLK
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add a Devicetree binding for the I2C controller found on the
Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 .../devicetree/bindings/i2c/amlogic,a9-i2c.yaml    | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml b/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml
new file mode 100644
index 000000000000..e9a4f188aa6d
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/amlogic,a9-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic A9 I2C Controller
+
+maintainers:
+  - Xianwei Zhao <xianwei.zhao@amlogic.com>
+  - Junyi Zhao <junyi.zhao@amlogic.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: amlogic,a9-i2c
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
+  dmas:
+    items:
+      - description: DMA controller phandle and request line for RX
+      - description: DMA controller phandle and request line for TX
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c@3a4400 {
+        compatible = "amlogic,a9-i2c";
+        reg = <0x3a4400 0x3c>;
+        interrupts = <0 164 4>;
+        clocks = <&clkc_periphs 11>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };

-- 
2.52.0


