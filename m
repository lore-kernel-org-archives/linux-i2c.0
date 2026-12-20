Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809008;
	b=Cij9YIOLAidf1Iwj1KpxO0AnCwQP5gv+wiFMhcGG9UajM9Dak0zV2SY64tJjMJ/Kq5Sc
	 DRIh48BYBe1xzx2tw9gCVn0lZS10L/1g+kzzLZD9YXrSrWnPXRtoPcWazd823hvCA4WyF
	 jcB+L7xZHRdwhgxTN/8vF3kH4AfTZsQrBouLzv2VEHD9WKocaC0JZMYItXXFZWrHhj7D7
	 Tqa/FTbuybzvEHK8lYq+OU6ftppX9UNpm8nGlH/YxXZw2QK5iLEpDwGFSKyqnwNt8uCLA
	 lXfGN7FprKL3pB+YWq1wHYkdgSmtJtrN3ZMrXWuWdyNL4jrwbeKvkOMBKLw3yFU/lNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809008;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=SmftZirxYMHFUVJXt7g/sgx2ts/pi8vHJkmdAuRo0UI=;
	b=VrOtRFNWQvCysccnS1vM0A15aNyVGdS6dF/2lKfFjCUvQt3v9XUR/B4TxEgoOb8l9aK2
	 T/XjO4Gww4z27nYgB1axGmRPUMQ2WAng1muC4/kRfFcvYNh42MbYJWjY0+ligk28mhkPB
	 gJ6EJ45AaZz3ET00tMAZY+3dUFEHaQa7g0l3ymxQifQlpl/ziBH8N8W7rgZi5an/0zneD
	 nX4D/yd8e0iluWfmkvMuvlKm3knaIh1X+Gbc2lJFztXROx/fPre8gRTty9fu9Uvk7k6E8
	 VOlugfXUTR84KUkheZuEsmyoYIi+rWvfCG2n2AacfvY7JppsxQLYW419ToiT2xrzikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=n5xGsUXa;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE9C606A32F
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE9C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=n5xGsUXa
DKIM2-Signature:  i=1; m=1; t=1797809005;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:vfoiyoUgMeNzvt0FETevDhKVcrUi
   KD1JN/bV0HSc2EMTstLO91TtfOi+U8Wnw01igAsp5YzjroO2JXdGsFQKA05ZZf/oyWgoDgxocaX
   U7Jqf+2XEqCzNy0/ASNVz7GrEAc74m918ukzq3GQeY+Ny2WWkPdrbdPgF8x731At5lTcMg2Dn0D
   +28PVVLzhUlYOsdO2JCPnPvKsDzhrGKYuTvKff4h/EsjzMs1YGMbO7KJ4IQUtEp9YcXqZo0vMHa
   1a9Nfz7vz/G8LbZEA2f1GBfXvW2WXBXklwqb7RVrrqPti0osddfDyRgyDiW5gPZe0p5oAl+lHfV
   drrYwXQtl5soSg==;
Message-Instance:  m=1;
 h=sha256:
   VtWwynoKbusE9n5TJXZ3m0j1LsY2Zqu04vIph5fcK0c=:
   zccaFSyPmHNlRt5kReK5lOkX/9fsEcxu8Q/kunB6OnI=,
  sha512:
   Nslgjyrcek2F7EdZ+L5LRr5Is+yaqrALXa/wf3AoQkc2k31PNFYgnM2rlzZH4Poeo5Kt7BSonrWU/BEz9/SclA==:
   K7gWeQc9PB/YmSr1gKiGzNG/qnuXtyaXRdXljYE2Yb4cCWWBbc2HKMOCnIp02JDbSAukxtuY2v8pZ+tYKpishQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808996; x=1798413796; i=jonas@jonasjelonek.de;
	bh=SmftZirxYMHFUVJXt7g/sgx2ts/pi8vHJkmdAuRo0UI=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=n5xGsUXa4kPYZCPmiBBdH6TQsey0zDIA3XoSms/ggotdNyp9bKUJrMD0HfsN1aMl
	 qSKGaCyeAhNZ4PjTn8nvKBVV5HqRMkbtf30CfgNM1sp+xTa6VicERWuQW2sjYPynn
	 H5mYc+LWNr9+tV8dul4BSGOw/M3SanonryrfWjiJD32/5XBYyaNzuQhX3utQ/APVr
	 SkfojK+b1UNqKx4tlvfwqq4wnxjZQCU//AxuqULMPbd0EvjyHPw4WkY9OY9QauIWx
	 +FKPsbq8b+24hGAM+LBFCQnNtSRs6x+3RwoCLzXnq6tjbxiN0+ZLqDXO897oBb5fT
	 sUvxjbZKbwGGuyBSMg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N5lvf-1yQV9U3QZn-014XAv; Mon, 21
 Dec 2026 00:23:15 +0100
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
Subject: [PATCH v2 6/6] i2c: rtl9300: add support for RTL9330 family
Date: Sun, 20 Dec 2026 23:23:05 +0000
Message-ID: <20261220232305.2548219-7-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:9OHkFbY86MKzSAG+trVN+dJmgPdppW72k/qEWb3znIC/omoMnHN
 LObXq4xAcP2cTaXP0pPqZ7iTnwQAh3cMNbfmMMqU5Bzw4l7zVrFSpREhoBYfhveND1j1GvJ
 l6GA8HpLdtN3cx87Pb5lsD9d3gHcmn+cTHcYbP0FBdhk3AvNs/Oovg0pGHKHtH0CKbEpwk3
 a81dBhXeqvaCwkvcAhwNA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:m+dc9lWigFA=;YYelCc9JBUwnUU9qW9Z5nGeU47H
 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

RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
pairs. Register one adapter on each master node, with clients directly
below it, while retaining the SDA-channel layout for existing variants.

The control banks and data buffers have different per-master strides.
Validate all four switch-core-relative register ranges against a complete
master layout so inconsistent resources cannot silently select registers
from different masters. Keep the existing control and address field
calculations and use the matched data-buffer address.

Use the SCL_DIV encodings for 50, 100 and 400 kHz, without SCL/SDA
selection. Reject unsupported RTL9330 clock frequencies and permit
ARCH_REALTEK builds.

Add myself as a maintainer for RTL9330-family support.

Tested on RTL9335.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 MAINTAINERS                      |   1 +
 drivers/i2c/busses/Kconfig       |   4 +-
 drivers/i2c/busses/i2c-rtl9300.c | 147 +++++++++++++++++++++++++++++--
 3 files changed, 144 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0042b2037eaf..d4d333f216d7 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24576,6 +24576,7 @@ F:	drivers/net/wireless/realtek/rtl8xxxu/
=20
 RTL9300 I2C DRIVER (rtl9300-i2c)
 M:	Chris Packham <chris.packham@alliedtelesis.co.nz>
+M:	Jonas Jelonek <jonas@jonasjelonek.de>
 L:	linux-i2c@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index add0e4174b06..972667b4d235 100644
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
index 5c2e22cf696a..29d156b94b12 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -6,8 +6,10 @@
 #include <linux/i2c-mux.h>
 #include <linux/mfd/syscon.h>
 #include <linux/mutex.h>
+#include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/string.h>
 #include <linux/unaligned.h>
