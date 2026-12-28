Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448465;
	b=Wxd1rXv9DW0slqbhiS1H+268ksZxhtd+40mDBGwebeC6DOz8+bdvPKe6wKjZGsIn7hef
	 AbghIgEYtH2Lp9toMOJokAIF6MrO618b6uyWye6++enPmNhC6UuhvSiFWrLxmx1/2srn/
	 gLCjOGyb5NpQJw9fmc89wt8+kriPTJUlvWrp+3wM6+UbYSKzH6PAkPvFyeEPEFJvS3J34
	 /EqTGnqTeXPMGLjPughp0jN82BHrjtFE3Pm0rgp9SkRv+1sZDPqD+E+e4RRqFvnhscnQW
	 +RL3KcsJLvgzFmuzWwE4SkQiUg1k0nH1PfYx/ZeMBgijMguLZ+SXFLyhoWmrHjzB3/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448465;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=28zCm1t+ykaIhHlUfpm4jhF3+1hUmNgHN6en05rH35k=;
	b=qOKX3KI8kJYhx914v23iBC+oxZUuk/erOXxQTMdEpYq9nBOMPvGOWRiJLjIXdWpgoylI
	 ST4UwMR3MDKVnPqnmoADPOR2vQgIcVk7G2nSjmuUMhUxHn8+TS5xnOyD3DmKRY6F5Fm5p
	 +eJsRrbSlkumqKy7IdDIBVqMbrmw5my5WNPrSC2yoYzm4L6kRJQe0sb1BfsmxjkcRCgD/
	 y+dqWcKe0iEgLvuoy/k8+RQ44CGJtZZxGkzEMkHnpU+YkGhxyvfWQsSIWC0JO+47S6vuZ
	 crbEq4C6PWKKiCbc/Ir/DNR/qZBr/9P3WZNH8W8jGMx3pXzQT7oC7N5oDd8pN29RXPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O3ClpyQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3192606A31F;
	Mon, 28 Dec 2026 09:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3ClpyQ/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798448465;
	b=HPGfooRQRqPeZmWj6wdp2FHVxDvj/Bh1k+ek2LlizZEehyPwh2VF/g41yDOFytQLIJ6w
	 pfgipACx7y4KWhGKW8a5PZldZCODqCYJI56kk2D1SCC4SqPJI9ndABT9rJe/R59e9JE6s
	 cqQQ2GtPeFNZgK/n426MGV3HTSZOEfLfS7HaxpTCrHuyT6IZ73Td1LuXlTh8aNwMNuFf2
	 lywTnx0dpVmmSVjn4YrXTEyKM+PZFlo4hTZy4zkqMtVzhOSe+sila6VfxemyZlMWIJzA1
	 cIde9sMCLSSYg58S7prO+p0K1leYHutMv5TT+z2pbaL7uKgQ5XOCLmYTD85gZ+7cRwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448465;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=28zCm1t+ykaIhHlUfpm4jhF3+1hUmNgHN6en05rH35k=;
	b=T2SvLhXiTJbvSe+KYo4p3pa1mp3yqw4Z/rzJfyVjs70UK2IKn80Fxds/BcN1vvrO7GM3
	 GBlWn3RhDxoHBm3FHicVgm5ZPbQf/c/6JZ6FnyOVITcKci7bAwkkgQdYtywAk05Aqbznh
	 8iBnrzUJVlkpfW1VMwEX1iXnkEEomxeN1npELbRtCGoBfLu1RiaPTRGZhev4ZBqkQgxau
	 z4BzQf7zi/DUGitZ9hlnzn9XC44cLnHxy/7aWP+uNB2BtGu5IbLEM/NW/1VqxZ8X3ePQW
	 USCkNmStQvqL2u43PSSJrW5FE8nlNZFIvBy+NOtuHUO6DZcG75jALVcR3I4P1z06Y3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 132F21F000DA;
	Mon, 28 Dec 2026 09:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448465;
	bh=28zCm1t+ykaIhHlUfpm4jhF3+1hUmNgHN6en05rH35k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O3ClpyQ/FHZlxPr8izg+HgqvZir5oTczfJMdoVa4bGbnmEsX7PQPCEjlNNSHMJdv6
	 8CFd2ty6E9TzQvTKvo7gh7J0cPZvgRas+prumeKJ9b3AFGAvbqYDl93xUYng1GaeXS
	 H82QWjNn+MNlyBM7YFWMoltiiKjzS3BDA/DbWiTWWq2rAqES7D/d5DekColRmXUR8Y
	 LdHQvTUz0X9yko9O5nVA7ERNK7t/5lpJ3tq3vxE4Qx8ONaBtxTgdo59b5sUrw7eauj
	 WyKM4byUzCYVaLvmIxVfc9BSexla/5EyqnLBGK+2t9vufIuEP3RghAJKVa8YaDI6hC
	 4jsdv5yWOzDGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 978B9582AE;
	Mon, 28 Dec 2026 09:01:04 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 17:01:03 +0800
Subject: [PATCH 1/2] dt-bindings: i2c: Add HiSilicon Hi3516CV610 I2C
 controller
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
Message-Id: <20261228-b4-hi3516cv610-i2c-v1-1-73099003ab35@gmail.com>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798448463; l=1814;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=GQB4me/j133/+4EubEPCbDKV9Qz30foaIGi+T64twc8=;
 b=fS/Ifqaf8WvtFaQD8vlDHqHRtiIZZGxo8ujYPzy6DuG6lyS8l4cLpLCuvzCPIa+uQ1M3Gwz15
 cRXahTBwhpHApuEwv2o6iJu69SIfpR7y7N3zRopcnubMXCSYRvM5eUo
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com
Content-Transfer-Encoding: 7bit

From: Liu Yufei <lyf98405@gmail.com>

Add Devicetree binding schema for the HiSilicon Hi3516CV610 I2C controller.

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
 .../bindings/i2c/hisilicon,hi3516cv610-i2c.yaml    | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-i2c.yaml b/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-i2c.yaml
new file mode 100644
index 000000000..f5a705031
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-i2c.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/hisilicon,hi3516cv610-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon Hi3516CV610 I2C controller
+
+maintainers:
+  - Liu Yufei <lyf98405@gmail.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: hisilicon,hi3516cv610-i2c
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
+    default: 100000
+    maximum: 400000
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c@11060000 {
+        compatible = "hisilicon,hi3516cv610-i2c";
+        reg = <0x11060000 0x1000>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&crg 22>;
+        resets = <&crg 16>;
+        clock-frequency = <400000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };

-- 
2.53.0


