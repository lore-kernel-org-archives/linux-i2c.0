Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542199;
	b=PDyAgIOT14D/zDp5302lswbzIAWMH9SLaClWNo5J66krzJnOsikNy0Jn5bxm92EeeiAC
	 tdS2ZZPvpqmDiBE3Hq9B9kHQlFDl/USmfT9QXK6/f2PDWZ67ee4WQPbqbW19dI355q5rO
	 FfHL3mgRQ2SiOf+M2G0R+NDxiLk6xN8sF5AWiVpVviFoQ5chXTigyJn0XToENVMorXdRF
	 7XoVV2S4d/jDuqxtZ1q1EZIMgWEdg1l8PMJT4/Uj85vbeuiFPrSmH3jY/IXAzmbTpgRkL
	 ysuZdUi5PikkUmR9UIP1nrtoitPiSCpPGXha3ctuzZ//y4SvtX7Cp25lOccIzYWZ+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542199;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=+TGgdsG4c4d91TsNKTF9JauDH7IFTeK4BO+GwrdkiEY=;
	b=Y1hEtFp51Jyk9jMsjAAU6/IKiQY0aWRdlbQQRIwAwt9abbwvUf6LvD2p0F3WBFr8GOMy
	 a6Mf+IXFeAb6dpXws869jQAQsX55dBgqZNJJRcH7eXMCR1R42rPBN6twQgAlB7ABt9UfT
	 ELp6H+XBvrcv6r+jLMKFc1o2uPaA8mBtUXFJPjsEIuRAj/H1LPu+xp9bzjHEmXVLT1VC1
	 qCPh4yfkIN3p0asSjmaQMIuNXY/sDPuLFKdxLCVOMxENzBZOSdvjrFjiNMNm/6xZsS8OJ
	 Uv5ZqQu3KJWyE2cqqmktzpql9T+PGQ2rfMCd3IZnUsWmc1JpWCgIg6mX1H28IHKX2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=wIPnQ8WO;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B531606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B531606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=wIPnQ8WO
DKIM2-Signature:  i=1; m=1; t=1798542196;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:eApfYcf1r+Bsr7XwcIe2n/BqyzG0
   BlOfRUnlqUzisfgZIcMkcHDApOr6p/B8uYKxwHWkY1NlACbGkjgsXRu4WZ9Ga10HP5dCImPw9Ot
   Ariv3J8Zr7EKSGz3GWJZmEV/Cjd19ieXPAlh8R4HcQFUQxP1OL3zB5iIgNqqaKc8O2eaUB+UAiD
   j8HjP2lGFV1WooOD2fkqsXt9SsDZxd0zBqrcUv3lUwdWe/KyrQi3Vm0O8PyhCgxuRl+g5SNsu6H
   oSUPwYrqf1qAiBM4R978oi+G7KsNz05pRbQcDNGzax1BWr7tH1QU0IJgqrrjzZ8k36IWci+iigY
   2WwTzIOoEErxEQ==;
