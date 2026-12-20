Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809007;
	b=mIIafcHuI4j0XKDQXzEV/rmPPDDqVMWtxzQkm+0j/TwuT2mVZg4+tRSNlRR9+8ppzNLh
	 jiGCmqhppeXLWYToy5U++yiNP9d99VxEWeG+CSbS1F6DbzyMuKZk13wVz7h1T7j9cjqHX
	 Ctwh8IW28aVBqBEP+kSK30EqRR+m1tSs+f5PSDklBmP8uMIX8nkPTgCGQCWVEdFlUhOwx
	 SgwOcXVEwNPbj7gXyx8sC+WrNFzF7d2umWMCCpPvqzU93f52yroRTgAW7n+NT6SeVIlVM
	 u/QLOgCLwiAA7kFRf4YK/ylTo6XFLdhzBQbSgPsQtLIUNKurS1CZdskNLS7xdWq/IrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809007;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=b2bq5bu0+403j6gW+sE5XtIyIZfXK2xccTa+LnH2IEc=;
	b=eV/xpoVgYigzwJ1lAlaMx0T+8nK04ioV5oL3cpCGRuPiirtrey8NNvG5SjB8KyKXoBKf
	 dzRougKVukWupW4RQwY1JPmU4fGr3JwSeJfEwr3uBR0GhMil/JQGOB6PDbAiajjzbLk4g
	 RKK3sO4u0TP5yy+9lt0HdwQ0UJ9eaVmP3Hzye2qStfbTeV5qZK3stTp4SddoPEg5XDK20
	 6V3FJjZSQnGU4MWGpvTtFiOqtaMz38zrn7aaoB7l4DXrZyebA2rsNCcyXRky9KejSt/jG
	 P+wpnpgRL110R17yuGGjiPFptUX9hVkL0z6hgN30HvdLMyP9dmnYEiLvuleMMfdqPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=lAS5hjZH;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29768606A32F
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29768606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=lAS5hjZH
DKIM2-Signature:  i=1; m=1; t=1797809004;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:DC1yz/0Pleif0tpKKl6mLeZ65twh
   C//PTJj0S2sTvo20IbuPVD990iyTDo4jXuPnM39TJGTvvLim1l9kU6ltBcrOcysZL19uGBDGlkr
   F8dqrrcjha1BzWPDBQk4j3DRjU5vJeGN4qhPvwJmUcWtPmXA2+L+v1Ys3+09e5oET9bUReQIrBP
   5RuTUOaBAAZAmBa4YhQLSxghM6IkGSkOoAkE07vTPsugaB6gQXGNxY7AbX2q6VZWQEjjgjNDvwh
   /qK5zuN7fwPBqrGXAA9dEx2dQ5nGKVpVgTZxpS1SBjI4jC6UL44nKftFZFflA19sjBxy27uzmjr
   aLOImoxph5s4Rw==;
Message-Instance:  m=1;
 h=sha256:
   8ii3bZ1EiO/RZNm72QIn8sc95wpc8VNADXq/tPrDGBY=:
   6NMoZ/oeQZfTrBitu7s+jM/LD7cs8olnH1mhUnlWZww=,
  sha512:
   GjrkAkvqq4T6jrw6fqD2+aP9PtE8IpBomqZeF1PHygg/1ud+0gjTGTbqarSQGETXvGygHUYMkYqnWNLbXIcinQ==:
   9ZrRpkx/RUbaanhwZOCWq6l1YiDx5EJfBYckeWnc3gg8NUO52CqJB4g7WgXGh4zLK9PYNi+mVEInk0hp3RWTqA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808994; x=1798413794; i=jonas@jonasjelonek.de;
	bh=b2bq5bu0+403j6gW+sE5XtIyIZfXK2xccTa+LnH2IEc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=lAS5hjZH/J7KxJ/yy+TF84syWN9tA54ic1d2pr112UvTXxY7sQtZpSgqE2Ict0zO
	 BRBFoX8x4MS13Srfpz2STrdItrB5fPFiH714e2PIeyBU4r/DxTe2j/OJKpcle5e7V
	 SZfd1TGamT6vfmjBYOMhJlfL53IZsSH96FR6Goie6XaZlVqa2ZunQbQYy4kbXH1qW
	 f1AeD6aQIpk4sNVkYL1wkmjuUa2Vyztli0SXaJraRViSN9R79IVH+Ay2qysOMU0k3
	 bB7RKcR+BB0iz2qFDUXFOnpk2/CNpthHJu+Tld1EcYJxzIN9KRkCvEh68pL7qX0vr
	 q1JMf5RJd56xfaASdg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M9qYn-1xlDXj2nQL-008YB5; Mon, 21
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
Subject: [PATCH v2 3/6] i2c: rtl9300: extract adapter registration helper
Date: Sun, 20 Dec 2026 23:23:02 +0000
Message-ID: <20261220232305.2548219-4-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:jxjr4OGqIPDBcty4vWaR+5xxURSikUMe8tryTTh9/w20XWKKaTc
 jUojJL9eDaUapHF0E3BF7H6zlK9+rDvocXm8re0JoGyDSAr/38+43jf13G/qj6zbz7RbPLI
 Lf9ecJBRtDbZ2P8JkEChrwhgAtqAPItOYPI1pq+iB4Yhr55B4p2vEZLChUMlAocP33c2DN4
 jqbXUgksmuklXcisJDYuA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VGQXf6weYMI=;TNJhSTbPtgLY9cpJ2AyuiF2HJVN
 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

