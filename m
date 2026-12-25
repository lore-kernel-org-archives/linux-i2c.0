Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237599;
	b=MwdbfXMshyxyNfVKmpGvKpbgGi69qq67+ozeVLtmPtQXvIaZRHZP7IP1OPwjrKV0vQZg
	 QOrj7iCVvqrogzrOoWTW/zadH4u8o8zarpVRmr0DFNLIp9LfqB8UtRuH4GdcJ+ju2F2Zo
	 yCMglv6cLsj4viRBWMMoXA2F9hAESLSlQ+aRowVlSbBGabIbRDlPWceXYcG7s4aM6j3JU
	 HvpO6qq2rqx7wZY8IS607PuEwBWyrUeYguvo8wruy4iw1ppiG+OX2xMcSabuEZJYd8hAB
	 4vXlxXGNEBC8QDrshZgnUCuTwamGtUHrefv1BDp/XV7kFyT7EWyKE6B2IEUS1zsBBQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237599;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=o8Us7qFTVYO+QbzaGvk7IX8cummg4eFbKAYBzxgDbHc=;
	b=cgs6/gAJ7hL2D2L//9KEO0ls/SmKtuVvz+gSJi/FNvV3Ai8SCLsLairzZA4hPH+0StlD
	 zzRtTbje08lFkhBojNG1fdRt3jHkSEeQxt2h+bk+wYEADaeT3TcjbvlY/gBSf5j9IsGXf
	 TZqWsg6/IfjH/hfd8VKO4HtPCKF1wcp9Ppgc8ECT3Cv3HjA4jWySOXRB5z4IcmaSH2uzh
	 MXT967Pr8Syqi58j8O5BDrGmoWiB911j9R2Si0LmInyfm3ptWGbuiK6aGJuVDMQ6M3E+a
	 6ZxMUD5Zs4sEJTB6kLJml57S+oLXZk6R5z4WzcGvCv+NrYd7z1u2iZ/qMrUDn1CjEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=diWACdfM;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099FD606A338
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099FD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=diWACdfM
DKIM2-Signature:  i=1; m=1; t=1798237597;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:1NpriQhXL3usBVgpd2yfVHiD1cit
   zlXZpbBpYBKhS5DTSnEvkV1GI9IPW5d3LRsUNUhhGTLXPpDbd6z/8okJf/OehR7ipAX87FgmaHw
   VkuqT/wBzGM11W9+XF3rFGKF0hhcFM4MkduLhcNVXfRgMrE8YlYMiSPXDejazR1wsvjS1CjdosR
   KGFe1WBkE9gfqLjDwYMOi7mEbsct9I0k0JAnUdxr/ojzFRAXctD7+keHeeOoZ6QzY8K5w51uws/
   BXYxBDz+OLduMJpNCsrJZWC3s1xBIjEEMQ5sxhwucB0lmDHEYNyUmLxWOJB9tViAGP6Sifb2fkG
   JN3ahlYxF0qKwA==;
