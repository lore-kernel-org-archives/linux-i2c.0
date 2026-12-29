Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542181;
	b=AgS3WGikaU6BLa1DgaRxT2q8VuqzGz4o4wWtFPGJOYfk+fzpLdIqcFsMyiXFbkj2wUNa
	 IWXSjHgjWtSJga0KvK2eLjLlchrYzB7KmoiJgkQjeIqSjY5Eg5N481jFw+8hQpxTdAi6l
	 gFzRrBeO+0x9Q2SyJEm9xEnwmeYrsOP0GrYLJb9i4gNKz90tU53Bl/+s5qPHhdefKfpvf
	 ighFPcwDnJaw8XpOxaRrsRqCfene2jm+iEVBIEd2wc4xmHbf8INBUCTzyINNi3B66qVSO
	 hy4zK3vy6BjCHqGJWYK53ZoVYms+nYad/kReiyuiaK07k5xUOYqARErIbQOv1uWb5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542181;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ejcrTN4rOEDxRA77TaGp+1rz3UVLQ89dikxhIzlDnGk=;
	b=4VtIW9d2+xpjSCE8uz99TiXP/NSqMdpQ3f8O+LCCNUW/v0nZOiYO8bBr5kRBNAWywwZN
	 ubIKsFibAhiHcVcdVw8ZKxNRNfg9HDSDqmft5+PT+Rvi1d/0Mpt14lutam182n/8PztrZ
	 tXmbYnjdgMLGAmnFbDzyOkhWfFcTzWwm9O4jDFqssXRxqzE5FAj3WMsweCb39oPwyqlaV
	 qRU8/9iEfxRTGYKzyH1KJZx82sEoDuKGhTrCBKSqlnnotZvAkdQnGfEhYzKCDBYp1exLZ
	 5aSx4Ep6nXVXzvtOCUvFPE4Y+yEWiA0Axho6I55wvjk+ggbW0nxTEBsPYk6kaYHBbWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=DPWJ3ftc;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7D6606A691
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7D6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=DPWJ3ftc
DKIM2-Signature:  i=1; m=1; t=1798542178;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:kWolkYDi4MYSHQRFvQDYhwd/f/7f
   9wkaKEHa1ZfMQL/ffI4GZ29MQDuTM/CPaxmtayx7iRhWm3JkvOBf3Ku4FyXvZM4+dH001cpG0r6
   Zn22Ghy+9/6RYF1RZolB3+/LmBM818KKKOYeM5mBnUgipFBeoOks55VggS4cpMZ1vvPV7CpfI5z
   0mL7XcXBt1HQO5t6vLpsyMkWBNxm9bC/mpHZDPTzd1hI7nYOGvrPWn3RKisY6ZJfDM9Odkfp7//
   hxxP7lJ75FczVzCF1C0v4HfimkSA7rM5/FCZYKtfoaG8M9Tl/ipCsKQQrOZJsCx6z6NA4Fm/df1
   /Vqp2yT9kBHv3Q==;
Message-Instance:  m=1;
 h=sha256:
   bjCh42cMeukowrN/2ImQgS6pzF96v3Mc3LWeysYggEo=:
   FeorXexiYPx+6SrgvNgOVoGj1GhtVw7i1AFAWkG5ODY=,
  sha512:
   y+gEIXXGhfT2Sf64/rZoTMgyfpttLe/9uVdwtPY8+aBDFWaGenae3bnClHMaPJ+UKALuc3jqChrBQOalmJwmRA==:
   JEAH8AKK0QV0eTcXmL43Sw/yMgT6n7WnZB6J7o90cRS61G/KXx01hHyRe65oPBaAZqia7WLZLseP5X+fWqundw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542164; x=1799146964; i=jonas@jonasjelonek.de;
	bh=ejcrTN4rOEDxRA77TaGp+1rz3UVLQ89dikxhIzlDnGk=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=DPWJ3ftcrC3VSQSu8JCK0vLtqfY89LxBYMe4Esq4NzX2MMoDczSSKizOxJvEwEjF
	 dFytH4r4PEWNHbEs5d6du4jcbrh0EbExfbyggAIc3DXQrrCLp88P0KorAqX02H6bL
	 L01BiO5Dqz+8kryVu3vWL7Ejx6lp6FZ7ZCRnJyMm5FyiPqRlSGmyRFDuTsS6bg1wK
	 9WnRx7QrzN7TAf/Cstohba04sDN1J5+usiCRNpdc1ONwz3qkwuUl6DVAIKFcT49qM
	 DGoVkm87q463JP17KBXbLX7rqOo17Te4HSv9396fHvh10DUmFnT8o3q5N38DVFf+6
	 DQ/zJo5DBHHsAt3Tkg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1Mt7Ll-1yb9vp1RE1-00rr5s; Tue, 29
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
Subject: [PATCH v4 3/9] i2c: rtl9300: skip disabled bus nodes
Date: Tue, 29 Dec 2026 11:02:22 +0000
Message-ID: <20261229110228.3051048-4-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:gR/k74lUOEJkXUJQzLXcSRCdcEChavCjRDlU4vCGOeSedg84b1e
 WWcj8oKfgH/ZRolY4cuvsZevkkCZLkEOJBjSh9TV7mN6hdMwKtPKa0R2zHtnktYZuDA/RrQ
 QXs/XHc2uI3ZbSt9pOOUcHzzaVzzhlVjSN/h3PtO+3jZMDwGDOL7Ua7KRgi9FoJTKMmvaDr
 Y4vYG1QrGggdCHS8PmrHA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:UUSsS8EyfR8=;j/tVDWyCPh3/u2HBP8COPu0yNcs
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