RTL9330 support will need to register an adapter on the controller node
rather than on an SDA channel node. Keeping adapter setup inside the
channel loop would require duplicating the clock and adapter setup for
that layout.

Extract the shared setup into a helper taking the bus node and SDA number,
while retaining the existing channel-node layout and clock behavior.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 56 +++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index a9570a37b87f..39186d127ede 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -465,13 +465,43 @@ static int rtl9607_i2c_init(struct rtl9300_i2c *i2c)
 	return regmap_field_write(i2c->fields[F_EXT_SCK_5MS], 1);
 }
=20
+static int rtl9300_i2c_add_adapter(struct rtl9300_i2c *i2c,
+				   struct rtl9300_i2c_chan *chan,
+				   struct device_node *node, u32 sda_num)
+{
+	const struct rtl9300_i2c_drv_data *drv_data =3D device_get_match_data(i2=
c->dev);
+	struct i2c_adapter *adap =3D &chan->adap;
+	struct device *dev =3D i2c->dev;
+	u32 clock_freq;
+	int ret;
+
+	ret =3D of_property_read_u32(node, "clock-frequency", &clock_freq);
+	if (ret)
+		clock_freq =3D I2C_MAX_STANDARD_MODE_FREQ;
+
+	chan->sda_num =3D sda_num;
+	chan->i2c =3D i2c;
+	drv_data->config_clock(clock_freq, chan);
+
+	adap->owner =3D THIS_MODULE;
+	adap->algo =3D &rtl9300_i2c_algo;
+	adap->quirks =3D &rtl9300_i2c_quirks;
+	adap->retries =3D 3;
+	adap->dev.parent =3D dev;
+	i2c_set_adapdata(adap, chan);
+	adap->dev.of_node =3D node;
+	snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), sd=
a_num);
+
+	return devm_i2c_add_adapter(dev, adap);
+}
+
 static int rtl9300_i2c_probe(struct platform_device *pdev)
 {
 	struct device *dev =3D &pdev->dev;
 	struct rtl9300_i2c *i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
 	struct reg_field fields[F_NUM_FIELDS];
-	u32 clock_freq, scl_num, sda_num;
+	u32 scl_num, sda_num;
 	int ret, i =3D 0;
=20
 	i2c =3D devm_kzalloc_obj(dev, *i2c);
@@ -529,35 +559,15 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	i =3D 0;
 	for_each_child_of_node_scoped(dev->of_node, child) {
 		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
-		struct i2c_adapter *adap =3D &chan->adap;
=20
 		ret =3D of_property_read_u32(child, "reg", &sda_num);
 		if (ret)
 			return ret;
=20
-		ret =3D of_property_read_u32(child, "clock-frequency", &clock_freq);
-		if (ret)
-			clock_freq =3D I2C_MAX_STANDARD_MODE_FREQ;
-
-		chan->sda_num =3D sda_num;
-		chan->i2c =3D i2c;
-
-		drv_data->config_clock(clock_freq, chan);
-
-		adap =3D &i2c->chans[i].adap;
-		adap->owner =3D THIS_MODULE;
-		adap->algo =3D &rtl9300_i2c_algo;
-		adap->quirks =3D &rtl9300_i2c_quirks;
-		adap->retries =3D 3;
-		adap->dev.parent =3D dev;
-		i2c_set_adapdata(adap, chan);
-		adap->dev.of_node =3D child;
-		snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), s=
da_num);
-		i++;
-
-		ret =3D devm_i2c_add_adapter(dev, adap);
+		ret =3D rtl9300_i2c_add_adapter(i2c, chan, child, sda_num);
 		if (ret)
 			return ret;
+		i++;
 	}
=20
 	return 0;
=2D-=20
2.53.0

