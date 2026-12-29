Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542178;
	b=GXGYWKlGwYG2p+0nqI+EWkxEN37EdZN8Ru0QOOL83t5iPCOiKFWM0y2VsOmdFKIjxArm
	 vJIkyy3nR0A2vc8avLppOf+oKgvnQ3P0UpLaFs9ke5jeTDUwuZOWOEzIw5GMheArAOlGy
	 f75jNB0JgTvcqwkF0pjpCBsyHJoFrrbcDB0Lnt8KZsYW0va8PJ7IarGo79hP+tVXc4JQn
	 JNMjKhejTlFoUpUSut802KnvcbOEk63h8TwPjJRuLIczUGkbRBQZKknqQRN0qZUiisjxK
	 f6Q+Wbqnfg8EEqcFuLo38qtXsegsfvQ4HnYYyHrf1s11IS/fwJpeQIbfnts1hzcFz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542178;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=QElRdfImKol1Z/GuDaDRgTWAUNRpkFlKHNcGnx7bHr4=;
	b=aHtNUH8sJ+RPH1+t3N9JjnkHgMVv/U92oJPUrFMlc6gbBIvGs8NykjHRhAXpELzKMHwl
	 hlOqHPRa/tBwXN8r7H4A83hnwaUwqSJY24PAAJpO0Gxs20o/dqoy1Gst/5vYRi7dfhDdl
	 YNy1z8r0qgsDBYoGUKEieULq82mzi62BzRs2CnlUwOW5aFTmC90xc4tBFH6ef4n5NvSBl
	 0AvyZ/QLp7BPF5ByDrmHdReS7bRYQgMxWWQTOVgjH1s+KcwCWdOqaxGFZRPZ1GfNQ/FJO
	 HJcEF1XqTYFGpETfLuU9deONjsBsVKP1jXnjUcDGdJjFo3capCovdVHo3sRFbUz4ttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=ph9HfaS7;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A68606A330
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=ph9HfaS7
DKIM2-Signature:  i=1; m=1; t=1798542176;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:nq457YiycApHHodtSvOHBGEwsaBG
   ApDH6lESFCFb2RyDpSqCxLCRLYb1xXI3UM6qn3nZNJjZSi6wjEyQB/kmjpvL0vqGxHpWVf3cP/f
   rQBVPBJ/6vtNNd1p2MdBcSISg6Ax4O9gqyvwEL0JXg8fDd3Xjps+1A6z1R2DRNlX5edajEVaTAd
   mVznkPxuzCyGxZ5Un4SunpD4RmMKoLgnN6QAV103X3ExJ/OWMn+lqav14T7/B+RPrtAQd7zfSjl
   afiEgoBdvLk0bE6BXcq7/sBnkB2MElSC6y/a0Uxg6zimN6ZFKzGJD3DGaUq5simFJMI8yq9lJMi
   yoIkvdIn6/4SEg==;
Message-Instance:  m=1;
 h=sha256:
   VP1AfexGVpocxvj7hPpdWPIvCOFUKEa4hJFGmYwcwpY=:
   eRH2i9j1h7mjqLJ8vi0C2IYu8XeqHa8WiLgDEtMaH0g=,
  sha512:
   /OiOu4WT0arWzKBic92WmmOKeuU6oqyXfx0WQavbnKx6HyloXNubWE32gx6yxopNZT4AOs5ZBRQR33ME/Rix9A==:
   e9+MPg2OpbAiD2pCoJZXTLrkFOBT4xPnjLJacFjT3hW61ylaYwsCS9vdgW64T/8eWosmM5kihGlYKy9M7F6Bqg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542167; x=1799146967; i=jonas@jonasjelonek.de;
	bh=QElRdfImKol1Z/GuDaDRgTWAUNRpkFlKHNcGnx7bHr4=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ph9HfaS7xTykkPDGKDlLpyQpTffMLbcsizv4+pti3EKhwNIYVG0rKOvV/gkADFk6
	 ja4CGU0UkzNbkdBEW9LAMUHMQQQbQZANKEhSWsJbcaeXrFjkfnuZCpZvaLzplUkkK
	 Ux8Zsv+CuLLbWJqYcbyYqAt82tUwQkL3p5ir0QYMsPg3BnnaOqcfSkDXDSpmMW6zX
	 gee35BiJDNBdlq1HH6gZRBNiMW+BErzKhnwQIJKJLDiueyLrL5GE+D5ojfkHLZw9d
	 xnTrUzbpN/5ydZI/qX7qbOIG+lgH1D8zkDFtccNHqm8dyhipRi6uxxnHEu4MpBy5B
	 39aI+dUB7DrtxK094w==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M3loZ-1xhfd73mgl-002UWg; Tue, 29
 Dec 2026 12:02:47 +0100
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
Subject: [PATCH v4 9/9] i2c: rtl9300: add support for RTL9330 family
Date: Tue, 29 Dec 2026 11:02:28 +0000
Message-ID: <20261229110228.3051048-10-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:zfseIbkn2Y67c0T+EW9CZs6dCQJ1z+I2mFgM89YwjjmZJCCKd1S
 7O5SJ2ksVtfJXf7PXtMJuMBn8WAOnNvKojx87PH0THETmU4/JC+h/vHIG4dD03HmVzUpIls
 Pfz/oIOTNmZXqcpotonGLO8Dp7RUZdVdXkmaC/cDRs5TMkaXXp87QU2AMYEV3Onw4I4lSr7
 6OI34l1xsc13nTDk2jBxg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qjsclYiC5AU=;+bUuiTM5xjLLwhJRzcgIuMfnaAF
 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

