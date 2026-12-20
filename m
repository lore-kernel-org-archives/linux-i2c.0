Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809019;
	b=pzMM13+kQpu/swlSUC8pvPJnsMGA7ORNd9vljJNo4aUMLz5TG6EFQH4r4Lxu4G6Rtz0n
	 lCRmG2WPY+eORqOpbndsnuSC21byLlUOP6zXcPzL4qTqYvQ3Jsou5cMbLeAGTqqBreZ7O
	 vVFptNo5aDPfQ4xfruO/DSuSOYf2kTkEg+jfjO4y+XEMD1BMeI0t1fj0iNgFVXSHqV3NK
	 XY487F/AuRDRzixXTgXac2u0eSXx3B9LaQ6HppDLLz26tJCdRjoigsU8Relnfy4FXzifQ
	 053RaLqgv6j3J51iuzHUmXLKn/2jo2rN34l8Ov3yEAHE7i530vOZdfvxc03kkKBZorg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809019;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=YmmHD18yX4bspGX9M7KpZeziPWcumQsjKcynZ8i/mFk=;
	b=0s2K/Reahekd1Qsy05nyLVBr3fwHsGR3RasDje8thKnJTkLtCxS15wxdBlhQcm7MLfkY
	 cdTRSPTRKFZ16n9z4IwwGwFJtWYRTYctqpnUbZyuZrb9PaIZz9FYNUSXV70gwgybBgZGL
	 05FOGE9EMLjiW1iPhFwvrDI2KXKK8e8SrBDh93G9AbC2UiWIkSwDU/pYbOnyhODYtJpBc
	 0akZ510+I0UBgiYug5427xJ0SZW2h3mZgmy1nKWN9cshMPMAFfK5Aj8EYFasPGunau/PX
	 b0EG45XiVku8BKUu9mXCyXTEHFSXg5OD36is8CB/6nAV8LelOotIv9hdorDSgkoopIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=BbBTthjF;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3763A606A68A
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3763A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=BbBTthjF
DKIM2-Signature:  i=1; m=1; t=1797809016;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:zMeV9pua4Ov718+V17n3xI2tqsLm
   nepskMdh8z8UciVuqV4H2mwv1sAXv46TrCs+AFnjw6gMI19ODZxFTW5VJfAoG2c9QMj4ENc+WmM
   xXlgIlgwxANK6/Lv5KCweofOv12ChHoHvPpLQ7Bx2Nq1IH2jUB/GUywbuWSqClxEj4YtvbGeN16
   JWwHzQeeySrNEfXTSZPkyNEtPz/mxF+kv1oeOSAPgpHqEAtZAfH75Eep+a5EZ0GoYFUPJKNjUH/
   xMhuh2EcBTC/0mJKRpFWI5y3wBmI6bQRtvg8DYFjcIIy1QhZuY0LYzOa1vCes3gFdHdrQlZRTFH
   LTfXsg7ZOXZNYA==;
Message-Instance:  m=1;
 h=sha256:
   TugAQNJ/H777Y/7Xl+IwzFUsN6AE1eAh1MxFoyCYaqo=:
   fm1ZsfrMH1YmtGUZ9l2xmY/Xj99iCvF3FLm/IZfxNww=,
  sha512:
   JlzPY7iKqZQ8TgP3SeQakOuAKYbabYRvf+lQFIeqksH/R4Tk4q0QmJR5f+aVVRFCf7fiUshqLE+RIQRav5X6lg==:
   IVEtU0pXgDbYUI9+qFKc9hfSQtnsnuYMhUz3fNWlVq51Uf2LiKxGRwnKT4k5lDIAvFH1Acke5fFHGTwe4dLxjg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808995; x=1798413795; i=jonas@jonasjelonek.de;
	bh=YmmHD18yX4bspGX9M7KpZeziPWcumQsjKcynZ8i/mFk=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=BbBTthjF4qedzM13CEbZq4RlUhlz7lpAKC6dNV/sZoZkFLs2djEwP0XYFPU+icfz
	 u8hY9sxj2XFdJiryYCHG9VN6J4VcMKRhdLjuUeiESWWxFw/T+NVMDp6m14ruOPN/V
	 tGUrAzD2Q4z2V2RVO5NftH5Q8L+wYXGmkwISC8GpHNIqpf0Nm5nHqFCpJ4z/wY+ys
	 lDUBZHb4XKh2NR/oRzuWaup5v+BhqC6rcScSfmBofA0x1k+fXnKzQ0xcZ9GamZV3U
	 ZjEAneWncdV1kPmptkIB7m+EsEL20g6vmRaCjM4N+mASPIMRt7brPk0jj9RDXgD8p
	 axyU0j0rb60+WmJovg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MVJZv-1xq2nk1kiF-00U5QL; Mon, 21
 Dec 2026 00:23:15 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v2 5/6] dt-bindings: i2c: add support for Realtek RTL9330 family
