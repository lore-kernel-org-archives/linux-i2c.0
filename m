Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244510;
	b=lypsrQ9gjW/6Y3Q+t7OpMmk3EyPI2IybBc6FRaAhjOfA4erevgHy++nF8rqfTANgAl7O
	 PM+Jvnnz+q7cXdNokSoc5TDDSlyAeeopPpXOOqrYnDfvj1rV+yBpaiemaE2p+eF96/LY5
	 e6jV1yN/kIruWbfwhTA/1gWNsKxmaH5wZuYOw+wMx1BCbn/BUToapzntrbJ+WytGjsb5x
	 klP85teD5woGjqVX2ywHacFANrCh1+CbZbKQAzQxG72lMisf/dOdEu6thlf5HkNQH8QuS
	 8Ft3tKJEFM++LnstpGf9VYS5KwPbW3xij+pW6FHUysHRzp9xGltITdbP927Sg1kDjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244510;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=hlSUmV/ArPGYWxEecLuXV6ESnfrv8srfzKpxiZM70NQ=;
	b=UZEGHJqqW11gy8FEzT4y10ynRGc2Kp+V3fuZIagIyPzjqqUXSt0c/kJNFBuXHiCmC5Nx
	 49m8qMM+B/vxZHprDlJn7/ugILIQRSZXodjVTo6Ra91bXadGZ1z5mHazD6G82FXdB7mpf
	 ct9rOTNCzumm6UdGMgYPUYlaAEs5ab1HS/7GZfXgm+Hov0PSx6mA/SMs6/bsRcQnct7YQ
	 QMQa+h+X7Rphb9AEX93zReJgs4qYn64wq/ASuukKLxBtlleah4n/Z2TsX5v6tjnALS7Qe
	 PQlD3gpLDI/gqwBOLYuArtOnCQ/e8TmjVXVmBMBPH7Y2STmzurikSIhIORM8bE2vLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Lh3iDZNA;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01373606A31D
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Lh3iDZNA
DKIM2-Signature:  i=1; m=1; t=1797244508;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:sRdwuRP4FReVVt8dg5OkJQInbesU
   tlNCeQI04wFjUIBavNHixK5kkESqeFS28em+xBA12C5RhJJeBNEhiiCynrlghPL182rtywFUFPN
   tezhblAavrNIFVb0VASS0KK60jC8WD830ucHxKp7tKx9oKtpv71Yk9qojAHhJzkZB9B02ZQWTkv
   bDFXIgV380Mm1AW35d6t12NtDnb2s1GEHTs4S2Zf6OvOj+4KonrRbeiqH2Lpn0bEbEcqkADiuqd
   XwX7zLbc63N/h0HCqcJbowA9nBfLE+l8mX0ZfpXQE9q9Wfry2NH/dDVdaS25DO3iEAzN+RbHRLQ
   16tJKXMwL7gM3g==;
Message-Instance:  m=1;
 h=sha256:
   z7pbL04KHfqGiHh5trU72DNU2M14pZvNzU9HcrYvpaY=:
   3kkaeG9LkohnNPplyNgMsuZpqwYHPS8+QL+R7704Pug=,
  sha512:
   8eDJ/oBB2ZfaUNfswDxqKDMUHrzhMRyExqM6VVdL/VJBp+jYENvBvAwZiRXWFegt/1irtq7GQ0yWrhmohnlx2w==:
   0UvPrsHX9Yd9cuc8OZ7GQO2vtMmlGTGxf9KTb1T2a9mVF/qHKmdlhnUwQDBSjdKF21CnAEkhRI1solbLPgEAeQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244499; x=1797849299; i=jonas@jonasjelonek.de;
	bh=hlSUmV/ArPGYWxEecLuXV6ESnfrv8srfzKpxiZM70NQ=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Lh3iDZNAOHLZZuYEMbXXnjDKcbKn+0OhyOn+PjeN5L2JROWKRou4TeeIrfshyxSo
	 c5zfO1nFhWgZ+71rUfHneWpf7eVnLvX9WdiBxS4QhsOqNRtYONt7dCB2NjaEP+prh
	 tnBRx1qwdNCsMHHLCaEHn9bvcb9SvzPuEK1qZG19QK4IJ1hlMypzK5wekvP1iXO20
	 9CHWsnTyDeXwnxsvVQ+rED/1hOYBBw8gmBreuyWtvB+vxlqhHOpqvIC5qgj4FCAKh
	 kgSRiBKl2rkzQjCjOkJxZ0iToRVMifyHjUzVvj+Rw3bp129T1PHGM76fgMf/d0858
	 HtjyXm+TTV5A2/No+w==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MHo6Y-1xfqgW2ugw-00EuVr; Mon, 14
 Dec 2026 11:34:58 +0100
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
Subject: [PATCH 5/5] i2c: rtl9300: add support for RTL9330 family
Date: Mon, 14 Dec 2026 10:34:39 +0000
Message-ID: <20261214103439.870334-6-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:0CEYvJgC1KIy2zPgryXgzvOmya5h+GY/67fBM3O6oXAi7qSndxP
 tr0YqU6Ls9HG4UkZY3I62p5eIbLeme5+XsWMqhrWuTO4tpF1yU0xIwuVAmL/Wo2VBj+LpBT
 nG8XRBwEM+/L+/D26G5yOPMCqfHlho+6tP6u8C9ZR8DN6VjmL3gW54vLQo/lxIgJFge4aTP
 u+VyHvja7StylM1dfkKEw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:J/qD3O0pE4M=;ZI+b2ZFf5pZryFv6TOcqKo12cul
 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

RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
pairs. Register one adapter on each master node, with clients directly
below it, while retaining the SDA-channel layout for existing variants.

Use the node's MST_CTRL_0 register offset for the control and address
fields. Resolve the data-buffer offset once during initialization to
account for the different control-bank and data-buffer strides. Use the
SDK's SCL_DIV encodings for 50, 100 and 400 kHz, without SCL/SDA selection=
.

Reject unsupported RTL9330 clock frequencies and permit ARCH_REALTEK
builds.

Tested on RTL9335.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/Kconfig       |  4 +-
 drivers/i2c/busses/i2c-rtl9300.c | 98 ++++++++++++++++++++++++++++++--
 2 files changed, 94 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 1bebffc7d1b8..5cc5a42253a4 100644
=2D-- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1125,10 +1125,10 @@ config I2C_RK3X
=20
 config I2C_RTL9300
 	tristate "Realtek RTL9300 I2C controller"
-	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	depends on MACH_REALTEK_RTL || ARCH_REALTEK || COMPILE_TEST
 	help
 	  Say Y here to include support for the I2C controller in Realtek
-	  RTL9300 SoCs.
+	  RTL9300, RTL9310, RTL9330 and RTL9607 SoCs.
=20
 	  This driver can also be built as a module. If so, the module will
 	  be called i2c-rtl9300.
diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 5c2e22cf696a..69e8f44cd66d 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -66,13 +66,15 @@ struct rtl9300_i2c_drv_data {
 	struct rtl9300_i2c_reg_field field_desc[F_NUM_FIELDS];
 	int (*select_scl)(struct rtl9300_i2c *i2c, u8 scl);
 	int (*config_chan)(struct rtl9300_i2c *i2c, struct rtl9300_i2c_chan *cha=
n);
-	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
+	int (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
 	int (*misc_init)(struct rtl9300_i2c *i2c);
 	u32 rd_reg;
 	u32 wd_reg;
 	u8 max_nchan;
 	u8 max_data_len;
 	u8 reg_addr_8bit_len;
+	/* The controller node itself represents the bus, without SDA children. =
*/
+	bool direct_bus;
 };
=20
 #define RTL9300_I2C_MUX_NCHAN	8
@@ -137,6 +139,12 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
=20
+#define RTL9330_I2C_MST0_CTRL0				0x1004
+#define RTL9330_I2C_MST_CTRL				0x10
+#define RTL9330_I2C_MST_MEMADDR_CTRL			0x20
+#define RTL9330_I2C_MST_DATA_OFFSET			0x30
+#define RTL9330_I2C_NUM_MASTERS				4
+
 static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c *i2c, u32 reg, u16=
 len)
 {
 	int ret;
@@ -209,7 +217,7 @@ static int rtl9607_i2c_config_chan(struct rtl9300_i2c =
*i2c, struct rtl9300_i2c_c
 	return 0;
 }
=20
-static void rtl9300_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
+static int rtl9300_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
 {
 	struct rtl9300_i2c *i2c =3D chan->i2c;
=20
@@ -231,13 +239,42 @@ static void rtl9300_i2c_config_clock(u32 clock_freq,=
 struct rtl9300_i2c_chan *ch
 			 chan->sda_num, clock_freq);
 		break;
 	}
+
+	return 0;
+}
+
+static int rtl9330_i2c_config_chan(struct rtl9300_i2c *i2c, struct rtl930=
0_i2c_chan *chan)
+{
+	return regmap_field_write(i2c->fields[F_CLK_DIV], chan->clk_div);
 }
=20
-static void rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
+static int rtl9330_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
+{
+	switch (clock_freq) {
+	case RTL9300_I2C_MAX_SLOW_FREQ:
+		chan->clk_div =3D 0;
+		break;
+	case I2C_MAX_STANDARD_MODE_FREQ:
+		chan->clk_div =3D 1;
+		break;
+	case I2C_MAX_FAST_MODE_FREQ:
+		chan->clk_div =3D 2;
+		break;
+	default:
+		return dev_err_probe(chan->i2c->dev, -EINVAL,
+				     "Unsupported clock-frequency %u\n", clock_freq);
+	}
+
+	return 0;
+}
+
+static int rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
 {
 	struct rtl9300_i2c *i2c =3D chan->i2c;
=20
 	chan->clk_div =3D clk_get_rate(i2c->clk) / clock_freq - 1;
+
+	return 0;
 }
=20
 static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
@@ -465,6 +502,24 @@ static int rtl9607_i2c_init(struct rtl9300_i2c *i2c)
 	return regmap_field_write(i2c->fields[F_EXT_SCK_5MS], 1);
 }
