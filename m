Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542208;
	b=w51xFtWB2+uNS7dUdEZq5kX9gpVLP/JQRh1qMqqpP5u2yvX3s6QidjIRB2j+GLCSWq8a
	 q5cy5Acn6fKwdbrh9PlPhP1THkpJEePEKICQHUoTMGcRz+5IoUe7ZCmfDxOQJH8D0a0Qn
	 nKgrQ9mv/AXSSKfrGxCMZ9JFbTqIEDbEqlLR6LJkBSNx36WzIkgkeQV3oFAH5mc7YfCva
	 Lvfnsa/u3ELtTiNCaViS1Cj/q5Oj//TBrlJ4GAhw4SkAuuIoara8b9lqjqqPtRwDA2PYR
	 Ra8j5i2jJVJzweaUTgHVvrwWPdbYiUriEH7NuM4Q2htLQFjNNegpZfwQltOtHlltNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542208;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=vOP4ITIkv7WZAAy5Of8YesJ0pmYUzzpOfj8fbsZ0i28=;
	b=W6IadWv+jLSFhp4JBjCItzMXj7TTXBC730/Dml1Xf3opKCAosCDxvSac0J7ND/AE2xH1
	 inerMWbyaMIKejAZ+OdUBcDZTQ3AMcCdc0eVuicpNiSSeVPu5Yaq4wDwumHiS20x79maq
	 X0+zrnqU3fw2khJYJxC2A78Ip4138wFunUEqM7EM9Rkgwo2LtCayw94DmFyZsL38i9n9B
	 5JxpHqQ7WjxH12VN40V2O2CieWU3KdsGvFTVIHNTPl6cg6Qtu4z6Yaxlbj2079ay4ibPE
	 sR8beAwLs1lKKi6Y56Ga07FX74rVCNFTKQzns6D6xTbAbfT7bIMay6yFrp752CM4y9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b="gJ3/0DMh";
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D92D606A330
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 11:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D92D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=gJ3/0DMh
DKIM2-Signature:  i=1; m=1; t=1798542205;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:iiZ/+ZDsY3OcARYkYH5BMAd1ssKt
   ZFGY84O8U4zXPvY2mcvDFEvhKIFH01gp4cB9eq7N+J4WfyD0qRu9mJljxS4Ghhgm8H5VbUouypF
   v23ZcD4tbBMh7iRimICGgN5LzTcMJpEWwCTd51xd2V+kxNJDXFiMIVqRUqKDCHznb8ldqUHt4za
   tdAJ5LoUNiF7VcvepQnwBYH2pDCzDbJ+iAsjlPa2Ni+UnufHOcBAcUYbnslV208wdvnqM6QLvoL
   g5AUaf4ZPQREZMtjVRLU734/NiEk0yN0FETaJ8PRPaxdqKK8eRzUy20hsC7b++ondd0e2TD2KiY
   kZSqVDCi4EVFIA==;