The RTL9330 I2C engine has four controllers with dedicated SCL/SDA pairs.
Its interleaved control banks and data buffers require different
per-controller strides, unlike the selectable SDA channels of existing
variants.

Add the register fields and callbacks, selecting four controllers with
one bus each in variant data. Use the common multi-controller setup to
register enabled bus children without serializing independent engines.

Configure the supported 50, 100 and 400 kHz divider encodings without
SCL/SDA selection, and reject unsupported bus frequencies. Permit
ARCH_REALTEK builds and add myself as maintainer for RTL9330-family
support.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 MAINTAINERS                      |  1 +
 drivers/i2c/busses/Kconfig       |  4 +--
 drivers/i2c/busses/i2c-rtl9300.c | 60 ++++++++++++++++++++++++++++++++
 3 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index b6412a4ce71c..d9824eb67ec5 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24944,6 +24944,7 @@ F:	drivers/net/wireless/realtek/rtl8xxxu/
=20
 RTL9300 I2C DRIVER (rtl9300-i2c)
 M:	Chris Packham <chris.packham@alliedtelesis.co.nz>
+M:	Jonas Jelonek <jonas@jonasjelonek.de>
 L:	linux-i2c@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index ecaabffb7b7e..545538d65888 100644
=2D-- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1126,11 +1126,11 @@ config I2C_RK3X
=20
 config I2C_RTL9300
 	tristate "Realtek RTL9300 I2C controller"
-	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	depends on MACH_REALTEK_RTL || ARCH_REALTEK || COMPILE_TEST
 	select MFD_SYSCON
 	help
 	  Say Y here to include support for the I2C controller in Realtek
-	  RTL9300 SoCs.
+	  RTL9300, RTL9310, RTL9330 and RTL9607 SoCs.
=20
 	  This driver can also be built as a module. If so, the module will
 	  be called i2c-rtl9300.
diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 954f95681639..bc4d3c80d808 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -153,6 +153,13 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
=20
+#define RTL9330_I2C_MST_CTRL				0x14
+#define RTL9330_I2C_MST_MEMADDR_CTRL			0x24
+#define RTL9330_I2C_MST_DATA				0x34
+#define RTL9330_I2C_MST_REG_STRIDE			0x4
+#define RTL9330_I2C_MST_DATA_STRIDE			0x10
+#define RTL9330_I2C_NUM_CTRLS				4
+
 static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c_ctrl *ctrl, u32 re=
g, u16 len)
 {
 	int ret;
@@ -255,6 +262,32 @@ static int rtl9300_i2c_config_clock(u32 clock_freq, s=
truct rtl9300_i2c_chan *cha
 	return 0;
 }
=20
+static int rtl9330_i2c_config_chan(struct rtl9300_i2c_ctrl *ctrl,
+				 struct rtl9300_i2c_chan *chan)
+{
+	return regmap_field_write(ctrl->fields[F_CLK_DIV], chan->clk_div);
+}
+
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
+		return dev_err_probe(chan->ctrl->i2c->dev, -EINVAL,
+				     "Unsupported clock-frequency %u\n", clock_freq);
+	}
+
+	return 0;
+}
+
 static int rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
 {
 	struct rtl9300_i2c *i2c =3D chan->ctrl->i2c;
@@ -727,6 +760,32 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_=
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
+	.misc_init =3D rtl9300_i2c_init,
+	.rd_reg =3D RTL9330_I2C_MST_DATA,
+	.wd_reg =3D RTL9330_I2C_MST_DATA,
+	.num_ctrls =3D RTL9330_I2C_NUM_CTRLS,
+	.ctrl_stride =3D RTL9330_I2C_MST_REG_STRIDE,
+	.data_stride =3D RTL9330_I2C_MST_DATA_STRIDE,
+	.max_nchan =3D 1,
+	.max_data_len =3D RTL9300_I2C_MAX_DATA_LEN,
+	.reg_addr_8bit_len =3D RTL9300_REG_ADDR_8BIT_LEN,
+};
+
 static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data =3D {
 	.field_desc =3D {
 		[F_SCL_SEL]		=3D GLB_REG_FIELD(RTL9607_IO_MODE_EN, 13, 14),
@@ -762,6 +821,7 @@ static const struct of_device_id i2c_rtl9300_dt_ids[] =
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

