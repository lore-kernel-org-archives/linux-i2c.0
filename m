Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237597;
	b=GeaVevHWZDh9sBn0Q8v5M1Qnhi50gvnno5u1s7rF4AsfjN6ZIsnfnhzinb9Op8HLL+GD
	 XCRRTL+QtP+jMIE+oFhKTFQiU3JuCXVccoc8gEZ+r+hl4WkK4E/+wiq7W1xpsEmoRU0rV
	 LYNHSSFH1Y+tXwH05Wjfh9Q13mc8Ao1+ifuqyeseHwi7BQnWfeYDQqEjwpbRaqNt1HF35
	 5LATbAeHbxjX0aQmsAFZn7lBTSrnuiZWEVtplWUR8lx3z3JyhZLQPTdZdblJoJiA0yFGb
	 reC1aK8Dy8M+IS0lBUJfrxSY4AI6Kamd6kkjvgWsI/m8KcBQF6seLwk9JPJewQWymAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237597;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=WLrMV+64xQQCfv8+0whp3KkrgJCYY4+3cpXAxaer5O8=;
	b=Ye7g69K3KFsqXq5Iv6rAPLNZzsc2yLoZFO29Y7s5Oq6ZUoWPFBV1HRu61DetgwptXY4J
	 CTFKf4b9rLdGEVaWIB22Cvu2vNkJnCBzc82M0eBZp3T8YMCr8/LSx4j9Q6pjpQEJSGsXe
	 5JXPmmAq9mSG/7sFmUC2P+t1e3qhWul9uCTh8Sj+3warVKY8IQi+nReFD5jHk2l7kOaCT
	 h30COVokvVWUN0Rahlu3z8p4fwEgzK1+ypjlWrqY7yTAoKO9XVg2YsDd2G+SYDziHnjSG
	 TCSMIRs/ksBX1/8Pr5LRtlDxJXvUqLUgy+tRLAXo/3Mj0iaCv5Gw5DNXxS9PkTMpq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=PWmanEqS;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7432E606A324
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7432E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=PWmanEqS
DKIM2-Signature:  i=1; m=1; t=1798237594;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:fDkkXlosVNpslVHQDldKv6+O9tpN
   0xnVGVo+42aA5H+U7uWyoOgTMqTGEHBHpq1ArtGcb082Na8Me6JSqvnfz6aGAlcJiygwX/EytAm
   3svS5+RfG1kUS16P6qzgw48M/Ti7Rlc3fsb+7xnYvWUsuG3m9m6n1Jo6J4m1er6tn8lW4waLW3h
   riabbpYGMlzB1FOiNy0OZKZwZVyCLj7yxL29mUR9tb9JSxYEdu/kEcMD5TILrMDF6CdPuRM7fls
   J4VD9Vy+NkIQfqSthutRVdYY3zge9CXtG8+YgLcGjPscV+5qZ7f/SAbnAd4DPRLeS0dN5xSyfIB
   rum/IN5U5IDZ5Q==;
Message-Instance:  m=1;
 h=sha256:
   i/hf1FtkF74gwW/tOr9Ntdqff3RJq12n+r69Thhwhb8=:
   HHnv9R0v7ioeePtjJzogMQDvq+rRT8P6QSMaturQ/y8=,
  sha512:
   CISXHsCZdSWhpktc73+l7UCiJ+rk2umJJbOcstbOcRCsSLbwJApY0pSfJMKwQ1OJ74Qt84o2NWd3ss/6zGC10w==:
   X7sl8VfN6QZFLg7iAXeRpMXR+6vf3HlryUhOUqWXt9A4lDecRsNTnRz7RSJ7SZC2msDeOMOH9CZSdJ1oAHCSnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237584; x=1798842384; i=jonas@jonasjelonek.de;
	bh=WLrMV+64xQQCfv8+0whp3KkrgJCYY4+3cpXAxaer5O8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=PWmanEqSpISaoqSOaRNgZwPdIAfu+v4Ml1DsYJtipQOuffXhXGltM5hceZs8A5oS
	 Zga9fr1bEmnKM3TsJkI6RuqiEfdogz3ysVoaejcdB940uPjwXbWC0Pep1cPdwOjfs
	 A2hcsP1irXnfxbUrN93pL3W3dhVmvIvW49HnKyyP+hatbvmiezX2PhNCyzz4K+S+L
	 DQMqN8tDJJzVJlRm6WG/o96LFCvPLoKxf1KKhx9lzPumFd0CzZgg3f+x6HjPv3yYy
	 fDAQ+qjuoRILZLjU416iow27eVpcNMJi408wtRDGAWCVeOP0d/xXgfHt+p0hlPG2+
	 B+E5xVyMTemhI04nyg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MZSJa-1xsgMA2sB4-00YEFX; Fri, 25
 Dec 2026 23:26:24 +0100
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
Subject: [PATCH v3 1/9] i2c: rtl9300: select required syscon support
Date: Fri, 25 Dec 2026 22:26:03 +0000
Message-ID: <20261225222611.470496-2-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:vrGwvGI7uDtzBJlNT4AybrTkO/V/ZqvYXoeh3ukGi06m2dpGlJa
 DRwfPLu9vvWMMEb0ayqkTFzeSUTkid52dZcsrXHw2OjHJuk8VP45hF6G9ub2tc9Ej6RwqTV
 ikrqxMaKeEQoq8T2eRj5qNi+R+qxCdZqQcgDohhgS4VzoSFX/E9/LS9BIAywgcnZAqUk1qS
 h8lcHEV61ExNRTtCfqWZA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jFg0zPXTOV0=;fsuZbLRf0k24CoRdVP9p987ZOi2
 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

The driver obtains its register map with syscon_node_to_regmap() and uses
regmap fields, but its Kconfig entry does not ensure that syscon or regmap
support is enabled.

With CONFIG_REGMAP disabled, the driver fails to compile because the
regmap-field types and APIs are unavailable. If another driver enables
regmap without CONFIG_MFD_SYSCON, the syscon stub instead returns
-ENOTSUPP during probe.

Select MFD_SYSCON to provide the required syscon implementation and pull i=
n
REGMAP_MMIO and REGMAP, rather than relying on unrelated drivers or manual
configuration to enable them.

Fixes: c366be720235 ("i2c: Add driver for the RTL9300 I2C controller")
Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 8e54f24bb06d..ecaabffb7b7e 100644
=2D-- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1127,6 +1127,7 @@ config I2C_RK3X
 config I2C_RTL9300
 	tristate "Realtek RTL9300 I2C controller"
 	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	select MFD_SYSCON
 	help
 	  Say Y here to include support for the I2C controller in Realtek
 	  RTL9300 SoCs.
=2D-=20
2.53.0

