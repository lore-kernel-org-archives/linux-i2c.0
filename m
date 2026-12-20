Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809018;
	b=ypcOmEx6Y5IBR7ZYT9ylXLW+60+yrG9/pK4+gON2gX+1wmJ9rDYB6lbUPWJa7qSSpU4j
	 UugE4tKmY4vTcQc55KvlgUrALEJT+zb/ggP2t+9abOxsGsLaKns/2Xl77BmslCcjnjgq9
	 X62sekv6SMLDpSXeRsYFLEnftix2/l6uYxx9KDsJxGnV023ZQn6bkAq0Ga8Byqef/UUwS
	 jyVHQAUEIDhC2z1r7Bjbh60HxCVxp+1KYZ+eAWFMyt51L6VLGWDX1tSr3EMjpx2vQbXwt
	 +qV4at17yeHvIgqs3e8fIGuwHGHNyxrlnmGCl2+fOkm4A8OvtJuqpMePEkUgRFYpiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809018;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	b=GpDSq2aplXNqWK3alXvqG9DRnhIOdEJ2Efuh+P+azQFEzm5Sn526ysDSpwqerrceGsW9
	 VvZRIevaEblRTIs5AwVn649bQFDs2taJybMQpdUbUOdNz4y1QEi3pSZuj3Wdt3rWp8nro
	 Ev9dKBw6Y7dVVUoCP1orVVE/Q9MEac+VB3G+eBdJFH39lgxPllSOrqA72Vs6OnbWYPTmL
	 Kt2LHYaISZItFHjM9ZNQEfNPwfhLQP37S5ZfE5Zbk1xYVbQQdCYVzWlJuG7bcLMqtpaD7
	 3QCdiTOtDhgSPkV82ENWaIuesL9wey2cfx3gY0B+Ln50/CFAomZNxydOsIP2ebQ9u/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Jpne0KuH;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF326606A685
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF326606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Jpne0KuH
DKIM2-Signature:  i=1; m=1; t=1797809015;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:QIusH4D1k30SeMH6E8QetzYhQqcA
   M/qncqvx7jvS2E1qD6DcuTM0/uJtJ26iFEvmO39IdVRsn7z5Dfq2AUggjO3crWOvrILr8Zn3bx2
   aCJn6Vtx8XUPNhAQ24sF4ej69tMpZzlwBLYzOSvYvjlkjVd5wJDOZePLYqGEXsfBiGI2i+A7HEf
   xZ5mfuwDEpVvg6eNfGfRXMg7+J7cZYlkO+daBpgn/HhG1h6d8Ag17ehug8A+qnNwKdvF0ltquv4
   +ElHRtrXDcxw/gYTEpS+nn6cjRbfSiQjpRIjCEF6DT1VlJR4eQ+UfX8T8lPbB1b5wEI3XSJG/+1
   25NSc4NjDpTBlg==;
Message-Instance:  m=1;
 h=sha256:
   WQws0sLPIlThc899QZrTAWe6U4rfq6uzBTMyi8CFRos=:
   SFRdB7j6waqbKLjZhnxaGdvIeyrYJIJVhvz7kB//bJI=,
  sha512:
   3qeKfDtCn170tQlGGbDuuqJ7RW2LFmOI+c4wjZkw+cZfiptXe+HEgd7xC0Ad+i6IrlNsghmuUFyxb/j/ky2ssw==:
   ZNiCHw6NEp+1QDZyrtVndqdON7EBF0+rxwUQ+ov/S0JfU3N2OxY1S1UsnjKRYx0NVkpD/r8aWDO46gEMyafECQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808994; x=1798413794; i=jonas@jonasjelonek.de;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Jpne0KuH3vCwloENsCS3XMOXOq5kVw8OTYi4Cf+sx1u5qgyYio3lZ/aDFvRc3SUw
	 xC+/34hZDLOaV2bmJ/7lDSsSa6xLHgs4wAujSZM1a7zGpPg5I5pZix+tzKTp0ciwK
	 kfjBAd5UnPJg5jihjdd5vBfMqPCd1h0t478F58QMCPdtFM78eKOoepWNFljkpnEnK
	 2HWqmirGK/Uu3wucQP/XfgvIXxAo/zJ9i7/JwdVFHcOCZsgIME/yztr5AqCNhInBg
	 FdHepjyQJLl0XUDuEyykTrZGf+XoTkt3OaXaIUOBG9sXOnoidGLY1rx3vz1ukYBt+
	 cpEwlhZSEJQUkl4xmQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1My6xz-1yaRJt1EuV-00wnPx; Mon, 21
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
Subject: [PATCH v2 2/6] i2c: rtl9300: initialize hardware before registering adapters
Date: Sun, 20 Dec 2026 23:23:01 +0000
Message-ID: <20261220232305.2548219-3-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:1qsqiyJ+pHat8eiQwYxrIvV9RrkaN6YEb0drGnEJuQCZMb6mxaN
 Gfk9iPcxHTlChepFfCljjjCzqm5tw3zygra3VjWtmC+tdH7M4bB8BPfbQ0mgl4RGzhkCwRG
 +q54fiBggWZOOD3F6B0NgUIVXr6w6sUz1EuVNzGCQNjBAK2QfFqS2ltTl/QzxIuOa4WWioh
 mFkuFvGZOS1riuJnj1E1Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Kn84GBLJ65w=;iE7HGRoOMGt7+ew9m5YdjVbQXT5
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