Message-Instance:  m=1;
 h=sha256:
   F1k/ekU9dC7zI5PD11JPrBxKGGzxU/ryarR2uSj23XY=:
   fGtWSFCn8S4RR0QURJn4T4EM81G7AwIXWeKaWpupRg8=,
  sha512:
   ORfMnZslfpRHd/wvwcCPbzNsEBT7nguYQX5LXDd+hSuBETQRtyknJXunA00XAYrco4shy/gdHBwcldKrQzPHWA==:
   iJyWzzZNgcCW3nzePCdivLFo1ScgT/zs2iATE9zGZ1GcARBdsApmtYd18QEViUrk0DlUDNw+aClfisv4TQvPUQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542166; x=1799146966; i=jonas@jonasjelonek.de;
	bh=vOP4ITIkv7WZAAy5Of8YesJ0pmYUzzpOfj8fbsZ0i28=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=gJ3/0DMhEodb3e2AqQgS5S90IC4UKY0Db0PqVzMqUqPwPSTplAUQPHK5KS/Qw0dl
	 4W9ygodA/oL8hsLcM35wLNLLFC6MRI1bHuRyUWk1uXW0oX/+updtgYeE8ccB8uef2
	 0aOHvfzTeQ9nH2GNqUygAEUQITn54FVI4bgtpaSsKp5/hFZzQ9a5CppuUnRXy8keM
	 7FnH6ZJ6u3BJgabIrCCDcjPG3Fvmun86Sl50zr3x1ISu8JqTo5JvNCgBuvETi684k
	 afvJB75DAZhaxt/+3X1NwgkKS4q9/Vcunda4IzeVmKgMPx5k54mPI0NiIFsxbYmkv
	 LVy2ZfZQ9MbJlLX7gw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MD9jV-1xZSR50Gn3-00BsSe; Tue, 29
 Dec 2026 12:02:46 +0100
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
Subject: [PATCH v4 7/9] i2c: rtl9300: prepare for multiple controllers per device
Date: Tue, 29 Dec 2026 11:02:26 +0000
Message-ID: <20261229110228.3051048-8-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:y6Ct4U/Q6cFtJ6fesfyv6KpIEwheC+8rEJD3sB1qiqDEVZGOGcS
 iN+J+1u+ll7nOwTC2G6ogJRAXu4dpjv1j3YfoL+BOGuTL7fbCw/muU8PX9XAro20B9SiZJa
 g4WUuKOqsaJR3z253fauKCJCL9r5rViXdlUVgCnqGxFo6LfZoIOjk4boZXty2SQ3tC4gHPH
 w2XPHb+97w3hkXMbOF46w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:V0fRwl5dYZA=;CfgZOhjO6TFQoA+m3JG1cO/5Zym
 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

Probe creates only controller 0 and interprets every bus child as an SDA
channel. Adding a multi-controller engine directly to that path would mix
common topology handling and register setup with variant-specific support.

Allocate controller and channel storage from variant limits using counted
flexible arrays. Build fixed register contexts using per-controller and
data-buffer strides, discover controller IDs from bus children for
multi-controller variants, and initialize all contexts before adapter
registration. Keep transaction locks per controller and propagate clock
configuration errors.

Existing variants retain one controller and zero strides, preserving their
SDA-channel enumeration, register mappings and clock behavior.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 163 ++++++++++++++++++++++---------
 1 file changed, 115 insertions(+), 48 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index d3ce58663644..954f95681639 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -6,6 +6,7 @@
 #include <linux/i2c-mux.h>
 #include <linux/mfd/syscon.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
