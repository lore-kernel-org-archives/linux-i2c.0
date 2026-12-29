Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542208;
	b=uixvLBfQQ1LtsNo7vposLjTuvabtmo727b9QlwqUUDo8GEtl2VP5jjWWat1eXHG+MtIO
	 /vPBNbp9gyS+qI3vhJH+r0xIOziqhwkjN4RnXF8rCUXPCpGB8bXhn8k6+aflRbmW7T9oE
	 gB5b1KVxzm4Sy9KNRvClcZyMMZ94FC5iE9NBA6OTVfkI0U3bULSI76UcEXURq0igtitm3
	 FiD+0RU4ZD+Yl8rS5R+VPfnSMa14guazNUuWDoEzEEMzj9VlB9V0ARz6BPAehGvIPNZ5S
	 6cUMXv7JjO40IkmOtVEXm+R71ZZW+I+d2aBoWvZkLzCFqZQsgGLz6LzA62Hx5zt7eYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542208;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=a+NpFQk9xPQ2/v/So1HMZdN0dJyk7syosXf9VRRBRkA=;
	b=PTdyinkI2mA1ZQqO7Ur6LZZFNPNSagQU5jHASLDLLNRl10BnDY8lDQuqIltuUCeiGRdy
	 w8FncqMmrXg1ZcVF0bPbDq9CbpNhFw01J+rDzNakbVfqbO4BaVEhKKP7pi9spqf2aS5pi
	 JgbOUxVm7tXPD0zC7SOXmWaDfmgnSvoBwDuebingdrEkZfa2TDx2Ka+UdebJJ4TxlXof9
	 TGYDLTSC1lNuuZu1ZD1h5ZblZ+2qgED87pDkcXG5xm/HFIsYzA+6z/zSxLM9PxhStkrkm
	 mDG7e9H73kT/hMWc1cQru0Uj1eQBOUprg9phcw/D1kLjOeVsypbn8KhlDi7tGVKFdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=JAySJ4BU;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D4B606A689
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D4B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=JAySJ4BU
DKIM2-Signature:  i=1; m=1; t=1798542206;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:qwVH5UzkTYgdUdgpITjGwwf4d2U5
   94YProEqeqvY3TI7B1mi/yUWMShqGTzddY2LRYFWMCiUQ24kh+UpV7jgALXSUofwCeRYvmhpIvQ
   fIWWSSKeGwXv9oF5V/OzI9NEjrr/pILek4IfkvARZko+kR1WAXcwvOX0CxCw/gWiKCM+XDuFtTx
   FVzwuWhNUo3JcjudQDWzWNW8EySs2rkdJWG1ijDQxtop9NJtYhHkeNqByAhL1S+eEIrf2+Nf+pE
   7Ugv1RbUGt50kTeBbtqgOqxvNs5etSOoO8axyEQDOk0GWpjcYbaUT11VFtK5YRvhRugcu+6MQQZ
   Zv3pbkkpUmrVVA==;
Message-Instance:  m=1;
 h=sha256:
   UwB1A8ZVhD5Of4T1YJOD8J+ExYxTwy0mQ55Hmr/d1lI=:
   RaSJosA0hXEyn3xPStSZfuVJaDJzBSx2o/N28jBUwPg=,
  sha512:
   iESHT897YGWay6max39q6DKK/xnA3s9Pjk2nmVrlz+G/1yUQMlU8cNr5bOaEV5UqeB54SivF4r9MXEzgYwsULQ==:
   sV6N3x/LzSjvK4ZXM2jVzG3o2AyyJ4Qjf9J6PmDCcCLkZCX3Gvo2vS9h5UhAdCYUSL3Iga8Wq6ch+Bx7ZJghnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542165; x=1799146965; i=jonas@jonasjelonek.de;
	bh=a+NpFQk9xPQ2/v/So1HMZdN0dJyk7syosXf9VRRBRkA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JAySJ4BUXWltHUHySQYl6mVuojpWP9sQrCrGrSBwbto0K5zN9U7Xzwfsn5Qitr2c
	 7oGX09k4pPGAu/dEAuMz/10NvIXs43PJ1AXbs50V/+PcVTXfzfTPamr/iv4PIURYK
	 yrrepiw4m2zmiR9UEmD2HC91MNkpLxJ/ME3ahG8/0byoLjhEWa9djxyp/ookNcEKL
	 uvEYjo0PnrIhlaNKUfaRGkYwcUJGmmhgM0oAp9pu9OwWyNctVm1NEr69vj/i1Lp6M
	 VLfabJVK6bTagoHjKOdpA1DuUJOQRaYji/InHBPiJPCtutyDexZBGB0C2HZApJYsg
	 QCiKDHq2ghG4m2yrMg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MJmX3-1y26A80rd3-00IWHA; Tue, 29
 Dec 2026 12:02:45 +0100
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
Subject: [PATCH v4 5/9] i2c: rtl9300: extract adapter registration helper
Date: Tue, 29 Dec 2026 11:02:24 +0000
Message-ID: <20261229110228.3051048-6-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:MUr+rbX9jvn8rZbYzpxJQuQFvGyjcI8747m4UhBytl/aKp0wBfO
 RuD5dyTssfS6oAxKRaqfoa0Y/5NK3hsEYzomysQypvtscT3tszAK+Lw781X+D1MBlMvaQ8i
 bweccAA1QcOd1Ezyfc7IcDWUGRBITt3ETmDMWNMfBozOyn/Vcx4LomRyaaZDHwRuSyaf0PP
 e39zKN2HJR3ds15jqD6Ew==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:TjvTHzA5uwc=;m88l5R2Z6OjhukvWsPdegiBaRom
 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

Adapter setup is embedded in the SDA-channel loop, tying reusable clock
and adapter initialization to the legacy topology. Support for a new
family requires registering buses backed by different controller
contexts.

Extract adapter registration so controller discovery and setup can evolve
without duplicating bus initialization. Keep existing DT enumeration and
clock behavior unchanged.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 56 +++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 0eabbe434185..f075e9b687ad 100644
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
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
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

