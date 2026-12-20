Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809006;
	b=Ym6Jldvft1f5ay69N8dNC9okoHrpdUora2RTKyo3YXN6Aj6RHP/YeV953NbIAEcKKg1P
	 mOBS7J4phNKAzi9INGMCB7K+9DVYAtKxFfao15otAQNTaa4ziZWDAnSgpzmyz5HF+95d8
	 kL0Ckv6UO2bSnwI4CDDkjizc9Ro4Jn0U7pyJJ9w9N01pDiiVPb3wmRip4czxuZ44Clufr
	 b8gdSX8L3BQoZLW0eZ2y/XnM9tAHd0woFE8bRHbXuTP3fRcyW3Y1DDoErgchFK/3GFLfi
	 r5ltPUrHAchBOC2EPuv2NyhcXXXBp2AJ3yiwrUyiwbggJciKYeokQIJBE0GMgt53oJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809006;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=VY2/Q5bh3CfOcSbTlsfSxLm/10WL5pXmk1dv+ZDvyjM=;
	b=rfDS05a8XCTeyizHnvKdwkEvfV9bfdxXSHI3PnRBteZo8ngmCgAoRE7NPWuENljYKVUl
	 yM0Hqef0u9GYlNWpuCxKhAfwVpv3W8/v+Tn05ICrAkXQKYkvQCBez6HCTAR36pRS442Kt
	 nwUJwjJcZdwv0qc7h2t82U6gMjwuV91oZfyZDEMb/k5iDOe2Npc2kKQ/VQKOPCDbAYqme
	 IicV1YYaxs2DRDpcqFNy9TaIOog0iPOtFz8GAYXDxRGAyMWVXeg/eZCwpV3w7SNNl3wqV
	 Bsci+P/F877NEjZAEoUePWn1PbXgW6O3aWNpl02dHBz1gsbNKG/iSxbU9Ke20yJHMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=aMntQSmk;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0187606A333
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0187606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=aMntQSmk
DKIM2-Signature:  i=1; m=1; t=1797809003;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:SnYnGFeB7MVL9aNmrtX3EHGhlEmu
   mkda+VDImTbB4wiKFrMSnpQTfMcn69yVJTWtdfCJB8a54P2vAKjsK5sgQcjKxZZl+Y0DBd+GwNG
   3fkoPiKKrVlsz+I0ehUfMkuW7REzjSU3f4nODm98KLoStqEn1nc1MzKefeuQqRFCxD4O2mur4qF
   7KoyS6HHkElFKnF8bjpOU/hN5ElbfEVwNYYtloKNujzMTpsHltMNpWdFu4HTQC+QjBnCtBihUsf
   q3meNY1Rmr33L9f5JAJXIV788A11HHBrCpQNVyY3qSDYucKNJmk0RCdnDhT4ZP/mtzJasX2X2rZ
   eSo6X58g60Yitg==;
Message-Instance:  m=1;
 h=sha256:
   tDkF2YZDaOTCloYKpsb0BelSfbjrmOgCp/arLxCPjF4=:
   iVsrs/fXwGFQtRPNLLI4yFyx2X1yb9dT6FP63T5wqTs=,
  sha512:
   RDXgFA5pjrfKcXEek6MrnAzU/2pdPYXRN2yIFLlYNNktuss62lojDn4q/KsKl8rvJHyRer255R4GFym1mdNckQ==:
   lH3VQXMXQAd/xUJRoFzznVwiKaLfHBheBW2Jdt55euRYfn/eXZ1J2Di9Pj8JVAfIQ1XPNGbxmMpj0+fmwFz3VA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808994; x=1798413794; i=jonas@jonasjelonek.de;
	bh=VY2/Q5bh3CfOcSbTlsfSxLm/10WL5pXmk1dv+ZDvyjM=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=aMntQSmkpS0Yy7/KCFqXehr3XFCFmS81EfEYjAUqEuZ4iB1YNftgxHgHfsmpHsnp
	 ZkF9gJYiZPZ9eU+EQGoY2hRq/xgSxdwisnvbKImtePdyXmZ+ST5VaHKHlEGBiyesB
	 FM59nPprsc+9Z/6BiASYTRP6m1ZmNJT3QjEusTMvtFJIewKj2Z0HvQJ7rE6rfoJ13
	 gO2K+5qV/4llDUaavcmykNuFKHXMuuNgTNIelcNqQkiXmUPUd1Wa81oAEj+5dnSne
	 y1LwOXVNFCbmZxuKdGrxQHqwlqNeOnc7k+UUPiki4eGZ6D2bhVlnIzEsB/DBxYm2E
	 uDcGnSjLYnF2dM+nPw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MhFpq-1yJisd3tS6-00fy3E; Mon, 21
 Dec 2026 00:23:14 +0100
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
Subject: [PATCH v2 1/6] i2c: rtl9300: select required syscon support
Date: Sun, 20 Dec 2026 23:23:00 +0000
Message-ID: <20261220232305.2548219-2-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:aqouxf0RAZZyNHft6FamTO1Ni/4EpsUuWbSbCqpGqRgqVNrihve
 cJpof4fRcjWhYgMthscyGhKEqn5CZUMa3Xc8XLSVDHLZLeBd8hrmOCZZo9jstl7P9Pp7X10
 Qc721ngCYqs3g261SOuqipMew720L+113W3N3QQpvPuQNMMW/OkWmPgdlGEY8cHChCYJMxb
 rSnydzNUKK/RUfvlMvRRw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:yq72JEe2bDQ=;dSjjF66+CCmtD57OnkqKB6z96HL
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
index cc3903220daf..add0e4174b06 100644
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