@@ -68,10 +69,13 @@ struct rtl9300_i2c_drv_data {
 	struct rtl9300_i2c_reg_field field_desc[F_NUM_FIELDS];
 	int (*select_scl)(struct rtl9300_i2c_ctrl *ctrl, u8 scl);
 	int (*config_chan)(struct rtl9300_i2c_ctrl *ctrl, struct rtl9300_i2c_cha=
n *chan);
-	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
+	int (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
 	int (*misc_init)(struct rtl9300_i2c_ctrl *ctrl);
 	u32 rd_reg;
 	u32 wd_reg;
+	u8 num_ctrls;
+	u8 ctrl_stride;
+	u8 data_stride;
 	u8 max_nchan;
 	u8 max_data_len;
 	u8 reg_addr_8bit_len;
@@ -89,7 +93,8 @@ struct rtl9300_i2c {
 	struct device *dev;
 	struct clk *clk;
 	u32 reg_base;
-	struct rtl9300_i2c_ctrl *ctrl;
+	unsigned int num_ctrls;
+	struct rtl9300_i2c_ctrl *ctrls[] __counted_by(num_ctrls);
 };
=20
 struct rtl9300_i2c_ctrl {
@@ -97,11 +102,13 @@ struct rtl9300_i2c_ctrl {
 	struct regmap_field *fields[F_NUM_FIELDS];
 	u32 rd_reg;
 	u32 wd_reg;
+	u8 id;
 	u8 scl_num;
 	u8 sda_num;
 	/* Serialize channels sharing this controller, not other controllers. */
 	struct mutex lock;
-	struct rtl9300_i2c_chan chans[RTL9310_I2C_MUX_NCHAN];
+	unsigned int num_chans;
+	struct rtl9300_i2c_chan chans[] __counted_by(num_chans);
 };
=20
 DEFINE_GUARD(rtl9300_i2c_ctrl, struct rtl9300_i2c_ctrl *,
@@ -146,7 +153,6 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
=20
-
 static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c_ctrl *ctrl, u32 re=
g, u16 len)
 {
 	int ret;
@@ -223,7 +229,7 @@ static int rtl9607_i2c_config_chan(struct rtl9300_i2c_=
ctrl *ctrl,
 	return 0;
 }
=20
-static void rtl9300_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
+static int rtl9300_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
 {
 	struct rtl9300_i2c *i2c =3D chan->ctrl->i2c;
=20
@@ -245,13 +251,17 @@ static void rtl9300_i2c_config_clock(u32 clock_freq,=
 struct rtl9300_i2c_chan *ch
 			 chan->sda_num, clock_freq);
 		break;
 	}
+
+	return 0;
 }
=20
-static void rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
+static int rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_ch=
an *chan)
 {
 	struct rtl9300_i2c *i2c =3D chan->ctrl->i2c;
=20
 	chan->clk_div =3D clk_get_rate(i2c->clk) / clock_freq - 1;
+
+	return 0;
 }
=20
 static int rtl9300_i2c_read(struct rtl9300_i2c_ctrl *ctrl, u8 *buf, u8 le=
n)
@@ -486,6 +496,55 @@ static int rtl9607_i2c_init(struct rtl9300_i2c_ctrl *=
ctrl)
 	return regmap_field_write(ctrl->fields[F_EXT_SCK_5MS], 1);
 }
=20
+static int rtl9300_i2c_add_ctrl(struct rtl9300_i2c *i2c, u32 id, u32 scl_=
num)
+{
+	const struct rtl9300_i2c_drv_data *drv_data =3D device_get_match_data(i2=
c->dev);
+	struct reg_field fields[F_NUM_FIELDS];
+	struct rtl9300_i2c_ctrl *ctrl;
+	struct device *dev =3D i2c->dev;
+	u32 reg_base;
+	int ret, i;
+
+	if (id >=3D i2c->num_ctrls)
+		return dev_err_probe(dev, -EINVAL, "Invalid controller number %u\n", id=
);
+	if (i2c->ctrls[id])
+		return dev_err_probe(dev, -EINVAL, "Duplicate controller number %u\n", =
id);
+
+	ctrl =3D devm_kzalloc_flex(dev, *ctrl, chans, drv_data->max_nchan);
+	if (!ctrl)
+		return -ENOMEM;
+
+	ctrl->num_chans =3D drv_data->max_nchan;
+	ctrl->i2c =3D i2c;
+	ctrl->id =3D id;
+	ctrl->scl_num =3D scl_num;
+	/* Client probing may transfer as soon as its adapter is registered. */
+	ctrl->sda_num =3D 0xff;
+	mutex_init(&ctrl->lock);
+
+	reg_base =3D i2c->reg_base + id * drv_data->ctrl_stride;
+	ctrl->rd_reg =3D i2c->reg_base + drv_data->rd_reg + id * drv_data->data_=
stride;
+	ctrl->wd_reg =3D i2c->reg_base + drv_data->wd_reg + id * drv_data->data_=
stride;
+	/* The shared field descriptions need per-controller address adjustments=
. */
+	for (i =3D 0; i < F_NUM_FIELDS; i++) {
+		fields[i] =3D drv_data->field_desc[i].field;
+		if (drv_data->field_desc[i].scope =3D=3D REG_SCOPE_CTRL)
+			fields[i].reg +=3D reg_base;
+	}
+	ret =3D devm_regmap_field_bulk_alloc(dev, i2c->regmap, ctrl->fields,
+					  fields, F_NUM_FIELDS);
+	if (ret)
+		return ret;
+
+	ret =3D drv_data->misc_init(ctrl);
+	if (ret)
+		return ret;
+
+	i2c->ctrls[id] =3D ctrl;
+
+	return 0;
+}
+
 static int rtl9300_i2c_add_adapter(struct rtl9300_i2c_ctrl *ctrl,
 				   struct rtl9300_i2c_chan *chan,
 				   struct device_node *node, u32 sda_num)
@@ -503,7 +562,9 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c_=
ctrl *ctrl,
=20
 	chan->sda_num =3D sda_num;
 	chan->ctrl =3D ctrl;
-	drv_data->config_clock(clock_freq, chan);
+	ret =3D drv_data->config_clock(clock_freq, chan);
+	if (ret)
+		return ret;
=20
 	adap->owner =3D THIS_MODULE;
 	adap->algo =3D &rtl9300_i2c_algo;
@@ -512,7 +573,11 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c=
_ctrl *ctrl,
 	adap->dev.parent =3D dev;
 	i2c_set_adapdata(adap, chan);
 	adap->dev.of_node =3D node;
-	snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), sd=
a_num);
+	if (i2c->num_ctrls > 1)
+		snprintf(adap->name, sizeof(adap->name), "%s controller %u",
+			 dev_name(dev), ctrl->id);
+	else
+		snprintf(adap->name, sizeof(adap->name), "%s SDA%d\n", dev_name(dev), s=
da_num);
=20
 	return devm_i2c_add_adapter(dev, adap);
 }
