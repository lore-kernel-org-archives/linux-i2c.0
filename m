Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237598;
	b=G3EoTUeuhX9H0ma+iwlDB/7TEFeTvATe853i5F5rRuXJlv+aiwWgkIgvI92F4MJ4INYe
	 8RmlP2dXeGqOodqGueLxuDVBspF3lnw+0SIMf758CcHnxfsYh+OrZCSEkNOnGid8TEc0V
	 RI2KD0H/9eUEzNtSq6BI6vUSkV+8rs35vJ/Eqn+CCFa/HSiXZNPvYehdrHh9L5nN7/3yU
	 eYMWS/5i/d6GXFFc6uWh3SS1zB00axxXTFCxCRId370Vdzp8R60fuXZ8h3mrPLTdcXfEy
	 V/RNTFRFnnGW4jwxlGimjs6FOvJyXdif1xKjybUCH0ExzUzenmtahWPNacapCb1zGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237598;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ejcrTN4rOEDxRA77TaGp+1rz3UVLQ89dikxhIzlDnGk=;
	b=qBzW6g9TF7CNUbdI4x+C3xVEI6o7BVoP3c+ytGySqrKdsxbVU3FFidDNtGbdXS6HArTg
	 kQ/QO4cZLfGuaXlPhSX8S0BMXhewScUHyKAgMR327zN5ARfzilQaBWDqGtLnjinKE4F+q
	 9hq1KsL28NHGTG9FWfgZI0itR2rIeomOiOJZW1il/qzDG1Z9ZDsfypwNw+TjxaQakJ3Rz
	 CQM9stIxdNezcp3okM/8d/RxESzF57rBdKz4qWRxja0a5NPRFcRpaws2snpHSlneHBPZh
	 DTcPHsAeni1BpksvXCOaH2lbnE4LI9xDAul4wszpsRwqtSCct5Fxssw1/1N4sAD4zpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=gplwwjvr;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8B1606A339
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8B1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=gplwwjvr
DKIM2-Signature:  i=1; m=1; t=1798237595;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:i79aSXI1SJC0zI3IJXJqFendMw4N
   Bph6tDuwwiVrSoXSulrAJigRy1UqA+qNezcF4vNKPWSDr0CeHcd2g21P3zp0SS0KA4p1QekbUxh
   dGPUIrC/q/lvXrqBZxs7cNUU2uQSAOKC1Pu4gHaiKlhj+mM3v9e4Og1/VE8D0b0wpRMw/gGXCQa
   d+QPvHlJ2a+Bsp1y8d/uMXltEc65hyT+169HnSi8zKfkGKxglB10mqbNjcrJ6ADqC/dlgNUQOvn
   NY2aLODMihS5F+rmwt+nzSUC4w4On3F1QGaL74jajw5gLik3tch0mzuUFwch7ZGpvr5yuvsfyQN
   CL2uHlfQiv65IA==;
Message-Instance:  m=1;
 h=sha256:
   hHOYC/N4uE1bnGskXizO1tCYF+PuGYR2YiMphM76MzM=:
   FeorXexiYPx+6SrgvNgOVoGj1GhtVw7i1AFAWkG5ODY=,
  sha512:
   9aV5GZk1Gs3Cp3xHCqDIrhYRkUD8DzXEtcl5p7HXiQU/5hSikSwLZyKyI97M5m1S1G+6XGM6cMVwuiwEuuay7Q==:
   JEAH8AKK0QV0eTcXmL43Sw/yMgT6n7WnZB6J7o90cRS61G/KXx01hHyRe65oPBaAZqia7WLZLseP5X+fWqundw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237585; x=1798842385; i=jonas@jonasjelonek.de;
	bh=ejcrTN4rOEDxRA77TaGp+1rz3UVLQ89dikxhIzlDnGk=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=gplwwjvr4xPF5AeQBXsqbUO8xGNLEa7ueS6XtqL9HxnuVmPfG1tpnidz9WZP6j9l
	 9GzN6lvd7yTHGAhNIik/SSK1Pmu2hYjutqj5RHRkJgDPxkiNSaU6we9uP7838PX1v
	 e+SpsYs9pIwUi9+gF62qhjaaWRhb7BH8A0CN35gY1yEuZV3kpuUARqYWBhKgXm9lA
	 OEuJ2ZmMecPEdN/YE5L/fipBSzvh1aZ849trTWjQetpEiWZ8T+Ef5TWp5ZLlnIceW
	 gM00ZxXBvS2vbxd8xkcJE2rehU57MuZa2M3ijjDLi+S9nJxpmLRUG9l/jfdPIKOaN
	 18axaeQrc1d9Qcu4Mw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M3mHT-1xgwl821w3-002UTm; Fri, 25
 Dec 2026 23:26:25 +0100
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
Subject: [PATCH v3 3/9] i2c: rtl9300: skip disabled bus nodes
Date: Fri, 25 Dec 2026 22:26:05 +0000
Message-ID: <20261225222611.470496-4-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:xj14cmJTK+7PHHHzX1wc/rEAYCbjwqGkFipd0s0VN/Otj58wQzJ
 yhllf1fn09j6WinPtkIHsQiQ1VBQi/lVdzP7L88k/g2PMegBWiDMEfQHwtIZRhNOEans6wn
 n5IU+s9fHWzz6s3H7p2lMfonZrp/98RafXQhFclrSIKEA6t8+c973QbVjtHzJdlUqoMgIpm
 VLJH6CBoLGv/TEzwAdIcQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DYbSA3WAY7U=;qS76SQWgaxDELGoX8RDo57Ww221
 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

The conversion from fwnode to OF traversal changed adapter registration
from visiting available children to visiting all children. This registers
adapters for disabled buses, while device_get_child_node_count() still
counts only available children for the channel-limit check.

Use the available-child OF iterator to honor disabled bus nodes again and
keep adapter registration consistent with the channel count.

Fixes: f6551f7861ac ("i2c: rtl9300: use of instead of fwnode")
Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index a9570a37b87f..d7c89024355f 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -527,7 +527,7 @@ static int rtl9300_i2c_probe(struct platform_device *p=
dev)
 		return ret;
=20
 	i =3D 0;
-	for_each_child_of_node_scoped(dev->of_node, child) {
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
 		struct i2c_adapter *adap =3D &chan->adap;
=20
=2D-=20
2.53.0

