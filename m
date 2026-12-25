Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237599;
	b=wld12cKMZrDfgAmMHlzCSMr0nueyDTWCoGEgItS/KOkUocbH1M3VDOLgt4EqS096OxZ0
	 n4vJaMGYX7updp9NWwflrYoB5BlZtrNOh2MUlfwpXfkmaZWk+SJmkDJY5/d/8rK7c+58y
	 18GPqeLFKlWfziz9RwYOYgf5TC21X+JKlyID0PcYanPe7OOasmcMnrLWyGPHyyZdKJsim
	 wD1xAxtryvmSlgbXheFFU4SwIeH44s1uQkcHYad70XE4dZFbQAM7vM/+nsrVPss9GbUk7
	 5+HMTI809wNURyeo0lhlrpWu54BLicqpsXQNZwxLao/e8BqV/v1/1zHOKmDzXJUoqOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237599;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=a+NpFQk9xPQ2/v/So1HMZdN0dJyk7syosXf9VRRBRkA=;
	b=0JqJRJTk2ep7baCijqwZnMuSz6GHjXk1s2oxhnMPan/70BIhRNhDkzPE33qvtGVbtAch
	 I1o3OIS+E4r05cLzEtmyVveJ1Q3yL4stv2XmEpzwtx2WtC0UDfkiYxlVZkQciHrdYnPE5
	 hyeeFRzArgE9jYE5PxEa7FpvbZwbGvbY/XWOLVwVSlI+5e8wsnpsQZVHfEwSpRWLF3HPW
	 7y/s3QfUdnL1ubyClmtc80hj/C1+EO3U21c+WjCy/uis4OszJWviEfyp6vhhR9+4xSn13
	 RDzy5Ur4KMxynRThsvJ+iVN4vQhevrPkzjw/TqEDRAcFUsxUyko7hFhjWB21ESt7Gtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b="ms7b/rMt";
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1839A606A33D
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1839A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=ms7b/rMt
DKIM2-Signature:  i=1; m=1; t=1798237596;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:2Dqh3z5yJHCggmOAS9hZGMSuVORw
   Ofc80xMvuiafrDrlmVexZ/5foTLspZmvRfIKQ3mUVJLbu+72qJu06blPJTb8Rbky/9NBR8Rmre9
   R5XqEg7A/4WOC4Q39olh8H95R0lhv3UjeXbAyFMP1ZpuaQjcTpYm3OqrmSw9X3+8YkGicV8qqgj
   SkbVb+X8FlYw51pfCy0k6qO37h7LUD013ASoPAG0amBydxmIHhudNbbVAUnNk4HQdf/R6fIPy9X
   wqvAd2R8JlqMzTje//k6DWwU+/Fe+Vr4JXxctiplx/32jvN3UyJudgrwUyGkDVEMl0fFfXHFfET
   WWwO5IqW/ReDIg==;
Message-Instance:  m=1;
 h=sha256:
   wkEOjrzcRhVvZXGcILbdbK9U5gS1RD3IiisnCJcsb7g=:
   RaSJosA0hXEyn3xPStSZfuVJaDJzBSx2o/N28jBUwPg=,
  sha512:
   zkH0i2hg2C9aQ3i7VPbhZjx2Dnh/N/U64uweUwnK2xbJtlL4XoDjpRydtNhl9Ljs5EXSt1BSBOVUnOqc2brlcA==:
   sV6N3x/LzSjvK4ZXM2jVzG3o2AyyJ4Qjf9J6PmDCcCLkZCX3Gvo2vS9h5UhAdCYUSL3Iga8Wq6ch+Bx7ZJghnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237586; x=1798842386; i=jonas@jonasjelonek.de;
	bh=a+NpFQk9xPQ2/v/So1HMZdN0dJyk7syosXf9VRRBRkA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ms7b/rMteS9yojT32ZCv/UR1VwMWKEHEax514fDu6o/VEN+hB6OaQsesAse65Ioc
	 Fxp3ia966+ErxyGBNyBKIVZKeVpgGTNWwSU1JNvDy2lRX3gszecFY+MRxVSHVAshn
	 0yidiLK3I/SGrsZVGkDkaF1qs9SHD+w2YziR5FcmgP2muC1E4qVtDNGrNrpstQ7fd
	 89Q7Ni34rxBP4+V5isRD9kmFcFA1uUvLw8P0L9mgLkcYMdwDp2/HK2+TY3XJuqF4A
	 5u0QOwwR5olmVxBpAwV20I2rPdJ9XEdbRtxJUZL7Uhv7Oootjaz7WRQ0C8WLnlwww
	 XkXaFTGkf2ZZzj9Lmw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N2SXX-1yLOH71EeF-011DLW; Fri, 25
 Dec 2026 23:26:26 +0100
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
Subject: [PATCH v3 5/9] i2c: rtl9300: extract adapter registration helper
Date: Fri, 25 Dec 2026 22:26:07 +0000
Message-ID: <20261225222611.470496-6-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:RS1tz0rRvArWuddJGwKmhsxClWnPTeNBwWREaysWXI6gRspOJgp
 zZ8RgXfoJHUy9cPZIA5N5eyGKyZgZpBRZ6wClihGCFqoZoZzt4oK4HMMkxZeHJNA6ZjRVSW
 713GQfp+Y9MWrDYgZXCfCFqkQoa+5jRlfPDSSONKpil0yPu+szrqTVN6gM2bP61ilQwRbL8
 t7hL4F7RF9M/eJPb91UVQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:IyopTgtDw7g=;qrgAnlgPLOBstWYIPEf1hTIvSO2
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

