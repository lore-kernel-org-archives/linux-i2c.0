Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237601;
	b=VirhiS+Cig7T9LWmNHBaDIp5DQ9nf7gCWnhA1EmybtqVM7TA+llhcxY44QNtWAjgxVSx
	 G1WQmVBSv3QwB2VDAmiKuhpar796TPPl3tOGji84CgnD78UbqoJcvypYyx1NA+XgCqvYc
	 1nwQ0GYuAd418fFNUrc/5loeQp+NevSf+3AlWVXlfnlfboHrM/jojs54j2dgxuPcziSZd
	 3eFsasOar10y+UMW9nvafsUKvlLJ5CDwttvUTNY4c7DQLzpPr5crR5ttonAD3WNlm94F6
	 hsBK6+ItHxSonhsBNgCD+8rb+AelJwbISIcKBV/3zrA0H+VfC6KqHbB+apcRKqFwuSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237601;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=vOP4ITIkv7WZAAy5Of8YesJ0pmYUzzpOfj8fbsZ0i28=;
	b=IrzgkkJjQEgaIgYm/7An3ncBCZZmihizkk1L/z+8Qaejk4sk4J+p/d60PgtU2zP94rhW
	 3bVwGuBfyZLSkQ1JOtjRiHpyo7R8V2zoyE9VlmjfVMyKX27EvEyrx7CVmGpmAeBcZnWgU
	 nNWYBtt715acRszYPh67W8cxayDlInbWHADDK5Uy/Ir6w3Tc4CHOgJfyvm0s6ESX2sxhv
	 AUho/R9l3jCKNnyQSWqCZtUmRylkZKgft9asqGKawJ1HVOLz5bkQF/n1Wvius8TS0TTCE
	 E7/e9CDb1nbeCH6XouHFKP2AEbTz8GiTOOd5VsGx38E1ohHSXmG+0z48sYK5Pj91D3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Oaiyfn7y;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D5D606A320
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D5D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Oaiyfn7y
DKIM2-Signature:  i=1; m=1; t=1798237598;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:jZ3ZRAX5ASKjdf8joF72V5eYG2XS
   HNn24upf1RXUFDyqFlLBsMu+Cj0Aznt5qH3d0V6pdCBgi08dRahKIYZr5pdAhFzcMnCeVFiXMkk
   xNGHFVmJUUr+yHIPaxDdhlZrhs0Zidm4zUr5AEPMFExdYDymU2KWmdCg9LJjViVmXV/9A6LN5U4
   Z7EEqU1AWVd2RpbEKq/eEF/zvNn8TmnUDlC/Ph+Lg2siAJmsU0d/+vjGxfRqE3yrJr8s8M7FTO0
   6dnAfs2YRnmCEWsT+vI+4gc188gGkJYaJwYivUke+vTNmu06C0DdNVdDMPWFzUGfCTjeuyE8yPK
   Nd1MzkcxG4nF4Q==;
