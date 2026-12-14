Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244525;
	b=rdmneF0XiD1OekZ7ksTar1vAILTky9xtPmElLkFNQMXZrX3103TZoP3w/bM0BbuLodl9
	 kb/dht7BJl4i1GG9PPlVuU7rG5okRDXDrb/j5YE9g6fEaJ9Vp7tlp7OpjIizOMXOsF5Ii
	 ww02Ib4j0g39QpJePzC3ijNzAPEF+9HJQ1c9vbiOxiSYUyIf44VGidUVvsHdlfyZBbOqN
	 /FUlYEQGlux/lokbDmrjVDmJ3Mt3FQXhz9mIFRRiymGzZ24oiZazDLjivvNXqtS85Mbyc
	 qMglGG570pwaVfvy6enzipHdCAj39c0aCtbKCOjoMhd7kDCB1mAK5+JUWLSvl28Sc+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244525;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=b2bq5bu0+403j6gW+sE5XtIyIZfXK2xccTa+LnH2IEc=;
	b=a1qzR/bkcowW6vrrZ/Z9j/NiaGCoFBVgUomoUClOVaqyJXI0HPdNk1gf1eve112jvqbS
	 6BhEaphY0t+IJvHcS5CPKojULuWLYqjXFItokbH0Ru0TjO4OBTfmbi4HYBxLMUtwUe080
	 foid1ThxVSL3ez6zFGNqRJLV+tXH41A98VZw4O73YjIMNd1Nh9NwmqLDs07jy10iHz3wR
	 IEqVXvfPWgV6lscA5OJTyPcslyfwgx2r1FX3tHnnpCcAiXHS2CHmXjDSARK72zYWrITnq
	 o8Eqspdma+8qzSDsjlSTTHsiXgFpyCK3ETLEhAIRp/ZHlHoUWEFb1sbwylA7F0Q7h7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=P8d2l1il;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A44606A327
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=P8d2l1il
DKIM2-Signature:  i=1; m=1; t=1797244522;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:l3S7XxIComOBxHWlnvTpGoWr3v8+
   fEh5lwLqEN7J8u4dq1NN7ktWZUcPuvJkUqrUaMuK7IRyA86pyF4hiwg0jvrcrQURnuTy8CC8wkL
   QVfINJjyVcrD94ToEJklsmxSu/8GSBSgZwZOW7S4/yI4P+SJMqhE5OwPX4iO0d3g9C2d0uBMHrb
   zBpNnp8bJBQeof6oX/6ufk2diuz2ybHastq8J4FWKGDeXDaLCCOLsi9ohH0Esxj/ezLIKtnZVnQ
   zGti05/mozZZFgW3n75fGuOPJ+FeuIBsQCvxQxSH7yc9jhtzPQSHrJSoelzqbHgjo4veaxJ0JnG
   FN1RfAueyCSrYA==;
Message-Instance:  m=1;
 h=sha256:
   bmsfJhHZy1Ba8cSFocLA1EGIvBF3y+BDjrnB/nhx3mQ=:
   6NMoZ/oeQZfTrBitu7s+jM/LD7cs8olnH1mhUnlWZww=,
  sha512:
   HgPjD0v1RqUfH+oZVbQJ6bn/Vyg8HAwdsHkpdR0tVWaKLyEMstUIDKd7RhNuG89C+0PFEqTqHMDiEu4c/GaITg==:
   9ZrRpkx/RUbaanhwZOCWq6l1YiDx5EJfBYckeWnc3gg8NUO52CqJB4g7WgXGh4zLK9PYNi+mVEInk0hp3RWTqA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244497; x=1797849297; i=jonas@jonasjelonek.de;
	bh=b2bq5bu0+403j6gW+sE5XtIyIZfXK2xccTa+LnH2IEc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=P8d2l1il2+ndeG3U/q7nY7mFD1DSYUjnM/a6epsScIBMqYcbpPD491gPbtC9Eqnn
	 XYW3Fo6Um2nswwzqs3960+awmb78eJc69j1pru3+JGfLs7nEEZ9eAeWFboetPf9Hn
	 5pQ3Y8Ys7nXANuflIJ/2g73au3cxleEmfL3LMrDUpSvOG9CsAl2nZNXZ0KUpS4tbN
	 1YPsUC8UhT8Xqz7YAc6jPIcX5zOfQq0UQSSk6owzSY9fjcM4TlFTl692Rg3rFtHtu
	 w12innFnvV8M95EIkh9afGB7bnIDkn2DJpraticbG83CUa+cK1GGLtVKsqDzhKBab
	 fQCwIa5wh1zWjhWb8Q==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M89bP-1xXqSY0xoB-005Fze; Mon, 14
 Dec 2026 11:34:57 +0100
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
Subject: [PATCH 2/5] i2c: rtl9300: extract adapter registration helper
Date: Mon, 14 Dec 2026 10:34:36 +0000
Message-ID: <20261214103439.870334-3-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:N5vBneYcCWu1TT8oRqtJzNqotwNuW6rve+YdkmOhGAHeBReTpME
 JIpWyh8urLoA8s8ALW3vlHqt6B+Qxxklwou8OHpjdMLN9xdzhTuK/C8KF2MWEACKTaEmlYy
 D4SQ25Ng0BIPR0/oMYGNCamCaV8DgLt2ieSl8IMbGyyB/XyTsVUKeIwWphoDLfAi/UmD8db
 iVjapnRYZeTUoNt+GE/0A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Cw4JFd8WqvQ=;BB2UeW3Er/4Ta6A2NvCuq9MpWVo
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

