Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150835;
	b=rKUpxiBPotZLqITW134QP0tQ1/JE2V7X1cOEaUoqm8d5lBvI6c2jsGJ24lnGXodFNeRv
	 MqHSd0BfbOJMZFzBuI2bAKpOHHj4MscF4+hV3ASRLlx34bX6/Po/PZg1yKdoyL66u2XFz
	 G9t72H7MoenFe1Slgbc+Ef9VWT43yy1fgHvop6lSDisPh333jzQRzZGUW1Eiu54pdg24S
	 vfFSA0ViSPA4oTzHJ6q2OPo8jT53PB7jbhF6YTS6K9VOezA0n/l3+R0SIhwGr6nNPzDG0
	 eTqjkTFkAMo6T10iFpy5V8zsVIK3AZpvQbCv4fYPEL4vp4Rl0b0nujcUd0mO2Dti+Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150835;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=;
	b=qM2In3xf4St2IE5rLjax4BH0Wcj5hrI2owLCW1wNO8evhdlhQrBO+PDmsQOfj1S3X2b3
	 d+h10EfaS1SR5lp89FulrvrSMWuXhf9ZW5GVMV4OvVST8eG7LXTz5/MW2fPnO/REremJN
	 p6b/d6E2Um/lmBc9UdcmykZhxWnDGJqycqRWUsAHcDKf0N+dewApD9d7ar5UooOIFkyGd
	 RHZcxk3/MeSQLSyhqoIDbidS+ZUOoTJej7Gav/Nog0O1VpMVH5RyIfQDsBS/bYspll0Rj
	 IS2dIBRa4s+EmM7wFFN4ozVTccXQl/fV/a6quKqr2imNNNVo3VN6ooCMRFefC7cMoAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjverknS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C022060716CF;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjverknS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150835;
	b=iNuBQjuOl4zjcxAWB42OlXc3orjMhlvQpO26PWJHPvNayA0FYBSKkO3LJNIutTjpJdiL
	 y/FX/FWp/gx00JTGLJIH6dGdoyBCGrJT8bXT+/8rItPC8MDOOGUu07eSy9kAqJO39GO4r
	 L/cDdVsMFu9p4y/jGGk3DHC4BpC8Jp9ywc7w61wa6+aJ3N6M4ngHF7/NeJTtDtjkggV73
	 MWobWZSf+5iA4ojFEjMt96vxUuOxmCtuZt11uilMqJcche1htKas8Yzz57DxKF0f8lr7d
	 bihIUje3btTfekDQ3w0BTryivAb4UpeuNyBMkvZLBcaOYESGyFkZtql39Nyo6AlRgDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150835;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=;
	b=Ne8W0HGhJSOMFNfPpBH/1C9B1Dmcw1rpPPCFUjAbBelRbWK3/TQ3ti4B/riGqdstK340
	 un15oawoM00RvdZWeu9GQgAWVK4KQzaS8XdY5eeRAQHcvZ6xCzvp/uMvPpBIQlv8P5s8e
	 AkxgkuN1J2kBJOK5WEGxlt38GZxBV1Ksa1L8IY7978bptCEauIE/taEe1iZQMopf/MEfL
	 S9oNnL8UqcGwo3fODIHyvfsLXy1ul2Cfbf8/G0xO2iCKTj87xj0ycLyBXGXDjJHsESN2i
	 Cvirf+1cf1B6npel1x5FHMg6f5DyL62S3rhM/MhWapV0BuKWDDCpoRQ9WOj6GQlaDtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29FB81F0156F;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150835;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XjverknSTReKo2gIZyR/b75bImBgfK+doThwuLg6uPl9X668kgSS5PNxofwajSDni
	 sRDGEp/kVX32caEeIAVBlFyjzu4dkG8ZuTKA7ROVBlqibeDumKV96jZ2KWRufF5t2q
	 juTIWWJwLETRYul12A8YYOOeE8lDYaCaH9vTce+c9DaMwUUie0u/HbXmBZ8tjjQqIT
	 GS/21XwVQgMirK7nsnHmAn7kwz1JD32FUmwbErcE5NF8d3ft07H530S1jfGtIWciuK
	 R8TxemBGR5PyrACkWVyDJ9TRxKaeKzm8+aKnP/dUMvRRM9FrP4D75VXIIaAKVcFYAP
	 oExg7jnQnWtKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD07B53302;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:54 +0530
Subject: [PATCH 1/2] dt-bindings: i2c: i2c-mt65xx: Add MT6983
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
Message-Id: <20261213-aries-i2c-v1-1-2fb1592c46cc@yahoo.com>
References: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
In-Reply-To: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
To: Qii Wang <qii.wang@mediatek.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150833; l=1992;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=tj/w2jSE3+OzEdW6/v6ZyYs9AR7SEpAxeJwxzLOw1hA=;
 b=7A3Hrkda5DH9kcvRIVN8sxOo2Kqu5AF4lOjcvIBWCJhT+J+AXDqheELiS+WYBGvkIJX5RHb1/
 vMlZa7Aqt91CSFAra/CsA+BH0JvtAV0iDku6bOj0TtjXy7Kz2jJVobE
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) I2C controllers are compatible with the
MT8188 ones.

The MT6983 also has I2C controllers in its SCP (System Companion
Processor) subsystem, with one channel for the application processor.
That channel has its registers at another offset, no DMA engine and a
16 byte FIFO, so it gets its own compatible, with a single register
range.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml b/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
index ecd5783f001b..fd148429b21d 100644
--- a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
+++ b/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
@@ -12,6 +12,18 @@ description:
 
 allOf:
   - $ref: /schemas/i2c/i2c-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-scp-i2c
+    then:
+      properties:
+        reg:
+          maxItems: 1
+    else:
+      properties:
+        reg:
+          minItems: 2
 
 maintainers:
   - Qii Wang <qii.wang@mediatek.com>
@@ -22,6 +34,7 @@ properties:
       - const: mediatek,mt2712-i2c
       - const: mediatek,mt6577-i2c
       - const: mediatek,mt6589-i2c
+      - const: mediatek,mt6983-scp-i2c
       - const: mediatek,mt7622-i2c
       - const: mediatek,mt7981-i2c
       - const: mediatek,mt7986-i2c
@@ -53,6 +66,7 @@ properties:
       - items:
           - enum:
               - mediatek,mt6878-i2c
+              - mediatek,mt6983-i2c
               - mediatek,mt6991-i2c
               - mediatek,mt8189-i2c
               - mediatek,mt8196-i2c
@@ -64,6 +78,7 @@ properties:
           - const: mediatek,mt8192-i2c
 
   reg:
+    minItems: 1
     items:
       - description: Physical base address
       - description: DMA base address

-- 
2.56.1


