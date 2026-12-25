Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237618;
	b=1TsrONlriMGFjzu2Y5UEhZw8EH6wSokmOh/95xfBRzv+BEXUAojZfjM6OUGbXKT8W823
	 aajcRQdWCBFjKrjx9SrE8ULIHl7Oa+rwcd0vGcJSWXp1jKHWEwVZfAAhZWd2DNE8uc1fW
	 qoGbgvg2ZzQlSNlNFQStefLE7nJ9y6zOnGAhOqPOmEweuOLhgoRZSYRUKj0p1OP2UXnea
	 rKo8tBEOT/aOdNebX17TRhM+z1TAyF1i111YVCepoEgEKlNIo4sTErXWbw8Qxy2DvUyTl
	 o8Z+6DLAysAbYL06vhVpCSTVgvr5GewHAdhbpNP7RSbGGYFcRYfCxwbhmSdavc65+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237618;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=4FI1eCBYxlwAlBhgitrfHVNGv964MTCD5l3FwTVCLII=;
	b=h2DOUXNPyNYZLn2y9ZP2C3beGOqCvTwBLS1DiOcVSkfFqG2JGwIIOYY4hSTcR+CHvMs8
	 1ObecM4Rl+UJZzPoq/oHUjV/2enJjPJJLlSXkSHKSk6Gof90mURnydXR412yucJbfyVVA
	 clEQ+CChBPzWfZ89s8rRLJnH3ziStiW/z0m2ZskPlXo7cuzcOZkQrjIH4eUW+40v8/oJY
	 ga9J1iygaWq2kQfrcIT8dCMbRs5a6yq/9wjJMoXGOwoJtJBHym2wMrxsrD2X0wZy+Glsa
	 7QrmYniPBEdXtS0OJaKIFY4sOSNeGpk94f8F7B3J5tmYKPxe4rvq8jp+N+C3OrVJ8YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=A2SbaUJk;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC7606A32A
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AC7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=A2SbaUJk
DKIM2-Signature:  i=1; m=1; t=1798237615;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:DrS1slmIA5LYrxDqtKnYSt+pEwSN
   y49rQmbe1GeaaENKE9crae/GFTAp9EHEb20bFBu9MC85PiatcXuAcyb5zz0IquTClUYnKl953q2
   5AzTb0mbWP+1RX5a2Bv5ov/sLsTZS0HHqffmt2bJUaykapnYgKGENXGsyXald4cZveTFMfdCRn8
   4VL0/D5pEmy5o1vpOM8Ed2G+djW4ZFLQel9IaldHJ2FnO8bRZItNTcShvxUrtajPKibex6X/W3J
   a/UtzPdRxDK+V5eb2hLoZZYwsWqJBNIJqFfIAW73X84+X+Di3vVp8aAUPEMlv/K+HRzZAxqVXBl
   /YzNJ/brmJK69g==;
