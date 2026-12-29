Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542179;
	b=d4nzpYi4UruCaWRt9r0F6dUm0opnvoFL5CrMf9ejW8AgHAX26DuobKv32xKznew8Yoz0
	 gENab3FB9Wy+ZCERZOCp/2tITWluXE1yI9Pzhw0+8oNjfObJnV3IGLKkq3G3V/QPDTMpZ
	 nx+668dcT5yzEQG5valFKn5Knp24atTxQmxqnK0Ieh4fA4ToIjRyMnr8SUIf72q4L2Aue
	 WcGAAezPhIcbsxUvFoUcAdr6Tl0ZxQpNtASJy7CHmgPpUnl9YNgtZa5q9zPXx9hKrmGlX
	 1tSdSSvGq8/MUkq7jXi+GskbC0sbgC/ujGF3PydDA7KDnhYp7cGCEMeX0+M+OmqNUWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542179;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=tJJ3IDyWttIjkeukicdGQo3ddTz1jbkUVhNNsepYrqg=;
	b=qBoryo6gGOomhruxRDSsXoDKv4EOjKAGiCpzUczhkdNVTTnhnWL6MawJClQUtkw4xnlK
	 RIxI50R7cQ0DpMpv1snAKZ0I7/ZWrXvK2tqgKJaazl0PixODLKkCB31pYzxnpmm/+fmqW
	 JaivEKmtetur3dC7H9vSJOX1JlvyxkbJgov7Kjwj88+nP3wd4zDMiAQtLYGv9PEqJKvUT
	 koDNadpODreKl38hzOo+/GPQhHB1dIR0Jhn7S4SsQwjuz5t0ti7wgFF+QtXtEa7gYrkV4
	 cRVnohZrcOHTTqklsyc1KD2KBqeVBo+MSYJd9eQdyVFiRrguDHAyuYxFlGsblzODiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=mYl0t8aa;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E02606A685
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E02606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=mYl0t8aa
DKIM2-Signature:  i=1; m=1; t=1798542176;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:ef85DKAqBNRhNZen6AbpjrjmxN+/
   KyKwYDVZR18HgYw6u/TUuYhhV63reRdeu1kdDt008pY4hULyVUcu8DQVSIVg8fMRPvFPvwu55JY
   3JKKA9SikmMjG5mv1SCFJZrqE9GW+AjtTBkjpeWMSEL6roZXV9Hj5z/zTv+v3Gv/Q3WrSCMQLCZ
   bvZO4hZLHnZhTSulwnEtWXgMTPuajHpFDnVj+SlbJMJpgfViVWxaeBygADmtm1CrwtbONEfURxu
   QJHxeX4Rdxy+bwfsZpTopY+hz9wH74vvFplQZbAF22PSArvFfvepLS8vx+Y4JLiyOMoDx+lG3wx
   Bdh9GpfRjKH7gw==;
Message-Instance:  m=1;
 h=sha256:
   cbvqwF6+ufcWdA3pXuoJfqcUOhbUJEBSGrNCYQhE580=:
   oaES10Iq0ucT1IdyVexLA8mUraYNI4U+pAESo6LCn7A=,
  sha512:
   GjCh1B2uxySDP1Sqfz4kjvxxThlka7QDhkff38FQxpaVx8vIysE9Ge4NSeISLf3V3U7kulyBGwlAYCEBlujlSQ==:
   LAWTuE+sAI8Z70cRy3M68VygY3wRiODpbLllKSWavBs46Gd3qLNd9w7P3cErDL5iBqH1xvjageOJ5Nf5K5fskg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542166; x=1799146966; i=jonas@jonasjelonek.de;
	bh=tJJ3IDyWttIjkeukicdGQo3ddTz1jbkUVhNNsepYrqg=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mYl0t8aa1aCUyGfRA+7Cw9sdE5g3P7LTRHbbQtsoUdSOlHYLX6ddk2UtP/+RPKPZ
	 e2n2XjWYfjGjXJ3/iqIV2+QaGN2GjcpJ7xNW3AT5SU8DAr60YnXZi+kANxWl7mYcv
	 DWNe4vlQge+Fa88VUb3DLGAmGVFTBh4xpvmTWeIHEW8CW+Yq+TdkPRG+AmEKRO+X7
	 lkoPepZgRdPxgMmILAGr0kARsHP+2gMVCCxhmP4ZxZ3+88hDgFFCSZSYAd2vmhg5y
	 HqK3iDPkA2omFpemBwCAfBqIbfDT/aPkfpyeaHMoRPR+tD1alR2+rspKyNAP0xCVD
	 eHXtiAeduUIFfgqodA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M58zc-1xjbRC21jg-003sEn; Tue, 29
 Dec 2026 12:02:46 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Adilov <adilov@tutamail.com>,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v4 8/9] dt-bindings: i2c: add support for Realtek RTL9330 family
Date: Tue, 29 Dec 2026 11:02:27 +0000
Message-ID: <20261229110228.3051048-9-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229110228.3051048-1-jonas@jonasjelonek.de>
References: <20261229110228.3051048-1-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:sSToqWKHppPK6In9rAkxsP6n07St+URYDJ1mtKwR2Pa5q5Hwo78
 b1BnE0gIHD7TfwJmGBW8HHkxklGXvmVa7N7TDONNGLXmKq2IQZlhpCiZiyG9/m8+J9feos/
 72IKb7njYqb77kQd03UuQA12iutVAYp0AL8wdkIlc6ZQ6PUXkgFKSqBujniuqKzKHmt17LF
 bO259k4rkf8AQyNv9wNaQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:e2KGuK9G9bI=;kG3CLjAGthp+PMmBb/zJxVxAdvw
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
=2D--
 .../bindings/i2c/realtek,rtl9330-i2c.yaml     | 99 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
new file mode 100644
index 000000000000..2cd75a730c7d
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
+  The RTL9330 I2C engine contains four independent controllers, each with=
 a
+  dedicated SCL/SDA pair. Each bus subnode identifies one controller and
+  contains the clients connected to that bus.
+
+  The engine is a child of the switch-core system controller. Register ad=
dresses
+  are relative to the switch-core register block. The parent uses one add=
ress
+  cell and one size cell.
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
index 29726f9c0b76..b6412a4ce71c 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24947,6 +24947,7 @@ M:	Chris Packham <chris.packham@alliedtelesis.co.n=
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

