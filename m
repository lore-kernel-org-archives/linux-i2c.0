Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122016;
	b=NH1BXuHQyI86wax0zNBAnW01ywcGVdoUzQoNJ6RG4LyY5cClbC/6ykyFTksI5hojOjoe
	 WO8zam1feRsc/nIYzichs1KPztKWd2FAUzTccgRaXY+WucHK2mxOYtHod3VvxHKn0v2d9
	 vA8J8UCJFbzXSdUiTCG3ZxL4gHToAsWLWQ4dk+KuliNDhxH5BtofPU/FtYNM84vGpK8Nh
	 K+6shOzNWgzMkji76ImpImfskwnYd7BUu35IUv5OmY34k7phm9blvDICZNxs1HF21Qn6X
	 gv8kvp2RfDdft9XT/dICRaEG3F7qe2AkQmXOzaX9NHSPH+Mq4X+Tv1hd8PYY5t3Aecg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122016;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBOAvmymvQTZZHGyLkyxhKu1agZPDRHLYyahhZ1CcGk=;
	b=FbhfaYtxITZZ3L5Z4gg2gmn9FkRWD5WbVDq8E7FBqeXiF99cpYgOTTTP6gqbNyFK03Ja
	 9QdnR9FADV368IN1p6nf8mz1U5Y79hCDzdA8XAgO+LmB+seCYHv64JE7Fb5EitURLX8+1
	 7JS3znwTWEj2LaN6lMktGSQ2//cw+pvWvGChgjJ2Xm30uigPqQSJwBM7NdjHLP4iMRMI/
	 Liy2mLLaxivyXuALVwAHodfTOBsgd3ASm/lWb1xcqoGiHr3HMw9in1SGem8dm5rCchIQq
	 krDtsE/9+RioHEFiq05TOwsF4kqtLqtDO7cWbKr4hrfoKyRmXFcat8ubJ+Bh56pVPuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFw8s9o2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2BC606A333;
	Tue,  1 Dec 2026 10:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFw8s9o2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122015;
	b=qKagJJsxQgjZw61oSL9SgtzKAKmC7BRUxhcauN1Uir9BcWozuaa1C7aD6Jyrcut/nFhZ
	 iPG8FofRx23r6dEO6BitsrjQJ+crW+z//p2CbnlZ8ExMyIjRkvnuztY6POmyanD8sJld3
	 t78YA/t4Plccv3dm6D19UxzKUImz9zIVTpX+6vqid7eSTUcRXTlNgkvlX+4RQ+dB92zwc
	 Nx7xiMtDhl26Oxtm8/HL9tQaUdSNAHzUTLkA4KqM2/QUZXwJs/DHZk4fLBCyMDHUFpLAN
	 uDwiTuCdGjDOzp1BwRszV7OrlIBjY6N45AT8qLvQDyeM14Y1jHz5Bgt7dXmoj+evvRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBOAvmymvQTZZHGyLkyxhKu1agZPDRHLYyahhZ1CcGk=;
	b=miCBeXUmJIaPOOnkopOmeogb0Cz2A0ovu4pNkFt+9b49KsKaHzxvFm4WEaFKVE5Kpi48
	 GyBK/J2fVveeoXTbKE0XdRDaAN9w3qtsTKcC8j3iwI9rXOpk0Xfo2JbAGL7Oh5steFgNR
	 o/Fc4XQCdf0wbRI2f+D6iVK99wjyBKcp8IspEZaWZ2VVL9hbDQkQ24iA+vrANZCFC2F9v
	 22uOxlK3rvz7uGWq6SQZhvUNW61lI5cubxRy0liQzHr++0fTQqW/IDmMMMMjs4sl5BpSn
	 4jqU75Swq9H0pQffs2lV9FDFZNmdLnzO+alTIHhDNHoW+wZtHHV+KzWLTWiZ6FbWYqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA9031F00893;
	Tue,  1 Dec 2026 10:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122015;
	bh=ZBOAvmymvQTZZHGyLkyxhKu1agZPDRHLYyahhZ1CcGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kFw8s9o23924eGTB3MpyMV5+TgYy5dKogBTO/7XFXQwg5fyhDhHLS8u+rC8mUYvv6
	 3U78Yk1CRKwlapUh3KiCheSoU5MwDGBh4gMauSZKnAO+w3oin0CUyi4qXTUIxYEmeu
	 h/VUF1RPe6VnX7YDBFiR25MIj8PO8aveehko0xVgVNAqD8JNgNVYp4B4ZtRjQvd/Fp
	 s7mO0luF9Ue1bnnaOTO2PknVxYmv32iqQ4VeGdPp8uzF7e7gD9sLHeuIM4nN9okhys
	 2HTQmuYSZgdmwrW8E+1f1DULKfjfOVwKn7s101jTLCqsp6aeDPCIvwzt3gQBerWrKr
	 VZb/EuYAZj60w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 345F64ED28;
	Tue,  1 Dec 2026 10:46:54 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 01 Dec 2026 18:46:38 +0800
Subject: [PATCH 1/3] dt-bindings: i2c: add Ambarella IDC controller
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
Message-Id: <20261201-cv75-i2c-v1-1-729176f61836@ambarella.com>
References: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
In-Reply-To: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122012; l=2395;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=aZuwM13trs49Mmi4Qd8c4Nr6Y9esUp0QSiohHNw8xFE=;
 b=Guhw4OeFLOur6jUSHOFeZsxoKX0MCMDtF47EfXBXkwujy01EC3ywezYCD8YMSv5WjdxZiNCm2
 LVuj/jQV3TEBYNYXK/Qx8khorP2JkeoKkBtZXktU65mtzioYoBpv9fA
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

Document the Ambarella I2C master used on CV75. The compatible
is ambarella,cv75-i2c. clock-frequency is optional and accepts any
value from 1 kHz to 1 MHz (default 100 kHz).

Signed-off-by: Long Zhao <longzhao@ambarella.com>

---
Cc: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
---
 .../bindings/i2c/ambarella,cv75-i2c.yaml           | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
new file mode 100644
index 000000000000..285525655dec
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/ambarella,cv75-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Ambarella I2C controller
+
+maintainers:
+  - Long Zhao <longzhao@ambarella.com>
+
+description:
+  Ambarella I2C master controller on media SoCs such as the CV75.
+  It supports standard, fast and fast-plus modes up to 1 MHz,
+  7-bit and 10-bit addressing, and repeated start.
+  The controller input clock is the SoC APB clock (gclk_apb from the
+  RCT clock controller on CV75).
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    enum:
+      - ambarella,cv75-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description:
+      SoC APB clock that drives the controller (CV75 gclk_apb).
+
+  clock-frequency:
+    description: Desired I2C bus clock frequency in Hz.
+    minimum: 1000
+    maximum: 1000000
+    default: 100000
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
+    #include <dt-bindings/clock/ambarella,cv75-rct.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    i2c@e4008000 {
+        compatible = "ambarella,cv75-i2c";
+        reg = <0xe4008000 0x1000>;
+        interrupts = <GIC_SPI 156 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&rct CV75_GCLK_APB>;
+        clock-frequency = <100000>;
+    };

-- 
2.34.1