Message-Instance:  m=1;
 h=sha256:
   AeL/ILvYdlYP0vbY+ciJyoXu1GnAVUGF0uqNHsNVgos=:
   bltSbsHv8/gGdE0gR1jnXTn58KyLo2IF+vUQbvkZEjI=,
  sha512:
   yfFtgeqOmiFoBQ9Y7cOGYCTOGHVeNRqw7Gl70K9LqjwpvTgVno3Wk7QdZOt7xInQcj4gw/jHDcnnhb7dspDsyQ==:
   amX6IYoLIhtxFV8BqhDzsQBdhtf0EI2aNxdp/rf8v09GCampjQ1ic6mzNbYrTfTrtp9q8NS8WpX6Y6nzlWy36w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237588; x=1798842388; i=jonas@jonasjelonek.de;
	bh=o8Us7qFTVYO+QbzaGvk7IX8cummg4eFbKAYBzxgDbHc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=diWACdfMsLYcod6MhhwjI5SBK2SfenAT3smGz2BEfUdlyodUV2Daci/WO4f10xea
	 uRpMlObRKObqhwwyQM93AtB2iOCMzaiU12tP1euOzHmSs1FoEntzQONyqa0DPvzps
	 GqZg54VWFZgxkCzK1q/rXcivGA3Krx0tjRxHAxvZnF94fXoZDGSvakJSAA7OFFZFG
	 A1FhgPaduA2rTyh0e1A+do8X15qe4FhY4LlOqbshNQjUs6vKkLl67WhZtoWWLJrDd
	 Nuhpg5oPVaEy3eh+c2Qyqhio37KwqsMlGQZtcbwGDjKg9LUJFkr4Tzjbw8OrmY650
	 dru8ZLxZD+bVRgpGng==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MJnnV-1xwogc3t6H-00IUvU; Fri, 25
 Dec 2026 23:26:28 +0100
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
Subject: [PATCH v3 9/9] i2c: rtl9300: add support for RTL9330 family
Date: Fri, 25 Dec 2026 22:26:11 +0000
Message-ID: <20261225222611.470496-10-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:bU4SpvO99PtFoJ68nuxJOoxWJa7E+P3+X7ygEzlt2SzCdDIjPTA
 /LELIhEns1N/L9IS00BMeHgAXempPn1L5jTCVAVXRh9adsHs9F6aHEbvf82htw3eq64Sbfy
 RPRMsfvbGeg2UP6swskhzkV2/BJg83FY0HAxxktMX7Hd7Z9ZI4oopuu+um4Axh4oO7wbCkI
 Pyrctp7i1PG06FfKvfAaw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9dr2OEt/sSY=;fFvKGsXPHONsDW522t1sRls47jW
 ufBTkPUc33VfYhYkXAobEg08mYOZZuci8FVWsNGWVoPLDF3bS/hDuG4qf2xcaHaEw4Lu0Y9Ml
 9CTpLw49YQAjhvBLJ/i2AqGe6eo7vMQs110Rk7OYZ7X6lKMWweQdLb7ff7hzW4tL+eAYhGdaX
 lh+74TN4fXi+iGzm+L97/v9tREHC0JpHBqon0PTLKZId9E23Stgr4qGfEpYL8i/LGgEJVhB8u
 M643L2LgL+/7vyp3crnv2ycQcVRvIgcQC3R42ExyxZ1R1ezV5ZiVFP77xOZAdCnF/vOkttOTd
 amOusHKcB5ki5kNH8sO0/hTZHLxn2liK+o/tVQ/iWLqg0QeBCVR/6a41ayBF69jPQPE1oLDKe
 F8fsBww4FXgzJguXx9O6NtlCaco5APQRQixwWR9yMwds1K5t6p7/j1a9EDRy4G89bgYk+FXvz
 vbsDORTHTnFfY6Xx589YGBk3PoGT4br5W8+D380RCYzfTzeLdYKpNa9dAVKR1ysG3vHGIb5Az
 J/m2NJoDCg+xmU1R+bRdRzJ/XYN6iT5Pl3x2Pki+2sG8xnweiFX5c5KnH7NgLLSwbvHJhqcQf
 gyLvhR0sR9V4JX3F4RpDyrYKlj80NYqbGuUugyif4YQZLG+yK9uH3zlCMz+aXt9oPxiHVP/Xk
 D+lZXvWgkukpYIbRh8WrX+cEKhC+kzodXUZ/TJR9lNTAPmfxG8xVMlYMLNkIIDsayCIfBdsPj
 fr76aPte19rHznJi8rgq3O/JcG5nt7XIyFzSFm71tJ5ed3aZozuVQJiW0WNhiUMHe6SQI7td3
 e672wbN03I6hL7qzA0XaIoS24w7AZNgA9TPV3RZcOHb3sWYjprWB+8d6ZACpIQFvS0HTnXq1m
 Y8CCamYe3NB7GD1gWWl9Jj7V5KNrOz5Es4m9l9gpxF9cqnhegCGYuuB26bhewgkvIk3vdpaCI
 On68rBX9TXyaMABvEMbjgDuo7/38LQ94wWjbrvL8V/VFwv4yAC4FGa+z8DdWpcc1tFaUUNyHo
 ocSaAuOu4uMhyWdhi1KrBtoViJKlLYvoiLcBQx+GrDzJ4Z3eifPGoyVG3neAs2qoJQZM9LUDB
 WsBqNqaTmkgDk2vSpIVx1CL9YKrUjVnD1PB5GNAHlXHpWhUV4Z38zoSWjUnp2+nsxWqiWynFO
 U3OEhpuypZB924WmyxtLIEi4ryJTfNnGM07KvVl/nwi11c1Yx8a/jxYQeW5XBTQLGC6kyaUEu
 jxxJz9ArLluY3cv0mdDY3TXpILVAbeaT+DIsedOrZWPT4bR2T90cxdFINS1S/AaLuCJ3HDLxY
 JEoozW9BzPCFK6OzoI5sfzz03GhYmHrpVVH7H0QduFvTkn5clEzD+OkxG4Z6qeUmricER0S+o
 TUxrsFaS0olWMIO3SU1Qlse/mYDWboFfvuSjWJGPI8Xj6ZX63b8lIPQ7yrQKMU8Bi+p8gpIOk
 zCbF9ZmW5ltsHD4KrMNuIf0P9H9gimfPXLfEJsEoefybUJEshYwJTBnMYy+1SoXLUtlZXIi7C
 nSRfvBXFLclr4+LBMJUDkA7XooCzc8OpgQDD1BrY7hua5SZRuZyhtDR7x6Sf0baiESMcvdlwU
 /o9uXH8QHISA1fRA70pxrZg9ziaqUTGKVT6nyCooR92smcdAixqLCpKi1Q70TLxtOxA8c36Pk
 wGSjvMon/F7ep36L3s0vY0VizDC4GgFvzWgUsyg8WqkCoODoTwiw3wpAOc3f75ArX4hQuZ9CB
 8E+/nP0Z6AlIacPlumZUhD/HHFUTjBcIXHzt1Rj/Fcugck0TPi11J6a1wXFs740rTAOwnAx6s
 dOza1X+etPRq7a8hymGSapcOlleOpCDj64yz4YW+pEw2cvSWVB7KtgazLc0pavy/NQJchhrZT
 ydDsMEHW6PY7lLPLhaV/dSM3dJQV0pt4H1YmoBCL8XCYUJvMG9MsyQENFoeDbMvSH1dy4aj3Q
 CcgubvSx7cA/VVmFGmMPj71LQB4K77h2/TGtoVus5AI1eYYPcvoFtAw9broeC4B4NmaOV05Tm
 mYMlQ63aFBE89S/miJteldVt8lCmQczDPWZQPsnHuBF+d2dCNCtdTqFDvgvB9A0zGXH68f12f
 h9iAaoGZlw+in4VPrZZcYTAWrSdBzZfA7X6gX1DfOnuSgi8N/jFFtWYxof4sHUWUTAj2hENL6
 AtmFuZjXg1KILZDjOHVykNTuHR4k9jzowEuuUfM8c8sFOITdtCKPkbHx4rEN6P7PyZfI9FXGp
 0UDHLKRbxZ+uQ+HocyOVkd2ACiYp6b1jLqQQWZnN3KTjhoM7LB5Bku7M1XYLNGQCyHEuEgf4G
 jHm5G4utZM/ezXRTwu6LxbNSZf11rhcRFWXfbDqvew4LPs6/vCxGG3W2MN7O9jbx8z7gWiLT5
 iE/yj1MtRW5sqs+EWCnmftyo4FmGTdT6mpslqGENBsgA4AvFpIx8UWAeXFVX2ms15NhSZuiye
 OI4pP44Bi1MtDDrTq46DRVM7K+oGG1iJhXWbwVSXZg9XvAtFSlSEn+kQpqaiHl+a9URBm9++R
 hs1GUcP3olXj822u4cc2xJ0fwKY6VSs/NPS9lB7cDGBxgCy9Thj9lKArujecr+9c43WSODd2Z
 YlR5YF7nBKMB3w67MnW3jmhr8kz91/nqb4T8LNKPL0MhOqwiuvSU34Hjsb7IXlxJTaVAuTyt6
 3kTbnMBqt0+MaRnXz2YlbA/QjTW74eoUGsow0eS8wwuXwvL2UgYVcmI/iSJvQeFXOeKb3CMyP
 NGPptnBAfz4Gz5VjI5brUDCCZei6ik43XOUCS16t4Zfzao7a0qQTQ0hEN/yn54igKJedU5qjT
 2i9yEmqnpY7HyASsCkLdSXtclUMJ1C2jLXDIrQgNCtmrWHW1WbSL6Fp1uKminjfsWjk7TbXdP
 gyTHUqWiaGSoDTrZUaCBKFxWknysj8ypI/2pr695209TJOgI10dIw9rzpW7fm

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
index 18a011e3e679..7c8d8f224d4a 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24772,6 +24772,7 @@ F:	drivers/net/wireless/realtek/rtl8xxxu/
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