@@ -523,33 +588,21 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	struct rtl9300_i2c *i2c;
 	const struct rtl9300_i2c_drv_data *drv_data;
 	struct rtl9300_i2c_ctrl *ctrl;
-	struct reg_field fields[F_NUM_FIELDS];
-	u32 scl_num, sda_num;
+	u32 scl_num, bus_num;
 	int ret, i =3D 0;
=20
-	i2c =3D devm_kzalloc_obj(dev, *i2c);
+	drv_data =3D device_get_match_data(dev);
+	i2c =3D devm_kzalloc_flex(dev, *i2c, ctrls, drv_data->num_ctrls);
 	if (!i2c)
 		return -ENOMEM;
-
-	ctrl =3D devm_kzalloc_obj(dev, *ctrl);
-	if (!ctrl)
-		return -ENOMEM;
-	ctrl->i2c =3D i2c;
-	i2c->ctrl =3D ctrl;
-
-	/*
-	 * No channel is configured yet. Adapter registration probes the client
-	 * drivers, and their first transfers must configure the controller.
-	 */
-	ctrl->sda_num =3D 0xff;
+	i2c->num_ctrls =3D drv_data->num_ctrls;
=20
 	i2c->regmap =3D syscon_node_to_regmap(dev->parent->of_node);
 	if (IS_ERR(i2c->regmap))
 		return PTR_ERR(i2c->regmap);
 	i2c->dev =3D dev;
=20
-	mutex_init(&ctrl->lock);
-
+	/* The syscon regmap uses switch-core-relative register offsets. */
 	ret =3D device_property_read_u32(dev, "reg", &i2c->reg_base);
 	if (ret)
 		return ret;
@@ -557,46 +610,57 @@ static int rtl9300_i2c_probe(struct platform_device =
*pdev)
 	ret =3D device_property_read_u32(dev, "realtek,scl", &scl_num);
 	if (ret || scl_num !=3D 1)
 		scl_num =3D 0;
-	ctrl->scl_num =3D scl_num;
=20
 	platform_set_drvdata(pdev, i2c);
=20
-	drv_data =3D device_get_match_data(dev);
-	if (device_get_child_node_count(dev) > drv_data->max_nchan)
+	if (i2c->num_ctrls =3D=3D 1 &&
+	    device_get_child_node_count(dev) > drv_data->max_nchan)
 		return dev_err_probe(dev, -EINVAL, "Too many channels\n");