Message-Instance:  m=1;
 h=sha256:
   d29xlF+hO7zoNoZ6TVfE9QhaIAcFO+G7xShTajzGJ+8=:
   pmOn3ncb88wQjzvU0k0l+WF40UN03qW81leJ6nrbtqU=,
  sha512:
   0Als1QaCKP+RP3nXgmm3u5cmJv8qkxr/WmUKmY1H+3TQ/NglvX21mNnzMecQNMUv30YjvDhRzfXJcIfFE9x6fw==:
   GT8IVHHwib+ftAmOU8oJyTRK0De/hOPzQ9LEck/86bKEeO6UzUmHbO17cESu2iDRJfB0lN+4AVUZYAUAzRf8pw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542165; x=1799146965; i=jonas@jonasjelonek.de;
	bh=+TGgdsG4c4d91TsNKTF9JauDH7IFTeK4BO+GwrdkiEY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=wIPnQ8WOcPGw4lID/iRvBZ5dFwd4yV4gGb071jdYlRwlsXLCJYe0iQ9ivQie+Jvw
	 wYCXjzu9Cfwdlqycftzr7RYYqFxfIG16ZujDvb2dlw4isp87nVfpZ/Hr35zulcPaI
	 FHyQRKgDqID+kXfAJddc6xYuGq7PTMpgrUCfWWAlnh8ZTkTFQFG01xSVFvU6ou9DS
	 BW9NTk8Uig92IP2XzGZ6Sgp4xYR2XI2d168S45YxG8JFtTKYey3ivo5jfvUIqj4mc
	 9IeW/r1njuFl5YdGeaYmFsWka+I0Z6cc15MGlWimObMRysBZZoSOEQ3+g4tfltxA6
	 8SqtbigFg3+9hE7NLQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N6Kl7-1yNyea2hI1-0154Vk; Tue, 29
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
Subject: [PATCH v4 6/9] i2c: rtl9300: separate controller state from device resources
Date: Tue, 29 Dec 2026 11:02:25 +0000
Message-ID: <20261229110228.3051048-7-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:fs4e7CcDpFJ1nc0yOBx27gfy8URYbEevvGgdr03U6xPn0cKhDvu
 vK1jS4hXgnwM+GjE2+CvDqCJfdX928e+gudK1U4Qjr8ns/JU6Z6h2LF0HO+ZU/S/HE6cLIq
 VN0C38kBGe7LOcFxMmgJcqPN0I1zxyx3vQQfJHQ6MB1n2gCFG+SoPMO9MDm7sTxBJfczZ6v
 /lCZVqOBzvHxkVh2b8z+Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ALH+m9HbtEU=;NtW0cSEEBswRqd4dCoND2SxGwz1
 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

The device context combines shared resources with one controller's
transaction state. This implicitly ties register and lock ownership to
platform-device ownership, which does not suit an I2C engine containing
several independent controllers.