Date: Sun, 20 Dec 2026 23:23:04 +0000
Message-ID: <20261220232305.2548219-6-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220232305.2548219-1-jonas@jonasjelonek.de>
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EavgC88hCuDZKpsAD5a5R45F50v6iBXvkU4uK0ZqPE9iZtqel4P
 4j+PZGDxJqkyDyWcY+BzT39KRqEXMq8wJzUEaVlFvjhAcZT8L4GHjL1UZMW1rVD3o08Sn/k
 SHgmIYi/qa6agz8tK1qFjwh8DG8+wxcVD/6jo2GUBzsm19nsubqTsYOcv907bRplD/F6SGb
 FejqUC3V6mh8IoODb6kJQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Oa+9K2U4hxs=;JULZKiepu11U1AeGtZhU6qNu7rC
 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

RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
pairs. Their clients sit directly below each master node rather than below
the intermediate SDA channel nodes used by the existing variants.

Describe this topology in a separate binding instead of conditionally
changing the node hierarchy in the existing Realtek binding.

Describe each master's interleaved registers as four ordered ranges rather
than a single private contiguous block. All four ranges must belong to the
same master. The resources are relative to the parent switch-core system
controller, which uses one address cell and one size cell.

Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback, following th=
e
existing RTL9310-family pattern. Document the supported 50, 100 and 400 kH=
z
clock frequencies without SCL selection.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 .../bindings/i2c/realtek,rtl9330-i2c.yaml     | 96 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 97 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
new file mode 100644
index 000000000000..8a6b7e85f325
=2D-- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/realtek,rtl9330-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Realtek RTL9330 I2C Controller
+
+maintainers:
+  - Jonas Jelonek <jonas@jonasjelonek.de>
+
+description: |
+  RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
+  pairs. Each master is represented by a controller node containing its
+  I2C clients directly, without an intermediate SDA channel node.
+
+  Each master is represented by a child node of the switch-core system
+  controller. Register addresses are relative to the switch-core register
+  block. The parent uses one address cell and one size cell.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+$defs:
+  register-resource:
+    items:
+      - description: Switch-core-relative register offset.
+      - const: 0x4
+
+  data-resource:
+    items:
+      - description: Switch-core-relative buffer offset.
+      - const: 0x10
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - realtek,rtl9332-i2c
+              - realtek,rtl9335-i2c
+          - const: realtek,rtl9330-i2c
+      - const: realtek,rtl9330-i2c
+
+  reg:
+    description:
+      The four ranges must describe the control registers, memory-address
+      register and data buffer of the same hardware master.
+    items:
+      - description: MST_CTRL_0 register.
+        $ref: '#/$defs/register-resource'
+      - description: MST_CTRL_1 register.
+        $ref: '#/$defs/register-resource'
+      - description: Master memory-address register.
+        $ref: '#/$defs/register-resource'
+      - description: Master data buffer.
+        $ref: '#/$defs/data-resource'
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    enum: [50000, 100000, 400000]
+    default: 100000
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    /* This wrapper stands in for the switch-core syscon parent. */
+    bus {
+      #address-cells =3D <1>;
+      #size-cells =3D <1>;
+
+      i2c@1004 {
+        compatible =3D "realtek,rtl9335-i2c", "realtek,rtl9330-i2c";
+        reg =3D <0x1004 0x4>,
+              <0x1014 0x4>,
+              <0x1024 0x4>,
+              <0x1034 0x10>;
+        #address-cells =3D <1>;
+        #size-cells =3D <0>;
+        clock-frequency =3D <100000>;
+
+        temperature-sensor@48 {
+          compatible =3D "national,lm75";
+          reg =3D <0x48>;
+        };
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ce3843db600c..0042b2037eaf 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24579,6 +24579,7 @@ M:	Chris Packham <chris.packham@alliedtelesis.co.n=
z>
 L:	linux-i2c@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
+F:	Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
 F:	drivers/i2c/busses/i2c-rtl9300.c
=20
 RTRS TRANSPORT DRIVERS
=2D-=20
2.53.0