Message-Instance:  m=1;
 h=sha256:
   SQuH4zBmw00IuqCbCZF2vL0nX1Lv2gqgrK6EFHWdzwQ=:
   aE2/1Lw0Vg1QmPyilayDVNsG8kYM9tum0Z/To6DC554=,
  sha512:
   aFJh49V02OzQIF9lrxgI2vI3uSnFQ2LYV02pJJf75jNKuNcvhd9nHgu5C5xDDkYmY+J6e8VgBs16S1oVPoh46w==:
   ATq1VV0tRrFDfSyi69EGZLTiyfZCKRUrOEXljyGcqGo/Oqh0qIFEUzqI7/goT7QhZud0LeKkcceVJssPt2DU2A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237587; x=1798842387; i=jonas@jonasjelonek.de;
	bh=4FI1eCBYxlwAlBhgitrfHVNGv964MTCD5l3FwTVCLII=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=A2SbaUJk0y3TBfP8AocM66SkyNyCMQygV0/zloKqaQU2zmLXsxk5WCj5dvZgsPBJ
	 uL2gp/7nCx7vT2IlGz+XvKNagS/7SBV9ZDscALqkdbSVhh2B4XLtTclvvBO7aGqDk
	 xCpLPoFrOqnEA8WcbuqFRrqVEVkxgloj8v4lQpLO3EBOI+p178y/T7pAhg+YzZdvj
	 8wAg/iGWA7qLR6WAjDDqkGAiitrEJFW3WS/kmx1FZwxduaDhWzoRla0t2ViVZKg1c
	 u+JsCVYqBNuvCIkIXUFQ4Kct9Gh0swIsI5fHVB340BO8Q6v+FxMjdXTBtkOBiwTlz
	 l7QsDZII7WYNPbfDLg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M1JJC-1xeSr32Eeo-0000RD; Fri, 25
 Dec 2026 23:26:27 +0100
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
Subject: [PATCH v3 8/9] dt-bindings: i2c: add support for Realtek RTL9330 family
Date: Fri, 25 Dec 2026 22:26:10 +0000
Message-ID: <20261225222611.470496-9-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225222611.470496-1-jonas@jonasjelonek.de>
References: <20261225222611.470496-1-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:rlrtSqlgQPr7/EBT3zziD1dT2OyUHHCxtz8J4B7X6TeWPW5crmZ
 dFa4cZf/hUpSXaeZ+lUDUsRiuDj0fCzGSmux4NsQnUmkJ690qRw/3yprfevQ8BkO58Te210
 aFvmplMMhNkLIHHuWSln1JJG3zWUvtDYBM0kf1l6cTRCqEAiylKhK5C0BPERyb8xfvBpvhB
 F/aJG7/ajMc0ileKW4qkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:iKpHNH9cN4Q=;WqcE7trtINoTDy9eirkrhly/X+u
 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

The RTL9330 I2C engine contains four independent controllers with dedicate=
d
SCL/SDA pairs. Their control registers and data buffers are interleaved
within one register block, rather than forming four private register
regions.

Describe the engine as one device with a single switch-core-relative
register resource and bus children identifying hardware controllers 0-3.
Each bus contains its clients and frequency setting. Use a separate
binding to describe this topology without changing existing Realtek
bindings.

Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback and document
the supported 50, 100 and 400 kHz bus frequencies.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 .../bindings/i2c/realtek,rtl9330-i2c.yaml     | 99 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
new file mode 100644
index 000000000000..9f874de7e07f
=2D-- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/realtek,rtl9330-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Realtek RTL9330 I2C Engine
+
+maintainers:
+  - Jonas Jelonek <jonas@jonasjelonek.de>
+
+description: |
+  The RTL9330 I2C engine contains four independent controllers, each with
+  a dedicated SCL/SDA pair. Each bus subnode identifies one controller an=
d
+  contains the clients connected to that bus.
+
+  The engine is a child of the switch-core system controller.
+  Register addresses are relative to the switch-core register
+  block. The parent uses one address cell and one size cell.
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
+      The 0x74-byte register block, containing the slave-control register
+      followed by the control registers, memory-address registers and dat=
a
+      buffers of all four controllers.
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  '^i2c@[0-3]$':
+    type: object
+    $ref: /schemas/i2c/i2c-controller.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Hardware controller index.
+        items:
+          - items:
+              - enum: [0, 1, 2, 3]
+
+      clock-frequency:
+        enum: [50000, 100000, 400000]
+        default: 100000
+
+    required:
+      - reg
+      - "#address-cells"
+      - "#size-cells"
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    /* This wrapper stands in for the switch-core syscon parent. */
+    bus {
+        #address-cells =3D <1>;
+        #size-cells =3D <1>;
+
+        i2c@1000 {
+            compatible =3D "realtek,rtl9335-i2c", "realtek,rtl9330-i2c";
+            reg =3D <0x1000 0x74>;
+            #address-cells =3D <1>;
+            #size-cells =3D <0>;
+
+            i2c@0 {
+                reg =3D <0>;
+                #address-cells =3D <1>;
+                #size-cells =3D <0>;
+                clock-frequency =3D <100000>;
+
+                temperature-sensor@48 {
+                    compatible =3D "national,lm75";
+                    reg =3D <0x48>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e73a0dd44097..18a011e3e679 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24775,6 +24775,7 @@ M:	Chris Packham <chris.packham@alliedtelesis.co.n=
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

