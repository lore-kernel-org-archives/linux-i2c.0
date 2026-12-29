Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542208;
	b=lMYxy7BH4NKDbFiYAXsxn1RnE1ulT5Nlz2gn9m3eCKENasTruvStxnVo1yiZHyXPts6+
	 L0wvKOXvbnmBLeGwJUSx963NhwwSUExtq96z1lKQj2C8UUxvMaYZHv61nIjMV6OuSl4In
	 uQO7uY2eR3AqEJW9Ir/IzRw96gfpoghuOY9M8e3tz9Gw7CHLazszkxagRKG7rZ5QG4nml
	 4DF7u9/qKqWk8D5eDBLkQjPyVUeXvDgKrmAyJ5xxikusXwEHZItvGBnogf0AW9tf/t36E
	 sMNgWOJQrp4/O6/50i7miHme/p6oubwahLgQRfDQT2MibUVU1iDIxdzlnW+mfRNlZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542208;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	b=es+gVyua0lVGDK2eUCArSi6lAWtv7qOAEBwcYrCRLetc8a141MLZ2TH3XxPL7iGwUXdT
	 JwgbavOpWohtO49lszomuIATpG1twm5wMMFcIyahqYQjoGYn98lrUoV+J8HzdSPaKUGy8
	 uwmCNadF2q4vasFd4FJYLS7xI2dZwL8IZiH6/MJNTSZoiUFzMf471wmghGQPAGrrBIxhC
	 m32UJRUZIMAJBfnq5nnZ8vsKGoxHRF+B6hQuK0d4PsXgzdRDw5xwGLTMe8dSK5B+KbD+u
	 6z8+U3Q2w2pAis17zClr1NBlCRpJapLexi3Z8ZLgchvPdQ4PzbJYv9ZqjsyLLQmI7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=COuX7LuP;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6E0606A335
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6E0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=COuX7LuP
DKIM2-Signature:  i=1; m=1; t=1798542205;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:1OPqb1O6o5aBaO74MPgly5ghdpH5
   3fAeykojXH49ARszVlnKsyaIG1EVrY9iYSKesjHbl9hCkulha8ULBnjTwfcJ/m1PATeIcSgeogp
   /h6O3H/n2f83w0zxGeBaYvpawTphRLj4Eb2jKm8SFXRv/0zAhMhOefLNY/ftc/XFuXL6pXi96sP
   dWLyzvGee4tghRzMKe+5Mh4sqoPl3NzPuWJTM9VgceF8qBxNDh4YoOYTL4/6nELDglL7uRiJ2Q5
   iGMlL+onKh2HZ/P4q5XUx19X9bORn2AoeGPqcDZ16V6JssAaPuBD0kqTHj41tzoGBbnNuU1Cfbm
   TAVvML5wfM7pTw==;
Message-Instance:  m=1;
 h=sha256:
   Wi8RHihbP1dmNxEIQgHK6jAOCLT+L3zvbcxDL9xKmI0=:
   SFRdB7j6waqbKLjZhnxaGdvIeyrYJIJVhvz7kB//bJI=,
  sha512:
   tHD6mgK5TJrRUtLDal01KaChialcloQraLU6PUa8poR21sCjrkDhTKoT8HhAP+3djFg5oWnLi0iRqjbaPctDFA==:
   ZNiCHw6NEp+1QDZyrtVndqdON7EBF0+rxwUQ+ov/S0JfU3N2OxY1S1UsnjKRYx0NVkpD/r8aWDO46gEMyafECQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542164; x=1799146964; i=jonas@jonasjelonek.de;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=COuX7LuPCIEL7wGOu390NalAZsqq4AVNOa8k+3WZXvBuA9H2C8BPVKlGTaLjkFkv
	 LqDb0RRdHKQLyRucwaDHceWcYbQz3uRSpIsxUmYwpezn86h/P5JXSr/h4964RCNdI
	 y7qjIUPwCP1gDn4ttXDqmgBQ6cqIHhDV+36sc4DtDfrK0gsikj3x1MPdpuyhof0t7
	 L3eXhvdQu3vgGk49FP2RKhC3C2dubYGwm+q0SCnRBrYB0KvIXYknoUI+YrYSgYxI4
	 I4IssMmVZN+ji8Z+RpMqAt4p1rGaxgrW6rssVhbSeR2TwzI5qs3XUI5+DHPAimNuZ
	 5d7cdrsk8a44O1a+Ow==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MZTa2-1xnXIz3MoQ-00YCnf; Tue, 29
 Dec 2026 12:02:44 +0100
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
Subject: [PATCH v4 2/9] i2c: rtl9300: initialize hardware before registering adapters
Date: Tue, 29 Dec 2026 11:02:21 +0000
Message-ID: <20261229110228.3051048-3-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:KTIdyYYhGNXeXyzJL4PKiemjurO3acFrVe1H2b94hiq8B/y5ZEo
 g0DV20w1eDRu098wue35rtkx/hNlhTYhZxRo3s5WBCWHDS/vMjNlxTofDjbZHs0Y2TGgQGu
 227kZwNNm5V2mE7hxugl0pvvm9QmoG6pWqAZ+exsID8MHRW3GareleeC0U4/PJ+e/foTms4
 IbcmByHEumLVYDR6gD+xg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:e2+Q6Iy8QjY=;m50ZVacwvZzKsV+FJ+IU1p1dI11
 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

Adapter registration can probe clients and initiate transfers before it
returns. Calling misc_init() afterwards leaves those transfers running
before the read-format or clock-extension setting has been initialized.

Initialize the hardware after enabling the clock but before registering
any adapters. This also reports initialization errors before adapters
become available to clients.

Fixes: d5b4fd6ed8ea ("i2c: rtl9300: do not set read mode on every transfer=
")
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