=20
 enum rtl9300_bus_freq {
@@ -66,13 +68,15 @@ struct rtl9300_i2c_drv_data {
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
@@ -137,6 +141,41 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
=20
+#define RTL9330_I2C_MST_CTRL				0x10
+#define RTL9330_I2C_MST_MEMADDR_CTRL			0x20
+#define RTL9330_I2C_MST_CTRL0(n)			(0x1004 + 4 * (n))
+#define RTL9330_I2C_MST_CTRL1(n)			(0x1014 + 4 * (n))
+#define RTL9330_I2C_MST_MEMADDR(n)			(0x1024 + 4 * (n))
+#define RTL9330_I2C_MST_DATA(n)				(0x1034 + 16 * (n))
+
+enum rtl9330_i2c_resource {
+	RTL9330_I2C_RES_CTRL0,
+	RTL9330_I2C_RES_CTRL1,
+	RTL9330_I2C_RES_MEMADDR,
+	RTL9330_I2C_RES_DATA,
+	RTL9330_I2C_NUM_RESOURCES,
+};
+
+static const u64 rtl9330_i2c_master_regs[][RTL9330_I2C_NUM_RESOURCES] =3D=
 {
+	/* ctrl0, ctrl1, memaddr, data */
+	{
+		RTL9330_I2C_MST_CTRL0(0), RTL9330_I2C_MST_CTRL1(0),
+		RTL9330_I2C_MST_MEMADDR(0), RTL9330_I2C_MST_DATA(0),
+	},
+	{
+		RTL9330_I2C_MST_CTRL0(1), RTL9330_I2C_MST_CTRL1(1),
+		RTL9330_I2C_MST_MEMADDR(1), RTL9330_I2C_MST_DATA(1),
+	},
+	{
+		RTL9330_I2C_MST_CTRL0(2), RTL9330_I2C_MST_CTRL1(2),
+		RTL9330_I2C_MST_MEMADDR(2), RTL9330_I2C_MST_DATA(2),
+	},
+	{
+		RTL9330_I2C_MST_CTRL0(3), RTL9330_I2C_MST_CTRL1(3),
+		RTL9330_I2C_MST_MEMADDR(3), RTL9330_I2C_MST_DATA(3),
+	},
+};
+
 static int rtl9300_i2c_reg_addr_set(struct rtl9300_i2c *i2c, u32 reg, u16=
 len)
 {
 	int ret;
@@ -209,7 +248,7 @@ static int rtl9607_i2c_config_chan(struct rtl9300_i2c =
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
@@ -231,13 +270,42 @@ static void rtl9300_i2c_config_clock(u32 clock_freq,=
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
+		return dev_err_probe(chan->i2c->dev, -EINVAL,
+				     "Unsupported clock-frequency %u\n", clock_freq);
+	}
+
+	return 0;
 }
=20
-static void rtl9607_i2c_config_clock(u32 clock_freq, struct rtl9300_i2c_c=
han *chan)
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
@@ -465,6 +533,42 @@ static int rtl9607_i2c_init(struct rtl9300_i2c *i2c)
 	return regmap_field_write(i2c->fields[F_EXT_SCK_5MS], 1);
 }
=20
+static int rtl9330_i2c_init(struct rtl9300_i2c *i2c)
+{
+	struct device *dev =3D i2c->dev;
+	struct device_node *np =3D dev->of_node;
+	u64 regs[RTL9330_I2C_NUM_RESOURCES], size;
+	u32 expected_size;
+	int ret, i;
+
+	if (of_n_addr_cells(np) !=3D 1 || of_n_size_cells(np) !=3D 1)
+		return dev_err_probe(dev, -EINVAL, "Invalid parent address or size cell=
s\n");
+
+	if (of_property_count_u32_elems(np, "reg") !=3D 2 * RTL9330_I2C_NUM_RESO=
URCES)
+		return dev_err_probe(dev, -EINVAL, "Invalid number of register ranges\n=
");
+
+	/* Keep switch-core-relative offsets for the parent's regmap. */
+	for (i =3D 0; i < RTL9330_I2C_NUM_RESOURCES; i++) {
+		expected_size =3D i =3D=3D RTL9330_I2C_RES_DATA ?
+				RTL9300_I2C_MAX_DATA_LEN : sizeof(u32);
+		ret =3D of_property_read_reg(np, i, &regs[i], &size);
+		if (ret || size !=3D expected_size)
+			return dev_err_probe(dev, -EINVAL, "Invalid register range %d\n", i);
+	}
+
+	for (i =3D 0; i < ARRAY_SIZE(rtl9330_i2c_master_regs); i++) {
+		if (memcmp(regs, rtl9330_i2c_master_regs[i], sizeof(regs)))
+			continue;
+
+		i2c->rd_reg =3D rtl9330_i2c_master_regs[i][RTL9330_I2C_RES_DATA];
+		i2c->wd_reg =3D i2c->rd_reg;
+
+		return rtl9300_i2c_init(i2c);
+	}
+
+	return dev_err_probe(dev, -EINVAL, "Invalid master register layout\n");
+}
+
 static int rtl9300_i2c_add_adapter(struct rtl9300_i2c *i2c,
 				   struct rtl9300_i2c_chan *chan,
 				   struct device_node *node, u32 sda_num)
@@ -481,7 +585,9 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c =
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
@@ -490,7 +596,10 @@ static int rtl9300_i2c_add_adapter(struct rtl9300_i2c=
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
@@ -533,7 +642,7 @@ static int rtl9300_i2c_probe(struct platform_device *p=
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
@@ -556,6 +665,9 @@ static int rtl9300_i2c_probe(struct platform_device *p=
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
@@ -632,6 +744,28 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_=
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
@@ -666,6 +800,7 @@ static const struct of_device_id i2c_rtl9300_dt_ids[] =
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