Move register fields, buffers, channel-selection state and the transaction
mutex into a controller context. Channels reference that context while
the device retains the shared regmap and clock. Existing variants keep one
controller with unchanged DT and transfer behavior.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 179 ++++++++++++++++++-------------
 1 file changed, 104 insertions(+), 75 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index f075e9b687ad..d3ce58663644 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -8,6 +8,7 @@
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 #include <linux/unaligned.h>
=20
 enum rtl9300_bus_freq {
@@ -22,10 +23,11 @@ enum rtl9300_bus_freq {
=20
=20
 struct rtl9300_i2c;
+struct rtl9300_i2c_ctrl;
=20
 struct rtl9300_i2c_chan {
 	struct i2c_adapter adap;
-	struct rtl9300_i2c *i2c;
+	struct rtl9300_i2c_ctrl *ctrl;
 	enum rtl9300_bus_freq bus_freq;
 	u8 sda_num;
 	u32 clk_div;
@@ -33,7 +35,7 @@ struct rtl9300_i2c_chan {
=20
 enum rtl9300_i2c_reg_scope {
 	REG_SCOPE_GLOBAL,
-	REG_SCOPE_MASTER,
+	REG_SCOPE_CTRL,
 };
=20
 struct rtl9300_i2c_reg_field {
@@ -64,10 +66,10 @@ enum rtl9300_i2c_reg_fields {
=20
 struct rtl9300_i2c_drv_data {
 	struct rtl9300_i2c_reg_field field_desc[F_NUM_FIELDS];
-	int (*select_scl)(struct rtl9300_i2c *i2c, u8 scl);
-	int (*config_chan)(struct rtl9300_i2c *i2c, struct rtl9300_i2c_chan *cha=
n);
+	int (*select_scl)(struct rtl9300_i2c_ctrl *ctrl, u8 scl);
+	int (*config_chan)(struct rtl9300_i2c_ctrl *ctrl, struct rtl9300_i2c_cha=
n *chan);
 	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
-	int (*misc_init)(struct rtl9300_i2c *i2c);
+	int (*misc_init)(struct rtl9300_i2c_ctrl *ctrl);
 	u32 rd_reg;
 	u32 wd_reg;
 	u8 max_nchan;
@@ -85,18 +87,25 @@ struct rtl9300_i2c_drv_data {
 struct rtl9300_i2c {
 	struct regmap *regmap;
 	struct device *dev;
-	struct rtl9300_i2c_chan chans[RTL9310_I2C_MUX_NCHAN];
-	struct regmap_field *fields[F_NUM_FIELDS];
+	struct clk *clk;
 	u32 reg_base;
+	struct rtl9300_i2c_ctrl *ctrl;
+};
+
+struct rtl9300_i2c_ctrl {
+	struct rtl9300_i2c *i2c;
+	struct regmap_field *fields[F_NUM_FIELDS];
 	u32 rd_reg;
 	u32 wd_reg;
 	u8 scl_num;
 	u8 sda_num;
+	/* Serialize channels sharing this controller, not other controllers. */
 	struct mutex lock;
-	struct clk *clk;
+	struct rtl9300_i2c_chan chans[RTL9310_I2C_MUX_NCHAN];
 };
=20
-DEFINE_GUARD(rtl9300_i2c, struct rtl9300_i2c *, mutex_lock(&_T->lock), mu=
tex_unlock(&_T->lock))
+DEFINE_GUARD(rtl9300_i2c_ctrl, struct rtl9300_i2c_ctrl *,
+	     mutex_lock(&_T->lock), mutex_unlock(&_T->lock))
=20
 enum rtl9300_i2c_xfer_type {
 	RTL9300_I2C_XFER_BYTE,
@@ -137,81 +146,86 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
=20
-static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c *i2c, u32 reg, u16=
 len)
+
+static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c_ctrl *ctrl, u32 re=
g, u16 len)
 {
 	int ret;
=20
-	ret =3D regmap_field_write(i2c->fields[F_MEM_ADDR_WIDTH], len);
+	ret =3D regmap_field_write(ctrl->fields[F_MEM_ADDR_WIDTH], len);
 	if (ret)
 		return ret;
=20
-	return regmap_field_write(i2c->fields[F_MEM_ADDR], reg);
+	return regmap_field_write(ctrl->fields[F_MEM_ADDR], reg);
 }
=20
-static int rtl9300_i2c_select_scl(struct rtl9300_i2c *i2c, u8 scl)
+static int rtl9300_i2c_select_scl(struct rtl9300_i2c_ctrl *ctrl, u8 scl)
 {
-	return regmap_field_write(i2c->fields[F_SCL_SEL], 1);
+	return regmap_field_write(ctrl->fields[F_SCL_SEL], 1);
 }
=20
-static int rtl9310_i2c_select_scl(struct rtl9300_i2c *i2c, u8 scl)
+static int rtl9310_i2c_select_scl(struct rtl9300_i2c_ctrl *ctrl, u8 scl)
 {
-	return regmap_field_update_bits(i2c->fields[F_SCL_SEL], BIT(scl), BIT(sc=
l));
+	return regmap_field_update_bits(ctrl->fields[F_SCL_SEL], BIT(scl), BIT(s=
cl));
 }
=20
-static int rtl9300_i2c_config_chan(struct rtl9300_i2c *i2c, struct rtl930=
0_i2c_chan *chan)
+static int rtl9300_i2c_config_chan(struct rtl9300_i2c_ctrl *ctrl,
+				 struct rtl9300_i2c_chan *chan)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
 	int ret;
=20
-	if (i2c->sda_num =3D=3D chan->sda_num)
+	if (ctrl->sda_num =3D=3D chan->sda_num)
 		return 0;
=20
-	ret =3D regmap_field_write(i2c->fields[F_SCL_FREQ], chan->bus_freq);
+	ret =3D regmap_field_write(ctrl->fields[F_SCL_FREQ], chan->bus_freq);
 	if (ret)
 		return ret;
=20
 	drv_data =3D device_get_match_data(i2c->dev);
-	ret =3D drv_data->select_scl(i2c, i2c->scl_num);
+	ret =3D drv_data->select_scl(ctrl, ctrl->scl_num);
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_update_bits(i2c->fields[F_SDA_SEL], BIT(chan->sda_n=
um),
+	ret =3D regmap_field_update_bits(ctrl->fields[F_SDA_SEL], BIT(chan->sda_=
num),
 				       BIT(chan->sda_num));
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_write(i2c->fields[F_SDA_OUT_SEL], chan->sda_num);
+	ret =3D regmap_field_write(ctrl->fields[F_SDA_OUT_SEL], chan->sda_num);
 	if (ret)
 		return ret;
=20
-	i2c->sda_num =3D chan->sda_num;
+	ctrl->sda_num =3D chan->sda_num;
 	return 0;
 }
=20
-static int rtl9607_i2c_config_chan(struct rtl9300_i2c *i2c, struct rtl930=
0_i2c_chan *chan)
+static int rtl9607_i2c_config_chan(struct rtl9300_i2c_ctrl *ctrl,
+				 struct rtl9300_i2c_chan *chan)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
 	int ret;
=20
-	if (i2c->sda_num =3D=3D chan->sda_num)
+	if (ctrl->sda_num =3D=3D chan->sda_num)
 		return 0;
=20
-	ret =3D regmap_field_write(i2c->fields[F_CLK_DIV], chan->clk_div);
+	ret =3D regmap_field_write(ctrl->fields[F_CLK_DIV], chan->clk_div);
 	if (ret)
 		return ret;
=20
 	drv_data =3D device_get_match_data(i2c->dev);
-	ret =3D drv_data->select_scl(i2c, i2c->scl_num);
+	ret =3D drv_data->select_scl(ctrl, ctrl->scl_num);
 	if (ret)
 		return ret;
=20
-	i2c->sda_num =3D chan->sda_num;
+	ctrl->sda_num =3D chan->sda_num;
 	return 0;
 }
=20
 static void rtl9300_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
 {
-	struct rtl9300_i2c *i2c =3D chan->i2c;
+	struct rtl9300_i2c *i2c =3D chan->ctrl->i2c;
=20
 	switch (clock_freq) {
 	case I2C_MAX_STANDARD_MODE_FREQ:
@@ -235,20 +249,21 @@ static void rtl9300_i2c_config_clock(u32 clock_freq,=
 struct rtl9300_i2c_chan *ch
=20
 static void rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
 {
-	struct rtl9300_i2c *i2c =3D chan->i2c;
+	struct rtl9300_i2c *i2c =3D chan->ctrl->i2c;
=20
 	chan->clk_div =3D clk_get_rate(i2c->clk) / clock_freq - 1;
 }
=20
-static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
+static int rtl9300_i2c_read(struct rtl9300_i2c_ctrl *ctrl, u8 *buf, u8 le=
n)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	u32 vals[4] =3D {};
 	int i, ret;
=20
 	if (len > 16)
 		return -EIO;
=20
-	ret =3D regmap_bulk_read(i2c->regmap, i2c->rd_reg, vals, ARRAY_SIZE(vals=
));
+	ret =3D regmap_bulk_read(i2c->regmap, ctrl->rd_reg, vals, ARRAY_SIZE(val=
s));
 	if (ret)
 		return ret;
=20
@@ -260,8 +275,9 @@ static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u=
8 *buf, u8 len)
 	return 0;
 }
=20
-static int rtl9300_i2c_write(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
+static int rtl9300_i2c_write(struct rtl9300_i2c_ctrl *ctrl, u8 *buf, u8 l=
en)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	u32 vals[4] =3D {};
 	int i;
=20
@@ -275,16 +291,18 @@ static int rtl9300_i2c_write(struct rtl9300_i2c *i2c=
, u8 *buf, u8 len)
 		vals[reg] |=3D buf[i] << shift;
 	}
=20
-	return regmap_bulk_write(i2c->regmap, i2c->wd_reg, vals, ARRAY_SIZE(vals=
));
+	return regmap_bulk_write(i2c->regmap, ctrl->wd_reg, vals, ARRAY_SIZE(val=
s));
 }
=20
-static int rtl9300_i2c_writel(struct rtl9300_i2c *i2c, u32 data)
+static int rtl9300_i2c_writel(struct rtl9300_i2c_ctrl *ctrl, u32 data)
 {
-	return regmap_write(i2c->regmap, i2c->wd_reg, data);
+	return regmap_write(ctrl->i2c->regmap, ctrl->wd_reg, data);
 }
=20
-static int rtl9300_i2c_prepare_xfer(struct rtl9300_i2c *i2c, struct rtl93=
00_i2c_xfer *xfer)
+static int rtl9300_i2c_prepare_xfer(struct rtl9300_i2c_ctrl *ctrl,
+				  struct rtl9300_i2c_xfer *xfer)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
 	int ret;
=20
@@ -292,32 +310,32 @@ static int rtl9300_i2c_prepare_xfer(struct rtl9300_i=
2c *i2c, struct rtl9300_i2c_
 	if (xfer->data_len < 1 || xfer->data_len > drv_data->max_data_len)
 		return -EINVAL;
=20
-	ret =3D regmap_field_write(i2c->fields[F_DEV_ADDR], xfer->dev_addr);
+	ret =3D regmap_field_write(ctrl->fields[F_DEV_ADDR], xfer->dev_addr);
 	if (ret)
 		return ret;
=20
-	ret =3D rtl9300_i2c_reg_addr_set(i2c, xfer->reg_addr, xfer->reg_addr_len=
);
+	ret =3D rtl9300_i2c_reg_addr_set(ctrl, xfer->reg_addr, xfer->reg_addr_le=
n);
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_write(i2c->fields[F_RWOP], xfer->write);
+	ret =3D regmap_field_write(ctrl->fields[F_RWOP], xfer->write);
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_write(i2c->fields[F_DATA_WIDTH], (xfer->data_len - =
1) & 0xf);
+	ret =3D regmap_field_write(ctrl->fields[F_DATA_WIDTH], (xfer->data_len -=
 1) & 0xf);
 	if (ret)
 		return ret;
=20
 	if (xfer->write) {
 		switch (xfer->type) {
 		case RTL9300_I2C_XFER_BYTE:
-			ret =3D rtl9300_i2c_writel(i2c, *xfer->data);
+			ret =3D rtl9300_i2c_writel(ctrl, *xfer->data);
 			break;
 		case RTL9300_I2C_XFER_WORD:
-			ret =3D rtl9300_i2c_writel(i2c, get_unaligned((const u16 *)xfer->data)=
);
+			ret =3D rtl9300_i2c_writel(ctrl, get_unaligned((const u16 *)xfer->data=
));
 			break;
 		default:
-			ret =3D rtl9300_i2c_write(i2c, xfer->data, xfer->data_len);
+			ret =3D rtl9300_i2c_write(ctrl, xfer->data, xfer->data_len);
 			break;
 		}
 	}
@@ -325,20 +343,22 @@ static int rtl9300_i2c_prepare_xfer(struct rtl9300_i=
2c *i2c, struct rtl9300_i2c_
 	return ret;
 }
=20
-static int rtl9300_i2c_do_xfer(struct rtl9300_i2c *i2c, struct rtl9300_i2=
c_xfer *xfer)
+static int rtl9300_i2c_do_xfer(struct rtl9300_i2c_ctrl *ctrl,
+			     struct rtl9300_i2c_xfer *xfer)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	u32 val;
 	int ret;
=20
-	ret =3D regmap_field_write(i2c->fields[F_I2C_TRIG], 1);
+	ret =3D regmap_field_write(ctrl->fields[F_I2C_TRIG], 1);
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_read_poll_timeout(i2c->fields[F_BUSY], val, !val, 1=
00, 100000);
+	ret =3D regmap_field_read_poll_timeout(ctrl->fields[F_BUSY], val, !val, =
100, 100000);
 	if (ret)
 		return ret;
=20
-	ret =3D regmap_field_read(i2c->fields[F_I2C_FAIL], &val);
+	ret =3D regmap_field_read(ctrl->fields[F_I2C_FAIL], &val);
 	if (ret)
 		return ret;
 	if (val)
@@ -347,21 +367,21 @@ static int rtl9300_i2c_do_xfer(struct rtl9300_i2c *i=
2c, struct rtl9300_i2c_xfer
 	if (!xfer->write) {
 		switch (xfer->type) {
 		case RTL9300_I2C_XFER_BYTE:
-			ret =3D regmap_read(i2c->regmap, i2c->rd_reg, &val);
+			ret =3D regmap_read(i2c->regmap, ctrl->rd_reg, &val);
 			if (ret)
 				return ret;
=20
 			*xfer->data =3D val & 0xff;
 			break;
 		case RTL9300_I2C_XFER_WORD:
-			ret =3D regmap_read(i2c->regmap, i2c->rd_reg, &val);
+			ret =3D regmap_read(i2c->regmap, ctrl->rd_reg, &val);
 			if (ret)
 				return ret;
=20
 			put_unaligned(val & 0xffff, (u16*)xfer->data);
 			break;
 		default:
-			ret =3D rtl9300_i2c_read(i2c, xfer->data, xfer->data_len);
+			ret =3D rtl9300_i2c_read(ctrl, xfer->data, xfer->data_len);
 			if (ret)
 				return ret;
 			break;
@@ -377,17 +397,18 @@ static int rtl9300_i2c_smbus_xfer(struct i2c_adapter=
 *adap, u16 addr, unsigned s
 {
 	struct rtl9300_i2c_chan *chan =3D i2c_get_adapdata(adap);
 	const struct rtl9300_i2c_drv_data *drv_data;
-	struct rtl9300_i2c *i2c =3D chan->i2c;
+	struct rtl9300_i2c_ctrl *ctrl =3D chan->ctrl;
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	struct rtl9300_i2c_xfer xfer =3D {0};
 	int ret;
=20
 	if (addr > 0x7f)
 		return -EINVAL;
=20
-	guard(rtl9300_i2c)(i2c);
+	guard(rtl9300_i2c_ctrl)(ctrl);
=20
 	drv_data =3D device_get_match_data(i2c->dev);
-	ret =3D drv_data->config_chan(i2c, chan);
+	ret =3D drv_data->config_chan(ctrl, chan);
 	if (ret)
 		return ret;
=20
@@ -429,11 +450,11 @@ static int rtl9300_i2c_smbus_xfer(struct i2c_adapter=
 *adap, u16 addr, unsigned s
 		return -EOPNOTSUPP;
 	}
=20
-	ret =3D rtl9300_i2c_prepare_xfer(i2c, &xfer);
+	ret =3D rtl9300_i2c_prepare_xfer(ctrl, &xfer);
 	if (ret)
 		return ret;
=20
-	return rtl9300_i2c_do_xfer(i2c, &xfer);
+	return rtl9300_i2c_do_xfer(ctrl, &xfer);
 }
=20
 static u32 rtl9300_i2c_func(struct i2c_adapter *a)
@@ -454,21 +475,22 @@ static struct i2c_adapter_quirks rtl9300_i2c_quirks =
=3D {
 	.max_write_len	=3D 16,
 };
=20
-static int rtl9300_i2c_init(struct rtl9300_i2c *i2c)
+static int rtl9300_i2c_init(struct rtl9300_i2c_ctrl *ctrl)
 {
 	/* only use standard read format */
-	return regmap_field_write(i2c->fields[F_RD_MODE], 0);
+	return regmap_field_write(ctrl->fields[F_RD_MODE], 0);
 }
=20
-static int rtl9607_i2c_init(struct rtl9300_i2c *i2c)
+static int rtl9607_i2c_init(struct rtl9300_i2c_ctrl *ctrl)
 {
-	return regmap_field_write(i2c->fields[F_EXT_SCK_5MS], 1);
+	return regmap_field_write(ctrl->fields[F_EXT_SCK_5MS], 1);
 }
=20
-static int rtl9300_i2c_add_adapter(struct rtl9300_i2c *i2c,
+static int rtl9300_i2c_add_adapter(struct rtl9300_i2c_ctrl *ctrl,
 				   struct rtl9300_i2c_chan *chan,
 				   struct device_node *node, u32 sda_num)
 {
+	struct rtl9300_i2c *i2c =3D ctrl->i2c;
 	const struct rtl9300_i2c_drv_data *drv_data =3D device_get_match_data(i2=
c->dev);
 	struct i2c_adapter *adap =3D &chan->adap;
 	struct device *dev =3D i2c->dev;
@@ -480,7 +502,7 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c =
*i2c,
 		clock_freq =3D I2C_MAX_STANDARD_MODE_FREQ;
=20
 	chan->sda_num =3D sda_num;
-	chan->i2c =3D i2c;
+	chan->ctrl =3D ctrl;
 	drv_data->config_clock(clock_freq, chan);
=20
 	adap->owner =3D THIS_MODULE;
@@ -500,6 +522,7 @@ static int rtl9300_i2c_probe(struct platform_device *p=
dev)
 	struct device *dev =3D &pdev->dev;
 	struct rtl9300_i2c *i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
+	struct rtl9300_i2c_ctrl *ctrl;
 	struct reg_field fields[F_NUM_FIELDS];
 	u32 scl_num, sda_num;
 	int ret, i =3D 0;
@@ -508,18 +531,24 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	if (!i2c)
 		return -ENOMEM;
=20
+	ctrl =3D devm_kzalloc_obj(dev, *ctrl);
+	if (!ctrl)
+		return -ENOMEM;
+	ctrl->i2c =3D i2c;
+	i2c->ctrl =3D ctrl;
+
 	/*
 	 * No channel is configured yet. Adapter registration probes the client
 	 * drivers, and their first transfers must configure the controller.
 	 */
-	i2c->sda_num =3D 0xff;
+	ctrl->sda_num =3D 0xff;
=20
 	i2c->regmap =3D syscon_node_to_regmap(dev->parent->of_node);
 	if (IS_ERR(i2c->regmap))
 		return PTR_ERR(i2c->regmap);
 	i2c->dev =3D dev;
=20
-	mutex_init(&i2c->lock);
+	mutex_init(&ctrl->lock);
=20
 	ret =3D device_property_read_u32(dev, "reg", &i2c->reg_base);
 	if (ret)
@@ -528,23 +557,23 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	ret =3D device_property_read_u32(dev, "realtek,scl", &scl_num);
 	if (ret || scl_num !=3D 1)
 		scl_num =3D 0;
-	i2c->scl_num =3D (u8)scl_num;
+	ctrl->scl_num =3D scl_num;
=20
 	platform_set_drvdata(pdev, i2c);
=20
-	drv_data =3D device_get_match_data(i2c->dev);
+	drv_data =3D device_get_match_data(dev);
 	if (device_get_child_node_count(dev) > drv_data->max_nchan)
 		return dev_err_probe(dev, -EINVAL, "Too many channels\n");
=20
-	i2c->rd_reg =3D i2c->reg_base + drv_data->rd_reg;
-	i2c->wd_reg =3D i2c->reg_base + drv_data->wd_reg;
+	ctrl->rd_reg =3D i2c->reg_base + drv_data->rd_reg;
+	ctrl->wd_reg =3D i2c->reg_base + drv_data->wd_reg;
 	for (i =3D 0; i < F_NUM_FIELDS; i++) {
 		fields[i] =3D drv_data->field_desc[i].field;
-		if (drv_data->field_desc[i].scope =3D=3D REG_SCOPE_MASTER)
+		if (drv_data->field_desc[i].scope =3D=3D REG_SCOPE_CTRL)
 			fields[i].reg +=3D i2c->reg_base;
 	}
-	ret =3D devm_regmap_field_bulk_alloc(dev, i2c->regmap, i2c->fields,
-					   fields, F_NUM_FIELDS);
+	ret =3D devm_regmap_field_bulk_alloc(dev, i2c->regmap, ctrl->fields,
+					  fields, F_NUM_FIELDS);
 	if (ret)
 		return ret;
=20
@@ -552,19 +581,19 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	if (IS_ERR(i2c->clk))
 		return dev_err_probe(dev, PTR_ERR(i2c->clk), "Failed to enable i2c cloc=
k\n");
=20
-	ret =3D drv_data->misc_init(i2c);
+	ret =3D drv_data->misc_init(ctrl);
 	if (ret)
 		return ret;
=20
 	i =3D 0;
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
-		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
+		struct rtl9300_i2c_chan *chan =3D &ctrl->chans[i];
=20
 		ret =3D of_property_read_u32(child, "reg", &sda_num);
 		if (ret)
 			return ret;
=20
-		ret =3D rtl9300_i2c_add_adapter(i2c, chan, child, sda_num);
+		ret =3D rtl9300_i2c_add_adapter(ctrl, chan, child, sda_num);
 		if (ret)
 			return ret;
 		i++;
@@ -576,7 +605,7 @@ static int rtl9300_i2c_probe(struct platform_device *p=
dev)
 #define GLB_REG_FIELD(reg, msb, lsb)    \
 	{ .field =3D REG_FIELD(reg, msb, lsb), .scope =3D REG_SCOPE_GLOBAL }
 #define MST_REG_FIELD(reg, msb, lsb)    \
-	{ .field =3D REG_FIELD(reg, msb, lsb), .scope =3D REG_SCOPE_MASTER }
+	{ .field =3D REG_FIELD(reg, msb, lsb), .scope =3D REG_SCOPE_CTRL }
=20
 static const struct rtl9300_i2c_drv_data rtl9300_i2c_drv_data =3D {
 	.field_desc =3D {
=2D-=20
2.53.0

