Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237614;
	b=KmGpDqbhlzVdu/303YNjO8V9MAOGEmKfbkmyB/b8eJaZpHxlWxkZxW9frR93eBTD7E7P
	 1vUlztpsg+0lTkdjBrC9b8kfM90ZNhpfFx2zMiartMorxT+zvcmwE8iULs1EJVcJyD6X3
	 qMcnJwYn9uvf7lsCyXVLsb3NyZpAMYhA8p7LIgTyDkJzfX+ts2ulcbo8OO3Uch0dXG9Z5
	 rah4V39BMoRgITe8/nygTYS1ny9gw6UEsQeIzN7SqQFDIvk0DLKDy1/nrd+QEJIxGmKB4
	 Utw4m8lhjObngiuqKfwwP/nKCmOc5MAUNpz8OJ9z60cFO4b5lqlwfSocquRkQ7sRAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237614;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=+TGgdsG4c4d91TsNKTF9JauDH7IFTeK4BO+GwrdkiEY=;
	b=UVPaXVK5JlU/qWuh2GWpTSQZtLwqPWMvx2GARD0JSfF6wjwEdc44uA+2bR2jRPLAN8Na
	 2ypXSYUrGt8uI0ZT8fDGkLcHx4RRV1hUINEI49rr372/Q9koMEdKZbHFtG9WO37UwaxwX
	 A0RSfxnPeRjqJE9FZcYQVR4PCwwLAhJ0rWJEN+2xMyLoS7BZBhl1psWLJrM65Qc8Ugr+m
	 sfFPri5LXhWSjTiBCthw7IUpmQSxRqsfg88b9UT1jSy7Hr4E3Z30B2ReTQZdeqgNfocpx
	 6nXSVvqIP5lOJdqvAoFwGOgpIMu55/1Il6kz/MTltNTNzUQtUCXXMj+hloVLzkIU8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=xtDENiV+;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911B9606A32C
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=xtDENiV+
DKIM2-Signature:  i=1; m=1; t=1798237611;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:p54J1ZgXNGuMUtSwgPS4NaQiH4Gw
   0izg2sXs3qsPPjnc4e+c/yEIh5AiqC7cBqBpbDVyVKXgTOpDI5HUr+qmb9jpBIWX9n2EN0x1OUr
   +t11S9xWHnlNJco075az+uXan0TkycuomZc1iDwvx6LQOHSS6+eXL/9wPoeSwYErZZhqE9pN7fa
   qSkqXL7qA5VqWoljMR84iOHJu7YIxJsuLC4AOCi+6WghPAimlTpfF1arxJJkQUy9PwqGjZnlQtv
   XfFg2ylYwKpzGoJjlvbRHzE2gh7Z9lVEU8otr8TVFL+MuzCgSDwSy1+qRkYvXxu6Oqf/irPNY69
   eBS87ihwJPImzw==;
Message-Instance:  m=1;
 h=sha256:
   jGQwt9M6lvdbdvFuAmOOMySDyIXe96AojkTF7XEg+pY=:
   pmOn3ncb88wQjzvU0k0l+WF40UN03qW81leJ6nrbtqU=,
  sha512:
   Rfy3hoYpu5l1m/KJ532NFVkppVPdceDmfgoejjSUwd+XIzfd4MXzvGK1RumaYbKIcG3UjfVyg5Qn1utISGVTgw==:
   GT8IVHHwib+ftAmOU8oJyTRK0De/hOPzQ9LEck/86bKEeO6UzUmHbO17cESu2iDRJfB0lN+4AVUZYAUAzRf8pw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237586; x=1798842386; i=jonas@jonasjelonek.de;
	bh=+TGgdsG4c4d91TsNKTF9JauDH7IFTeK4BO+GwrdkiEY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=xtDENiV+89GJkfHpQ7OvSOQ5BS04vvnYhZXVXmq+VKXzn27NE66LZY/Sqq4eNQy8
	 jjRR4RsxuaD+hkUsvTg1ne4h+wttEanqwsA6h7svHAjbhJzoMDIh42Be5c6cGRzsW
	 VsYRUBN4kyaNumgs+nafX85JUFhFpfY+8SVWwAbXx4iMfiN0f15u8oAtH7ZfJhitt
	 UU6Wl76oTjmEe49f15mYkYookSTKOKUBcd7qCnRdC1SyDUgU3BENVStvyyy+Z0szl
	 /F3gQ9zVeKcJEGyWqy44sQTAbh5rt//74R69nJhDhGr8Vd3HlAxCYlF02ViMLyvk1
	 YYJsQpmR/TRkM66fmA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N5CMP-1yO9A72zSv-013yEi; Fri, 25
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
Subject: [PATCH v3 6/9] i2c: rtl9300: separate controller state from device resources
Date: Fri, 25 Dec 2026 22:26:08 +0000
Message-ID: <20261225222611.470496-7-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:fknU/RBMA44nceT4t1YCsjCQ96BCoXpuhTXh3y5zE1T3D7juz6v
 cv5GFV6GwI68wnci5sTgJTXA6bnZyu4fGdpnMgab5gdzOCfvZQH49B7Pz4BdiJdUga/gnH3
 KTt7Xya7Vj6RpBMS9T0DwgDSi5tLx3GZf8n6AJ/qZIE+F4rmgALfREeT+hmGsA4rWPUJtYI
 s67I5URXJf3Dmn7DHJ67Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:c8gY1W2tXy0=;xohozLNNDf3W5FSdgNMMj/LJDeD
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

