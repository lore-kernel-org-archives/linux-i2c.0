Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244509;
	b=JGJ6QWzvhg/cxNdZ+Sr8eppBxRSw/tuWG/Ck9htOoXbBYvDNLNuO1YoKVyQW3shPascd
	 OPuBr+cl7vn/zxV7pYu6DvFMMPUkIFdx+g3gJAW5bQ6RXwoiuS0YvIbyKyD7opmL5i2WM
	 ujwRS7BGLEsGZey33TJoJCZXe5Pyo4cCl1jd8DO2I0nvLeasiThE1lVRBfHqiF/G0OjQK
	 X9+vAQdys+OjlHQPulAUDN3lvGI9xf2lWLKqaki4vijTXfIyK2QdC5Gosux1lSvstnsGP
	 +0pmkkR/SXJibYrZ4US9kufu/1koRu+xoGZlLR/gYr4J/e7DD2JMA0OnyiE53+E1iCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244509;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=DPedSRqvxfMSKUFoPElKBI/KjgPft+jtQCp5dj+Gw2E=;
	b=eblMj7UyJ0/bH4KgJS+MhoRJVBjBmyukMNlp+smB4214xUwsbw/qaajGSQJBj+eMMm78
	 6s26ZxeaN06JDs5v5EapFDhkhrmPWiljEpEskwyFLVtnovFJ1D27aoAP0tvvv+8eAz+WY
	 Wjuf89vdjjiiSAUxMw4Ha+hS7FE6/4oSzoMjdD/u6RN1amCz9tn3vHjxEfTL8JWFuUyyN
	 AmMg+L/vkeBpv0M7oGcAeD3snbtB3o5sVhfvaEMaJH4H/xBNAt9bNAN2qOuuZXdK2hEO8
	 L3LJ/+mHM4UNOWoVInbEm6VzL1mGgAsVd5YqgwA+/DNxN61vvKR6VV8xZ8Xc8EpZlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=i9ZxCe2q;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E5F606A331
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E5F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=i9ZxCe2q
DKIM2-Signature:  i=1; m=1; t=1797244506;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:txN572YB4OSzVzwuGCQ8nmCy9/92
   TaizQddX4wXjIlXTDEtKeAujOCXbGUUNSafIetO+HlJJGi1dcR97bGrkU1lWqD47JuHPLwQGEE4
   s6djR5kTaQiYLzZJU5UrwWKsKw1aq5mUvlvv97DlzQ2b3nZQ/lf2y5CDvqlhpgwenlZvLweDCEc
   BjodqHYo142TigeffMzd2zbmhT32Kzv26Z18uyNynk00bmRdBXkl4Oi8a7Tzqfhc8lU0Po6u5OU
   Hu5yYB07w1pylBAgx9hVf6N5ITKXYZSVqNA21oPlBEDZU83r4ETO4/v0TtoCa+xrVQ+kKjbk5re
   9lIETrY/Ygo9/w==;
Message-Instance:  m=1;
 h=sha256:
   1MaMa67ZdWliuFC93KL+M5LQjkQb++Be5uXfagCpzP4=:
   Wg7crt8hWOj+9bNwQ4IwXD7y7kFxWTzP/k1X08pVOM0=,
  sha512:
   q5Jy9jtnmgu6iHmOcgd/W9g0i/JkCX+XMJFqBGJEF89BhJtIElaxeXXyYkbjWirgovntK9wkB4+ukjVqNs5z+w==:
   tfFhOeObBxy5higXxxDYQoKbENsEA4lLz58pn/7l3SQve7vO/G/WBhIrPGPYP18D/CvfNa6vB9OjNL73FWBgCw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244497; x=1797849297; i=jonas@jonasjelonek.de;
	bh=DPedSRqvxfMSKUFoPElKBI/KjgPft+jtQCp5dj+Gw2E=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=i9ZxCe2qC7atXKJVSw3fynp3i/sEkyxKy1sHawr4lcjF3XzbkzQinsHedFMZbVhU
	 AocBGse0ry8ulc/HM7TCkHOckx9XRoigr3uiwq+opKqMGdOWd4a2w1QD8I4/bpU4T
	 RNoPAteu+zSO2zLJP5v+/RghZsb+4gc6gsxu2L6Q2JCeGGQGFdHoZj9avuLwo8pBw
	 ad8we6HJfxVCqaOYvN4+Z/MR+3QgFpAA1D7/qSPma37hm7AOqR5SbrsmBr9KKl2yv
	 uX0lghPfRR1pTvR1g6o6kwVV41V8fYJwzZZ5NqYyflTSg4Lo1iObMUFpR0eDn0qpO
	 jw+tLU4maR+n2i8ylA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MIMKq-1xgOuq2x9g-00EMHV; Mon, 14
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
Subject: [PATCH 1/5] i2c: rtl9300: initialize hardware before registering adapters
Date: Mon, 14 Dec 2026 10:34:35 +0000
Message-ID: <20261214103439.870334-2-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:HjJKpdj2OHfvT63w6dTn+wvBAdAqpTDGp35up0oTTlRaMifc0DO
 Utl6CWIjZVuo2ksqeqkPiTEsvJZJqL27w0Ge2G3d3n9s/cf5eVDItP0uQMw+46U3SVM43Bf
 yGj9GW7bfzv7UJuiB0AL6umh0KeHHJxKzeL9ApQxz3pz+aFRVUOAf/g0O1iH+TQ4dHB/TEJ
 V4iWuya8K14nDQ/OdZKow==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:1dQrph+cBgI=;oNwIjXGbsO2ePghTv6UOzB6Plo6
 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

Adapter registration can probe clients and initiate transfers before it
returns. Calling misc_init() afterwards leaves those transfers running
before the read-format or clock-extension setting has been initialized.

Initialize the hardware after enabling the clock but before registering
any adapters. This also reports initialization errors before adapters
become available to clients.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 1130d241aeda..a9570a37b87f 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -522,6 +522,10 @@ static int rtl9300_i2c_probe(struct platform_device *=
pdev)
 	if (IS_ERR(i2c->clk))
 		return dev_err_probe(dev, PTR_ERR(i2c->clk), "Failed to enable i2c cloc=
k\n");
=20
+	ret =3D drv_data->misc_init(i2c);
+	if (ret)
+		return ret;
+
 	i =3D 0;
 	for_each_child_of_node_scoped(dev->of_node, child) {
 		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
@@ -556,10 +560,6 @@ static int rtl9300_i2c_probe(struct platform_device *=
pdev)
 			return ret;
 	}
=20
-	ret =3D drv_data->misc_init(i2c);
-	if (ret)
-		return ret;
-
 	return 0;
 }
=20
=2D-=20
2.53.0