=20
+static int rtl9330_i2c_init(struct rtl9300_i2c *i2c)
+{
+	u32 master;
+
+	if (i2c->reg_base < RTL9330_I2C_MST0_CTRL0 ||
+	    i2c->reg_base >=3D RTL9330_I2C_MST0_CTRL0 + 4 * RTL9330_I2C_NUM_MAST=
ERS ||
+	    !IS_ALIGNED(i2c->reg_base, 4))
+		return dev_err_probe(i2c->dev, -EINVAL,
+				     "Invalid master register offset %#x\n", i2c->reg_base);
+
+	master =3D (i2c->reg_base - RTL9330_I2C_MST0_CTRL0) / 4;
+	/* Control banks advance by 4 bytes per master; data buffers by 16. */
+	i2c->rd_reg =3D i2c->reg_base + RTL9330_I2C_MST_DATA_OFFSET + 12 * maste=
r;
+	i2c->wd_reg =3D i2c->rd_reg;
+
+	return rtl9300_i2c_init(i2c);
+}
+
 static int rtl9300_i2c_add_adapter(struct rtl9300_i2c *i2c,
 				   struct rtl9300_i2c_chan *chan,
 				   struct device_node *node, u32 sda_num)
@@ -481,7 +536,9 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c =
*i2c,
=20
 	chan->sda_num =3D sda_num;
 	chan->i2c =3D i2c;
-	drv_data->config_clock(clock_freq, chan);
+	ret =3D drv_data->config_clock(clock_freq, chan);
+	if (ret)
+		return ret;
=20
 	adap->owner =3D THIS_MODULE;
 	adap->algo =3D &rtl9300_i2c_algo;
@@ -490,7 +547,10 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c=
 *i2c,
 	adap->dev.parent =3D dev;
 	i2c_set_adapdata(adap, chan);
 	adap->dev.of_node =3D node;
-	snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), sd=
a_num);
+	if (drv_data->direct_bus)
+		snprintf(adap->name, sizeof(adap->name), "%s", dev_name(dev));
+	else
+		snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), s=
da_num);
=20
 	return devm_i2c_add_adapter(dev, adap);
 }
@@ -533,7 +593,7 @@ static int rtl9300_i2c_probe(struct platform_device *p=
dev)
 	platform_set_drvdata(pdev, i2c);
=20
 	drv_data =3D device_get_match_data(i2c->dev);
-	if (device_get_child_node_count(dev) > drv_data->max_nchan)
+	if (!drv_data->direct_bus && device_get_child_node_count(dev) > drv_data=
->max_nchan)
 		return dev_err_probe(dev, -EINVAL, "Too many channels\n");
=20
 	i2c->rd_reg =3D i2c->reg_base + drv_data->rd_reg;
@@ -556,6 +616,9 @@ static int rtl9300_i2c_probe(struct platform_device *p=
dev)
 	if (ret)
 		return ret;
=20
+	if (drv_data->direct_bus)
+		return rtl9300_i2c_add_adapter(i2c, &i2c->chans[0], dev->of_node, 0);
+
 	i =3D 0;
 	for_each_child_of_node_scoped(dev->of_node, child) {
 		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
@@ -632,6 +695,28 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_=
drv_data =3D {
 	.reg_addr_8bit_len =3D RTL9300_REG_ADDR_8BIT_LEN,
 };
=20
+static const struct rtl9300_i2c_drv_data rtl9330_i2c_drv_data =3D {
+	.field_desc =3D {
+		[F_CLK_DIV]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 18, 20),
+		[F_DEV_ADDR]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 11, 17),
+		[F_MEM_ADDR_WIDTH]	=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 9, 10),
+		[F_DATA_WIDTH]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 5, 8),
+		[F_RD_MODE]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 4, 4),
+		[F_RWOP]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 2, 2),
+		[F_I2C_FAIL]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 1, 1),
+		[F_I2C_TRIG]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 0, 0),
+		[F_BUSY]		=3D MST_REG_FIELD(RTL9330_I2C_MST_CTRL, 0, 0),
+		[F_MEM_ADDR]		=3D MST_REG_FIELD(RTL9330_I2C_MST_MEMADDR_CTRL, 0, 23),
+	},
+	.config_chan =3D rtl9330_i2c_config_chan,
+	.config_clock =3D rtl9330_i2c_config_clock,
+	.misc_init =3D rtl9330_i2c_init,
+	.max_nchan =3D 1,
+	.max_data_len =3D RTL9300_I2C_MAX_DATA_LEN,
+	.reg_addr_8bit_len =3D RTL9300_REG_ADDR_8BIT_LEN,
+	.direct_bus =3D true,
+};
+
 static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data =3D {
 	.field_desc =3D {
 		[F_SCL_SEL]		=3D GLB_REG_FIELD(RTL9607_IO_MODE_EN, 13, 14),
@@ -666,6 +751,7 @@ static const struct of_device_id i2c_rtl9300_dt_ids[] =
=3D {
 	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
 	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
 	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9330-i2c", .data =3D &rtl9330_i2c_drv_data=
 },
 	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D &rtl9607_i2c_drv_data=
 },
 	{}
 };
=2D-=20
2.53.0

