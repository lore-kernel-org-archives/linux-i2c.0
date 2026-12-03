Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796272540;
	b=NrpZDPw8Q6dhaF9y+nbe7rR5z74Vgz9mWhoDFuta1+MBurCdWdvQct4nkNw4GiSR0ly9
	 IhIYuON7lBP9LCJCfzOqu9SVz12CFQq1J77lGYmaK/MqlDPlNda7XicloXreiQLNl5S3/
	 7EkEmNiwA7lvbVzYH1JZFNKXg9rELFBbwuZntGByL7cUk12EX0GY1GpzRs4B5IFWOE343
	 hg1LLRUpE4jSIBTvngnEsOIiyonSL8AsqUD2AMHMIFCLPMQdcTc9wAl93YkPsDqVcs8Kg
	 fAw2pCb6GKov3hQLyXqWHQOnPSggChtj3NCarmlG2zFx/N6TewSeDbF29hTSjSmOHdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tsfJxJOJx+jDCfKWMjGHNX0wAb7r6OasjpWWjyHFd0I=;
	b=I1X9ehuZgz3x74rga9m63VkohKuuLEBH/GOtJOH6LTa5cJ+qB1FZhzCgfO0THyj2eVbM
	 6xOOcRLC4hGk/oP0y3r1PA96ls68GRpCiIsMZoYgbARjAGZIA+HG7XCM85uLf/zk4PBp9
	 rX9cBH+nByx0GY+/ufA/b91QLFvO4IuQt9ho6KmCJrD0ca/qA1/QU0WtsgY6NeaoBKr3A
	 wERBZ0EYPDq21XrMe2i4U5wSikVDw2JTsuU22CdMcFsJPlxL8oRq+rkkyK7+EmDE31VDE
	 h3OduuJKzZZzfU3CiAt7kAQlZ/yZ0o+0J+GCmZAH3V9hDCtcOO8bf3tNMhZ4CiKUqEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz0H5IzX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCB5606A32C;
	Thu,  3 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz0H5IzX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796272540;
	b=jIM5zjpaB+mZw6KV2KD5VBatcLAYRM2RxZBiZkR/Hm65/S6BqDSBiFN/lVMjlbXZq7Jz
	 u4iBm26s3X5rRcHH+vTFyOqX1Ts1iR80oQIL/C51FJIcdW8+3bsQGaiBkOtd5rq13198M
	 Uo8JlBxY8bFSBqWW/3qpU9sO4pM1I3L7LWkEhmSGB9ttB4RDqERtkg2ytNFppAL6xCab4
	 IRHaj0ebt5lehqllBUY6rmNE4OSsnIHWTNtJIBJUdH1eNBG+dwK9qRS7eNBvFhvFITg3D
	 sZkvQ8W8ZbxrT2TJZtg1gzdqJZtSbo/0FVpwAv457HHHm5iG5peIB7Ccg/IXUjLBsbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796272540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tsfJxJOJx+jDCfKWMjGHNX0wAb7r6OasjpWWjyHFd0I=;
	b=cvU5Zcx8SRAWLHPUXkG3AQ2awHTj/Ihfhw5JI9y19M9y5RiPCFq9zxRD2UtHgi8aqFkK
	 OYm0VK/mmp7lLYJIHfGmfsT2RFjrcqn7B6mT79WjSZA8AWm3v6p8qOvw077uZjfG2Rnge
	 io73ch788kM0wTvpfZdoI32VlNnES8rVGYcnhI8oAYIsp+saHkE3GFQHDwyNsswqih3SG
	 PGeXGPk78EQQEOOmtYQPYFYPS+IKcHxJpBlLnMZqBpnucMpQ62iuuKhewzp0HB9fQJqu4
	 PIVnzVJSXEL8aZ9b0P2OtihqHuHEJ7urqCXn96/+A18BgK5uGM3DchEo4Qd4ruRGZdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CD8C1F00919;
	Thu,  3 Dec 2026 04:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272540;
	bh=tsfJxJOJx+jDCfKWMjGHNX0wAb7r6OasjpWWjyHFd0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cz0H5IzXCtHiqfG7be1hBqxw6FlwD+kb8QIUYapqp6S2+v6kgfrHecBA5f0CoukW0
	 pJFDHScfos/sLILrjUXNkUCt4hryAbEUFTAYU7dEo+Ie0iW0qiWmX6fn2zFO3VmbC4
	 +WA9ZZrM8KeeNCCOhgk9AfSgMX+0+tKs0J1BcOZURak/CXp97ZsvX3WGhbIaWDj1qh
	 YWCvkB4vPS/3ladpNIvvULDwlgkUt0tE52f0m6TnDMBFcQPddW+bfwueXh1A5PpVb5
	 ZXxLTwpVbm5uMUCxqdnzsZcTZ5GzHwjOaKfDm8GO5gNBFpvd3BQB91crvW9cUAUyG+
	 JHNcIqf1JO6iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDFBC4F7C1;
	Thu,  3 Dec 2026 04:35:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 03 Dec 2026 12:35:15 +0800
Subject: [PATCH v2 1/3] dt-bindings: i2c: add Ambarella IDC controller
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
Message-Id: <20261203-cv75-i2c-v2-1-8ed4bb03c85d@ambarella.com>
References: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
In-Reply-To: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796272537; l=2327;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=JGweAtX3McmNbetRkahmp/uRJHjN7z46DAa9o7s2Qa4=;
 b=Msc+Q1jFQDYlnR1DnB5sTnJYkGe03j4ashUfu0Uu8atilTOGK9C2tA+wpMySwnQbN2nGlxHAf
 ydukrQs3WgTAv0Z6iMBpAMvnzYZIFtNvSg5goEyBxnv8vvFJYkgKAb4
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
 .../bindings/i2c/ambarella,cv75-i2c.yaml           | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
new file mode 100644
index 000000000000..d65befcf8ae3
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
@@ -0,0 +1,62 @@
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
+  clocks:
+    maxItems: 1
+    description:
+      SoC APB clock that drives the controller (CV75 gclk_apb).
+
+  interrupts:
+    maxItems: 1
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
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    i2c@e4008000 {
+        compatible = "ambarella,cv75-i2c";
+        reg = <0xe4008000 0x1000>;
+        clocks = <&rct 3>;
+        interrupts = <GIC_SPI 156 IRQ_TYPE_EDGE_RISING>;
+        clock-frequency = <100000>;
+    };

-- 
2.34.1


