Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244534;
	b=WV5vlEYyGhN+MN6H3IyRP527t9RNVH4cC7r4/3b0W3FXHiKHmseknCvw8ZR+gsid/jkP
	 uWU4qkKsEedJ7ij9Yk4XYtBo7hZoxmnmgYy3+/napcapjo0QdsntylVWonVoZqYkqHPq3
	 4msXafS/wqXNtcZBNmKOIy/wV/R3hozPCpKpCj7OWaGGf2xDT4Gaov/JAqsscyPhShKLm
	 p3mXkvm9PsVN3c6fLUtoyh7CR+bxAM+1GIfPsvG0Y/z0ox9ssBrzAB1Uu5ouka8J0YH9Z
	 FBisMMudvMHozIPhQ8HR1t2RoD7/4n5E8ziUnoMOqnHU0/CXe9/vm1plpSR7Rd/ExRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244534;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=nEO0Zsh0/bozTS5363eURNRfIGYXkKtd4YsbYg3hg1Y=;
	b=VbIp+GqJmQ8B4PPRowpQZwJRSK9sOci2kpieRO1Tmb2HgBoI/lNINM7gJcrWWdiwJi93
	 T9nVo64xn/4cpqDSUhIBcb4zmgf3NQmmHW0Gp3tV0GuqG8M1KGJ+RkU12cF7iu6vWVf+t
	 y85otdzk9rljuRJ/ToEA1VNXvxi8ZyWWryhBq4JeKsvyTFc8EsT3Y3o4OUfLH2r/VsHS5
	 XthA2wQMsPJPWu3xqxRwKTosIou+qnysMK0NrN56gllEGRcE/HerMoiQr+os6FiIjKhyw
	 gtsuga3Lndkp3Q963Avrs4w7+axHKrO/tsQ0PC4Qf6qf46am9Nt7ShGy8w8wMR4PTuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Zv3OQ7Dp;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA02C606A32C
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA02C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Zv3OQ7Dp
DKIM2-Signature:  i=1; m=1; t=1797244532;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:HHt5+X/XF1R+DIOi2B2BFpjyunvS
   Wtfq/0fC/HOVedQoiVrTBWo+LzJsfk5kM2PHhfDxws28cfj14sDsRJ2UuOcqeRyaNgiqBXynRQ7
   5DLf7taYi0QQ88zgW1HobbgfzgUdeBQjPnJzOjbLa4gau8EnHArDi21VCADr7SrmjzIu2IIEvAt
   J6DQV0vvO3omg9Fk8CS0woxnLWMPFsvLv2tedMSLmefKoeLvwFl00H/gKAStrSyVK5a00jfFKX7
   MzVxTOywR24MXeWWJSqbPGKd7M24mOuoszHcmMwxkYQ/+IeZyB/LTj+MCc6tSqF9im/VHX+ALkc
   2QRf43B+OqUlNw==;
Message-Instance:  m=1;
 h=sha256:
   I1cpsCKGOrWeERrqIHFGeoVateX8Msvkk4PJ4sUqCKw=:
   c/oUEQNyI8GAeT2RiEHV9CpDPggDJ7xn9YSKRRBcPOE=,
  sha512:
   RPnLZq0DT5FnDwLg6GIvLJIV10VkSv+uUGmLizIvb5UjoJnkg3fWabqE0/GaxWzBlwU+4AiwndF7inXJADCVKA==:
   /xHtAIzxSpiigsbmmdRA6R266w62PRYjOLDephD6mqpcszYqyE0o6fz+meRwRqUlk9TsIAOEllkBk9aZTM89Sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244496; x=1797849296; i=jonas@jonasjelonek.de;
	bh=nEO0Zsh0/bozTS5363eURNRfIGYXkKtd4YsbYg3hg1Y=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Zv3OQ7DpJrpDgkt48adoKVrX2kVMBrctuqfHOre4mlmI6LAQu9B1C77Zq8NTpW1o
	 wqy368LNIaGZXop3rYA1OaDZBWYRNSuXqeFW1fpXx9iOtI8K+Nzw9iRCwTNxpZncu
	 frcY6zQ3Q/BD4k1WwNy+MpVrXklsS7On/SPveIdWzDY8+h+deG+WoOORLuTKaHIQj
	 QMQVgxawz6Vg1nstEQdt1IZ6C7dCZJOy3VzXt688FLHjsmeoYWtbZno9BLeNDUBn9
	 dKjY7Uq0DvbYPFnaS3sjGkeMtU2oVPHxWKT+u6nj5y0u2DnbV+qHm+Dm36aUY5q+g
	 hg2huk4+aF6SxHmmSg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N8GdE-1yY5zs0yzw-014GZt; Mon, 14
 Dec 2026 11:34:56 +0100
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
Subject: [PATCH 0/5] i2c: rtl9300: add support for the RTL9330 family
Date: Mon, 14 Dec 2026 10:34:34 +0000
Message-ID: <20261214103439.870334-1-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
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
X-Provags-ID: V03:K1:h04IvgqEMko4S338Jp/bDy8C6PWAs1pDXQDrTsDAPyy35JtLmD6
 bOvEPRl4Y3vfhf5iJZTi7QqJ+5dlzSKhfIhfbXLg/EGKf2tcRwcLjfwoUCJVQMjJYWAZ6m0
 81/KJB5qJP4Jy2bSZTezSAaqoC9DKouenOUcJdPfgD3BfPlJTbCPicNRCgo72DbtHWLk/HA
 q4EbbzOoCVe1pRatY83Ng==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VZl48A0KEbU=;Co/HDxlzzUWGx9a/AHdRyfn2Kvq
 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

This series extends the Realtek I2C driver to support the RTL9330 family.
These SoCs have four independent I2C masters with dedicated SCL/SDA pairs.
Each master is represented by a controller node with its clients directly
below it, unlike the SDA-channel layout used by the existing variants.

The series is organized as follows:

  1. Initialize the hardware before registering adapters, since adapter
     registration can probe clients and initiate transfers immediately.
     Initialization errors are also reported before exposing adapters.

  2. Extract adapter registration into a shared helper so that both the
     existing channel-node layout and the new direct-bus layout can reuse
     the clock and adapter setup.

  3. Remove unnecessary casts from the OF match table. Its data member is
     already const void *, so the driver-data pointers need no casts.

  4. Extend the binding for the RTL9330 bus layout and clock frequencies.
     Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback,
     following the existing RTL9310-family pattern.

  5. Add the RTL9330 register layout, per-master data-buffer addressing,
     direct-bus registration and clock configuration for 50, 100 and
     400 kHz. Propagate clock-configuration errors and allow the driver
     to be selected under ARCH_REALTEK.

The existing SDA-channel layout is retained for the other variants.

Tested on RTL9335.

=2D--
Jonas Jelonek (5):
  i2c: rtl9300: initialize hardware before registering adapters
  i2c: rtl9300: extract adapter registration helper
  i2c: rtl9300: remove unnecessary casts from OF match data
  dt-bindings: i2c: realtek,rtl9301-i2c: add support for RTL9330 family
  i2c: rtl9300: add support for RTL9330 family

 .../bindings/i2c/realtek,rtl9301-i2c.yaml     |  75 ++++++--
 drivers/i2c/busses/Kconfig                    |   4 +-
 drivers/i2c/busses/i2c-rtl9300.c              | 176 ++++++++++++++----
 3 files changed, 201 insertions(+), 54 deletions(-)


base-commit: bf72315b0415cb55cd9b266c4e10950141c4fc9b
=2D-=20
2.53.0