Message-Instance:  m=1;
 h=sha256:
   VguAXQMVPJs6NaxQLISxxkWxEwuoQYhPpI08QhedCTk=:
   fGtWSFCn8S4RR0QURJn4T4EM81G7AwIXWeKaWpupRg8=,
  sha512:
   KtXzmfa7HkPA8SXSscKSlzDO6I3nw40y9wiYWmAy45UvsWhMJXw83gs5AVIQnkhBOEgEyObtDa4svDYJ+6z0kw==:
   iJyWzzZNgcCW3nzePCdivLFo1ScgT/zs2iATE9zGZ1GcARBdsApmtYd18QEViUrk0DlUDNw+aClfisv4TQvPUQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237587; x=1798842387; i=jonas@jonasjelonek.de;
	bh=vOP4ITIkv7WZAAy5Of8YesJ0pmYUzzpOfj8fbsZ0i28=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Oaiyfn7yWKUtOiDRIdEJxEocmrB2tJM3RjDMMhqdwjHcVuxsdoZjEcbV/T/hTupd
	 8G2JiPSu9JhedDKUBxQlsqWQvRk8b3+TnkK+Ub83128HIIBorZf+z6676+B3Jrc/Q
	 faKwxtSTZEQULyPIV9OPCQpitDDv33tGhDSJErI/OIERX1poCcEB7qgvRbDaNUrFX
	 Mp+TBWhx1guiKlALspS/FRcCQ3pkXJhHAfHaDUmheuae7dbUTnTAg7UfXKm2HYOWl
	 mzs50v7QDPByjH4HJka/DSKRhJeuGcDiXUopz1KM6JfYs4unB54fQ0y/Qz2ZMDaSB
	 pyj2kNrK350CgFufqA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M7NaW-1xiKCd0UVY-0064Ar; Fri, 25
 Dec 2026 23:26:27 +0100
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
Subject: [PATCH v3 7/9] i2c: rtl9300: prepare for multiple controllers per device
Date: Fri, 25 Dec 2026 22:26:09 +0000
Message-ID: <20261225222611.470496-8-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:jQ8Y48fHN3nlhRRTo+9Qlr5KHQztjhgrsKmXJJXa6A7/iwV4t3W
 X7kHX3dwEe3v+bOSgXmA/YaMoQ71L/o/MlSxEMLUIOtZOfvGxEDVt31pqRwwz39fvwTEdmA
 9/oG3Fn4Oc3KBsD5GPtztcWMATdR3e+wFphhNKHvwVQD20uf5M2BuvtrMaQDEMM2kFVmIFP
 AR4E3m/zwjk2xegKqynkA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:nbOqu1ZGgv4=;E8k4w/0gsNefqktSFSFNZP1ptrQ
 0u3pQMMRyuZbntQbFtIVJpsAiW0TQQ6NHKezcIrRp8YpGgtjxqHaCaGYto1ZYa3VaZ+OX5uNl
 XBVVSfzgmO9J6B39V/siVGfH9EK24Qlz7ecJb3+smwbB8tV8Rap1FU/AW+AQmDLV/jnI4MQjI
 uOp1zghe0CPoBqdDq/2ku5ES7uWWSJxAblhTsSb7XiZn7gz+SauggjbpCh4L4qcXpXTLWSDmO
 Pc88r5QUueuyoTel5a/Z/yxDy9ml8Z+FQRh6LTA6W6I1vUH+bgaMT7nr+nfEoGII9hHhZSVF9
 hwVAbZxBqwi+PRXQPhFrvgul+M9c/2+qnkoxQaklZVBraD33lS5TMYPooRCEqx3INb/sMWdb4
 7HulR9mOwon7/yqR/BF6pBeP9eUfRyMW8k3tYcodx5osV9LjrFDMK7gLR3a8qrYvJcT7wwEju
 /yim0KP9rNaaAfRercnms3lHXQsCZri1KhVECqws139bjC1lfaNp/Dqal1ffCIKxl69N/Jeae
 d/IWgF8vFeFJYwfram7vUI+hHHZYcd11H9TuQyvKbl4SyPHO2xlofv67Coswa2LRtGMEW3lBh
 h4BQ/oc8uuHbNmbJGpkAULhyOCVvQITt8yNmLs9UGbhEANQ1E8s4q108e43733r/NSTTyyiQP
 Y0J/lt0LsEKU0aPWnzrNgTwFJVsN4t8hzkmj2Ckz/xBtJhYkV82AN34S/Q7+uqe7/4NqegXnE
 ZJcVfxh5sD8xqCLPPEqFBTROnMS2GoBnmuUntEVX3762whO4os/cBjRCP645mNP4y6b6CbYi2
 fzxdLJ3V0e07gL1ieJtfcbsNIjb5k79qYLO7FVAvm24cKwnHgp+PS1XPsoKKe8Lw4gDKfEor8
 +TwigWxlYD0UxXCG3NFi8XgZAerbCTxvhp0UGOvdrp7SY4GRveR5I/O/7XDgYoJLZfzbevUVH
 USIvvyLG0wPyED1SgENjIV+ahevwg6DpYr3tZp50luvHXL4WCdUnyy1WzE7zj8BcOoS3t90cy
 /5VW7vTUa68SHDFkL8CfAShhd+CAwk/pxtfWb9tJuZEW0wdxUyao/fp2VWTmCwQ4HRmTHX2Cr
 Le794CpcyF9bKFPnHmfP0sr64dLsI/v8ZBpoVRBEiQy7b9w+IqvkP40c7LjjiZUpdmpa232ER
 N755E20NEE4zsJnJW1CaUgsTbPJq1NE+/TgnmXdtmT6PGVl5268MlhmuIbGgjCHJuKcQePR9C
 3newRxzm/gJRdVaza4tB5XaAxojukX8CyfOWVztssiYBdzvpKRjq910LKZ8cMqLnNJ5FBBsb1
 FVNYYh6O4Jb3PCi3IQijf4jAlcM/9W4kIktf7NmS+XORwwKY5fqXKCw/hbg+kTNSj7o04cGVd
 BG8DH2d71IaepCemBwmMRMSG7Tc/T4G99PNgqupw4UyQR6eUV+c28iRwIZ6eFHEz3K6ET2BOv
 ltlz1VBPAed9BPniQp28nLKwsR20XA8xrBZlzSd4RsSfyUVgahpAaYP0gks2PXrxJ7hfhEIGf
 XeRV+Hq+fXhJwuAxEPAfTFTx4POtbOqyiukFJzSvwEbW15yGxtAm4TwSbYWUiR0hLok/ucWOP
 yhh2q6mfdLn6GnK7B7/Se9IwWyR1JVVv3qCSTtoC7wnmz+G8XLOwJvZKb/74olD2I3ADict3+
 rJhQFt4F1rc2blOpA3DWfRBeWlBb5mlSsKQSStQQdcYugXW+uN52+K7ZqZ0NTcLoVPoKrpqdQ
 lcOEbYrLOijshoZsbiNpRljl91vpU53gDJQ/aiahbbfv9Q/KTFB/4zbjhGTSRBpQOMuQ5tbtR
 cWZn0a7NGk8/50xIal/IoM8Hejhpi/JQTxOoqGAZfPjgNco7zsFp7zuBkwv7tsNmUvZA90/fj
 niujyc3x00BaNiPY9KsRDHYtp3He0kW4k2vC67IRhvdj4UiEwVDdZ5W7xMxiUDKbz3lGm3ak6
 56KiFT6lYHpN+OZp8wAeoHpBBNTIibVi+BrBeI6CGIh6DOrZz3NmTUEyKwUocryyHdsFdqO1W
 MjgdT20noqequm0ocaBab/Vh990etJiV4V0RvuQ+sn4cZroImGKS95DxsGGf4swMnrFS8j1b2
 7+J4uR1ZcoNiEbTLtbgbw3qh9eh6DSntKl6CyIEpjvjLl3mq7qgRxQ9VY6fZnEUsrWdcyYg3k
 8wn4SZgUEs42Jy6v98VFX3DLQq6P/b3qp2EbJHphWXHHLZ3mkcQOZbnWHhtp0TiNj+RLP2c+5
 SPI5QS2kJ409MYsvj4yIb0go9PHs5SjQjmIrenqrUeDl4zxfKtjWhNj6IlCLjSG3sMBx5jpy9
 76aToWNwghmW19S4rQxlRdZTlgqxnN7lqWKp/1UVlpnRwFYQkFPoLuXCj3TvUNWkO2bQ8fhn9
 M1E9nqU6ErU6AfOdPKpR3VqinXoSSRTn6bfE7vOcTXgZu48Q0HGoUG9e4dbPq0RWrVwExUca1
 knKnpwts8bQPXZ004A/jJBd1fWdpQS/JyzO6u1c0Hgg+VBiFwUVVO2sG1qfZzNKknlmMuHxiT
 2qI12/WXnWRl2yTanN2jfKmFQ17fi4VOaO4O6qrZuxjy1Isrs905cQqgquZ3d05401nYfmlJk
 x9FR1K3g7smM0Xl1yjIwdnETf2jc7hQw8FisdaxlOFczMFbZK6szx7Chy6qdVxvr8/jBguvzm
 SR5YltiiK5pMRsY0pO+IGg8xKYiVChKLIfiRSw+va4gfc9j6jSy6bY8be8oU64zOcSFvEXlml
 qxcxJmF6rHAgpSjRB9SNykf1+Nalztm02hf6jwJ8jC1wVed9OErV0+EuRAZb6Uu+Y5NYP2910
 Ikewx0xaX2sOIKRiqT7+Bk1mXnVFlan26eqI9nQM+1fVwC0WgE3uANSlVfmfFeiylyHnFUwUM
 Ow38E29v9pGqr3pswLLa5SdeMxitXmLUQu8Gf+Bo=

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

