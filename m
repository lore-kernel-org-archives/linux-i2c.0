Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244530;
	b=d0pYLyUbwzNvXU7Y2jq6cDifvrPE6W92LNXSj6YkSqVE9Q5PjxrNDfmetOYAhrOpWavc
	 MSHx8cw2ZoFfFH5i/rgZ+YjpsSfolTQ4Oei+ZHYrDV2E/KzPCEEA0L5vK/fgCkFdZbyrD
	 vtHoKMxe9rekZowhMR18l26NmZlXJJNvLWREfL1xnXcX/rovpRxM3f68CZ2pCg8ak3gld
	 4YjpvLODrqHQRW2xXC8zQmfrjWxdRIyWC+6aHb2IdETvUEF+oLur3di/XsKxDOqUeGEBd
	 o1mgeYsFNhCHEpXuZazlpz1oaUrPIM4ZIfBNSAX48MtTphCXNNum1EC41Vi86+E0gPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244530;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=MEO11AtBMrOblMcBDZfsQNT16Hsad8M+20geMfzsS4Y=;
	b=Vf6ZMMfhqVUyTz635J/6/PX0TxQFIdufWHcoHyM0kxYCn8voWvF9npA6D1cxnFVcL6GS
	 CwR+rkb8oKJTc3+M0l5RawX3ebdruY+rPQLyGuM2Cz6qF5+iNwR0EWaFEQ/bPfOZeKvNz
	 fCe8s8+Hy1P2cVOXim4PYcpBZ1htN+s6WD2jCRG/9DZuvuQMXoJjrHXhKL8QjhCRuYVXs
	 2/5h7qBeLgVdX/QUgcgCfKh02DIfILzUFHlpqiPakRFCzgcU4/UkCoIjfKdDl/RAx+d64
	 vPYZELwJXsWCxVgU17951O9rLDXy5OVW5uEttfenRbggrt/cvXmnInrFdkScHi1ohkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=2VQAZVIN;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B97606A329
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=2VQAZVIN
DKIM2-Signature:  i=1; m=1; t=1797244527;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:fszD0Qv5gL3orSHonWV+W1OQJ/jh
   XWK+CYf8Kj4xk1sgMAHbmoR/xJsYXS2Lg1XxSvS3dixfJZFV4QNY39i9d8M1UqjEGEQXrd5T6CA
   DVjsll3Xw4X0609HISNhygMv+2H2ZwJbd7YJVjeBu2oPAGmkCBiA2Ny0vD4EuyJYR+ZpzNYqUmH
   ucUmO1MiYMtMl/PsRuxksK5cdX6/8L58Bq28HG/0e9/tYAN0Zg/TYB0IH2Q/XxzJLrbivXqU206
   DQ1BaZ587JvwehogEkut97eNME7/qXaqFVV268Kycm/QR19KuEbtEhupaN0DWAXann4gcGQ/Liw
   KRkmgXSPMVMafQ==;
Message-Instance:  m=1;
 h=sha256:
   0oJGtDX2h1jv6BOAIUmS4Udrl/TDOvk7i5ge+XD28sw=:
   nOzWypY70NeQv+QeW1ze11HkXT3YcUu0ltAcVHiCntk=,
  sha512:
   I9pBYFByX6n1ML3bQy51j9kkF38kJcVUamrEKk2Ga3ysqp68km4SE+z6jQN3q6AuUqtaUAQ5CMdLeYXjwelQLQ==:
   uysUjE6SSmvpZQoDdZimF3BsXOb9xN73dv+7UFXv3iBCXa3vMzy9r9g9t6e1Zwe6UOcpCPqOvf7Yocyvcom5CQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244498; x=1797849298; i=jonas@jonasjelonek.de;
	bh=MEO11AtBMrOblMcBDZfsQNT16Hsad8M+20geMfzsS4Y=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=2VQAZVINtUTci7nRc0wqrKWMtwC0sWBtETjzStVBDUv6IgTJ0nrFc45YVooNp03e
	 VvqeCOL/t62XSRFEG8eZqDMWtb8SPIJ72sVL8UOLF0FhXr9/ItX2JWezmXeDz9skk
	 4mxv761ZSmbzzKdK+fgeYYiJwB7ubeIDZ/zQev8bpaEz/KtxzLZscmhHDabm9Is0/
	 XVP86Xprc7C1AVQgpxdMzn1CfQuhiC/Yd4PAtfZnwb9HWPqq1ScSTpfn1a8s3iuvn
	 RupynWSzH0r6rVnzSQNjMsJUfKfSHwcZhuU4hmO56jtNdsOjE3h0yDEV5Kr+naO5C
	 GCGhrftJB16IluoRSA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MScHp-1y0x6x14kz-00SytM; Mon, 14
 Dec 2026 11:34:58 +0100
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
Subject: [PATCH 4/5] dt-bindings: i2c: realtek,rtl9301-i2c: add support for RTL9330 family
Date: Mon, 14 Dec 2026 10:34:38 +0000
Message-ID: <20261214103439.870334-5-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214103439.870334-1-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:KCqCTVWKGh+PQG4P7PfsjZP5naKqPW+lUxj7wdA1bQhg10Sl21g
 Z5rPUPuLOfMT/l3MWgpRbMF8jXa70uV3P/52HMjt3Kcfq6s6Ef+NMc2lfVjgdck0wUOl1Nf
 ut4b/7WGURjXw1m8p6KLEltllOE8T8HNm/A6iKHzBSGT0hyepxnPNpNnMK/W3uRp9PCUTPg
 ELhSFqR4Kz43o/T/8YISw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:hXqKGV/yySQ=;XUxT4psz8GFG8/29nSBRgwDS7Ha
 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

RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
pairs, so its clients sit directly below each master node rather than belo=
w
intermediate SDA channel nodes.

Extend the binding for this layout and the switch-core-relative MST_CTRL_0
offsets, retaining the SDA-channel layout for existing variants. Restrict
RTL9330 clock frequencies to 50, 100 and 400 kHz and disallow SCL
selection.

Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback, following th=
e
existing RTL9310-family pattern.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 .../bindings/i2c/realtek,rtl9301-i2c.yaml     | 75 ++++++++++++++++---
 1 file changed, 63 insertions(+), 12 deletions(-)

diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
index 5873cfdc5b3e..b95a1a2e73e9 100644
=2D-- a/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
@@ -17,6 +17,10 @@ description:
   can be assigned to either I2C controller.
   RTL9607C SoCs have equal capabilities but each controller only supports=
 1
   SCL/SDA line.
+  RTL9330 SoCs have four independent masters with dedicated SCL/SDA pairs=
.
+  Each master is represented by a controller node containing its I2C clie=
nts
+  directly, without an intermediate SDA channel node. Its reg property is
+  the switch-core-relative offset of that master's MST_CTRL_0 register.
=20
 properties:
   compatible:
@@ -33,9 +37,15 @@ properties:
               - realtek,rtl9312-i2c
               - realtek,rtl9313-i2c
           - const: realtek,rtl9310-i2c
+      - items:
+          - enum:
+              - realtek,rtl9332-i2c
+              - realtek,rtl9335-i2c
+          - const: realtek,rtl9330-i2c
       - enum:
           - realtek,rtl9301-i2c
           - realtek,rtl9310-i2c
+          - realtek,rtl9330-i2c
           - realtek,rtl9607-i2c
=20
   reg:
@@ -57,20 +67,41 @@ properties:
   clocks:
     maxItems: 1
=20
-patternProperties:
-  '^i2c@[0-9ab]$':
-    $ref: /schemas/i2c/i2c-controller.yaml
-    unevaluatedProperties: false
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: realtek,rtl9330-i2c
+    then:
+      allOf:
+        - $ref: /schemas/i2c/i2c-controller.yaml#
+      properties:
+        reg:
+          items:
+            - description: Offset of this master's MST_CTRL_0 register.
+              items:
+                - enum: [0x1004, 0x1008, 0x100c, 0x1010]
+        clock-frequency:
+          enum: [50000, 100000, 400000]
+          default: 100000
+        realtek,scl: false
+      patternProperties:
+        '^i2c@[0-9ab]$': false
+    else:
+      patternProperties:
+        '^i2c@[0-9ab]$':
+          $ref: /schemas/i2c/i2c-controller.yaml
+          unevaluatedProperties: false
=20
-    properties:
-      reg:
-        description: The SDA line number associated with the I2C bus.
-        maxItems: 1
+          properties:
+            reg:
+              description: The SDA line number associated with the I2C bu=
s.
+              maxItems: 1
=20
-    required:
-      - reg
+          required:
+            - reg
=20
-allOf:
   - if:
       properties:
         compatible:
@@ -101,7 +132,7 @@ required:
   - compatible
   - reg
=20
-additionalProperties: false
+unevaluatedProperties: false
=20
 examples:
   - |
@@ -117,3 +148,23 @@ examples:
         #size-cells =3D <0>;
       };
     };
+  - |
+    syscon@2000000 {
+      compatible =3D "syscon", "simple-mfd";
+      reg =3D <0x02000000 0x00300000>;
+      #address-cells =3D <1>;
+      #size-cells =3D <0>;
+
+      i2c@1004 {
+        compatible =3D "realtek,rtl9335-i2c", "realtek,rtl9330-i2c";
+        reg =3D <0x1004>;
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
=2D-=20
2.53.0