=20
-	ctrl->rd_reg =3D i2c->reg_base + drv_data->rd_reg;
-	ctrl->wd_reg =3D i2c->reg_base + drv_data->wd_reg;
-	for (i =3D 0; i < F_NUM_FIELDS; i++) {
-		fields[i] =3D drv_data->field_desc[i].field;
-		if (drv_data->field_desc[i].scope =3D=3D REG_SCOPE_CTRL)
-			fields[i].reg +=3D i2c->reg_base;
-	}
-	ret =3D devm_regmap_field_bulk_alloc(dev, i2c->regmap, ctrl->fields,
-					  fields, F_NUM_FIELDS);
-	if (ret)
-		return ret;
-
 	i2c->clk =3D devm_clk_get_optional_enabled(dev, NULL);
 	if (IS_ERR(i2c->clk))
 		return dev_err_probe(dev, PTR_ERR(i2c->clk), "Failed to enable i2c cloc=
k\n");
=20
-	ret =3D drv_data->misc_init(ctrl);
-	if (ret)
-		return ret;
+	if (i2c->num_ctrls =3D=3D 1) {
+		ret =3D rtl9300_i2c_add_ctrl(i2c, 0, scl_num);
+		if (ret)
+			return ret;
+	} else {
+		for_each_available_child_of_node_scoped(dev->of_node, child) {
+			ret =3D of_property_read_u32(child, "reg", &bus_num);
+			if (ret)
+				return ret;
=20
-	i =3D 0;
+			ret =3D rtl9300_i2c_add_ctrl(i2c, bus_num, 0);
+			if (ret)
+				return ret;
+		}
+	}
+
+	/* All controller state must outlive the adapters and their client devic=
es. */
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
-		struct rtl9300_i2c_chan *chan =3D &ctrl->chans[i];
+		struct rtl9300_i2c_chan *chan;
=20
-		ret =3D of_property_read_u32(child, "reg", &sda_num);
+		ret =3D of_property_read_u32(child, "reg", &bus_num);
 		if (ret)
 			return ret;
=20
-		ret =3D rtl9300_i2c_add_adapter(ctrl, chan, child, sda_num);
+		if (i2c->num_ctrls > 1) {
+			if (bus_num >=3D i2c->num_ctrls || !i2c->ctrls[bus_num])
+				return dev_err_probe(dev, -EINVAL,
+						     "Controller %u was not initialized\n",
+						     bus_num);
+			ctrl =3D i2c->ctrls[bus_num];
+			chan =3D &ctrl->chans[0];
+			bus_num =3D 0;
+		} else {
+			ctrl =3D i2c->ctrls[0];
+			chan =3D &ctrl->chans[i++];
+		}
+
+		ret =3D rtl9300_i2c_add_adapter(ctrl, chan, child, bus_num);
 		if (ret)
 			return ret;
-		i++;
 	}
=20
 	return 0;
@@ -629,6 +693,7 @@ static const struct rtl9300_i2c_drv_data rtl9300_i2c_d=
rv_data =3D {
 	.misc_init =3D rtl9300_i2c_init,
 	.rd_reg =3D RTL9300_I2C_MST_DATA_WORD0,
 	.wd_reg =3D RTL9300_I2C_MST_DATA_WORD0,
+	.num_ctrls =3D 1,
 	.max_nchan =3D RTL9300_I2C_MUX_NCHAN,
 	.max_data_len =3D RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len =3D RTL9300_REG_ADDR_8BIT_LEN,
@@ -656,6 +721,7 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_d=
rv_data =3D {
 	.misc_init =3D rtl9300_i2c_init,
 	.rd_reg =3D RTL9310_I2C_MST_DATA_CTRL,
 	.wd_reg =3D RTL9310_I2C_MST_DATA_CTRL,
+	.num_ctrls =3D 1,
 	.max_nchan =3D RTL9310_I2C_MUX_NCHAN,
 	.max_data_len =3D RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len =3D RTL9300_REG_ADDR_8BIT_LEN,
@@ -681,6 +747,7 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_d=
rv_data =3D {
 	.misc_init =3D rtl9607_i2c_init,
 	.rd_reg =3D RTL9607_I2C_IND_RD,
 	.wd_reg =3D RTL9607_I2C_IND_WD,
+	.num_ctrls =3D 1,
 	.max_nchan =3D RTL9607_I2C_MUX_NCHAN,
 	.max_data_len =3D RTL9607_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len =3D RTL9607_REG_ADDR_8BIT_LEN,
=2D-=20
2.53.0

