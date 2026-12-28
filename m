Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465316;
	b=rwYrCX2TUBBC4cAvhoxAoto7AQ8RhlTGwy/taUXtXXJNCxoLwgMYiQWDRcOSCzsWqI2p
	 9cF5H6k0R0CWqEEfadtxendPCS5bxQXDCh0taut12kLaIWnPyeYIuzZgTg6FV6F+NHlV+
	 1TAedPvtJCvudOR5XQoX+jqXQ+SkdsJs/y+l+2mX6FUNmh+YOOQ/omHfUAXz1A9nyQNpF
	 TjP6GZPFHD2iSIUdguQJiSTjI9iT8gy1ZjFFWmiDuUOhGhR1Rr2bjPA81MCKpIt3A/1ls
	 9x7l0KC3k8M8azMvNyEXBa5FcxkdI934lIEoIXVRA2eXx09yp1hjaC9cBgv+3hhyylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z8gnHr8IWCo6YExvI5stZ2KDnIuK19tVv7b83oj7ZzI=;
	b=UuVSBF4lTlHiHp1JrlxQcnAfrcLTn1imzGMI0RJvqW2snFIE3Ei/Cwwy83+Gc0dsIqKy
	 BdVH4+zhGObLm+L+PfTEd0vG28VrAp995qHNWuL2jlzTClofV7HxLptcsZg7Tm0awMib4
	 h3gCxv8MV3xEzxBhksuhcvMKLx/DoLC+DE5J+UgJw+DSkwyiH2vnQwEuNzTdg/zJrLbgD
	 TUB4YssdSTPzdZG2BnSN7TCCSx/1s7byTyqrQBJb3lWl7h3XutSZy0qk46lY+EKHpq7yi
	 RVKlxMGHWjI5M7r4LLSy+3fHP4tZQO3boWmfDSwGpUGl2YkE+KI2mpXs0OzxbIOI0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUIAgcFU;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9728606A31F
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 13:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9728606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUIAgcFU
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3223793a91.3
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 05:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465315; x=1799070115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z8gnHr8IWCo6YExvI5stZ2KDnIuK19tVv7b83oj7ZzI=;
        b=CUIAgcFU3616+CRO1NkTuasqvE0td/ymJry0an806gfmi91Za9FleiUg1ndH2GNXAS
         fLyjLbQhFhVpPN5qSuSRAperIoutLtnVIGrxXIzrRQ0DRGMpVScjsRovPX+oqx+XK12v
         8CxOF/4+YVZZ5ymdQe+NYQ1zIHNJ68tBdtYXM7BQWR8wP+kTWW/7WXGpttgxizbD9udd
         aEGB4uUIrG9KuycAJVBGX+vWolb/r5eGrQyc5VlON1cUZXSVsjqRQ+rMM/u0TuCtOItg
         0/Jj15kPTRxdwZdpthy+65JeCeJxChsFhoiEGKCkltc9E7jQTqxP5xiadVrawkzgSAKS
         ZN2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465315; x=1799070115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8gnHr8IWCo6YExvI5stZ2KDnIuK19tVv7b83oj7ZzI=;
        b=jLbK30gsdId2MZmkJ8CAIFLFJ/WX4WxlzQzMrjLYNF4XUU/+Khclzk5hALKWU89UMV
         pDZWmnFZR4BDaQ9fP71qPuR/EbxBV5d7BGhu3ODC66nxLEk52wI0VkwHQ/h1O+m8920q
         6hE+cdZv6qhcGTE4cXEJNZRS2GMYHUly6piqsEOQUI3eb+Zn+OWa2GOwq3ISb++dJFNc
         c668o9e3gvFA/tA4rU6/oyKwiTv2j0SIgTVpoe+YAp7bhMGLDjRv0TdG4dM2KPJ5qNr8
         CqtGrZ0xYAaO9THyIjDRC1zUoT6ohg775lGdDw2xd6Lj7gp5QIEN7SMQVyytUzhzE2q8
         AN1Q==
X-Forwarded-Encrypted: i=1; AL+hErEAejyPac37dCsjSALhA/y0f2d9k0s/wJyY2pmlmRG+ksMqZgMkm+nEUaypmGBdq/aLPyw+F2JkZEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpyiPA9jgd15RB14/6O65gHHf2A6qa6r+YVFb5EwdtGNH8Rqxp
	ZjY3p6pQkq/Rky6ts17ZOSlNbakpJcO8K53u9jy9/aat5Z97M44IPZijwJqmEw==
X-Gm-Gg: AZFdTZec7bqHT1RHDjFVLZdbXBdl+DkAMwRTaF5FpZbZooSwjaAE3HKmBM+c9abV51a
	MoT3w3lBf/gApJQblxA/ydtfr41AW6BMlYetLlTirvc7FLL61gxTj1aL1rbEkA9tBvCLOwdqjsM
	9GWYrBLCeo4wu4NYFhE1dNmsVYYAKboXsg4do3DBQ11Nf/wkp/2uvZTtoHlT7xZ/K1QinIJUtDh
	BridJmT1CrtlOtqXNY2ktzMSt6CJTpMAX7kY+576xv0sy2u+OVGeXpIVN2M5cpT4+cY3AFSIMRL
	WRAelmLZMKFgwnQpx+DIt7mSgx8Zt+oN+0l6MPWL/stgeT0TXCoo50Jozt9S/PDgDVpwoAG8Dtz
	qxYvE18h/Rd4SxmkEwY4/7iyPuQVR+8EPKO1BcnJP/74rIzIVoWnn3ZLnChFZIuVPWQW3hc/OZO
	q5mLsqvPmUoSutDlbGtpFg5Wd3pE1p6RAVoL4PCwdUwN3nPWFWOCgVS1rPZjQD5gsJkiqf9anGe
	mb3S0qgZYJwPyHjkUDffauMkhXobj25CxdG9HX1smk2fA70sU6dcCCWUOo2b29WqAuKbxgbepHH
	/eC1iC3PJsoFWcQNUX2j45kCBC52OKP4mFoLi4MskBT9mGw0lMUYlnvjWW0bbbsWmOXe8ehRi4A
	Gfw==
X-Received: by 2002:a17:90b:3ec3:b0:3bc:368:cdd7 with SMTP id 98e67ed59e1d1-3bc0368cfffmr10349870a91.28.1798465315127;
        Mon, 28 Dec 2026 05:41:55 -0800 (PST)
Received: from Notebook.taile1203d.ts.net ([2406:7400:51:8808:626:2845:c148:b4b0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm38010828a91.4.2026.12.28.05.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:41:54 -0800 (PST)
From: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Rustam Adilov <adilov@disroot.org>,
	linux-i2c@vger.kernel.org,
	Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] i2c: rtl9300: fix lost NACK on RTL9607C
Date: Mon, 28 Dec 2026 19:11:34 +0530
Message-ID: <20261228134134.2873864-1-dheeraj.linuxdev@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the RTL9607C, a transfer to an address where no chip is present is
reported as successful. Reads return the byte left over from the
previous transfer and i2cdetect shows a device present at every address.

The NACK flag (SLV_NACK) is in the same register as BUSY and any read
of that register clears it. The driver was polling the register to check
for BUSY and clearing the NACK flag in the process. By the time it
checks for a failure, the flag is always 0.

Add an optional wait_xfer callback and use it on RTL9607C to check
SLV_NACK on every read of the register, returning -ENXIO if it was ever
set. RTL9300 and RTL9310 do not set the callback and keep the existing
behavior.

Tested on Alphion ASEE-1447 (RTL9607C) with kernel 6.18. Reading a
register on this device where a chip is present at 0x50 but not at 0x30:

Before:
    $ i2cget -y 0 0x50 0x00 b
    0x02
    $ i2cget -y 0 0x30 0x00 b
    0x02

After:
    $ i2cget -y 0 0x50 0x00 b
    0x02
    $ i2cget -y 0 0x30 0x00 b
    i2cget: read failed: No such device or address

i2cdetect now shows only the two devices that are present.

Before:
    $ i2cdetect -y -r 0
         0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
    00:          03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f
    10: 10 11 12 13 14 15 16 17 18 19 1a 1b 1c 1d 1e 1f
    20: 20 21 22 23 24 25 26 27 28 29 2a 2b 2c 2d 2e 2f
    30: 30 31 32 33 34 35 36 37 38 39 3a 3b 3c 3d 3e 3f
    40: 40 41 42 43 44 45 46 47 48 49 4a 4b 4c 4d 4e 4f
    50: 50 51 52 53 54 55 56 57 58 59 5a 5b 5c 5d 5e 5f
    60: 60 61 62 63 64 65 66 67 68 69 6a 6b 6c 6d 6e 6f
    70: 70 71 72 73 74 75 76 77

After:
    $ i2cdetect -y -r 0
         0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
    00:          -- -- -- -- -- -- -- -- -- -- -- -- --
    10: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    20: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    30: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    40: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    50: 50 51 -- -- -- -- -- -- -- -- -- -- -- -- -- --
    60: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    70: -- -- -- -- -- -- -- --

Not tested on RTL9300 or RTL9310.

Fixes: 40890b5fe72b ("i2c: rtl9300: add RTL9607C i2c controller support")
Cc: <stable@vger.kernel.org> # v7.1+
Signed-off-by: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
---
Claude Code was used to help design the fix. I tested the patch on
the router and reviewed it.

 drivers/i2c/busses/i2c-rtl9300.c | 38 +++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 1130d241aeda..4a06873afc15 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -2,6 +2,7 @@
 
 #include <linux/bits.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/i2c-mux.h>
 #include <linux/mfd/syscon.h>
@@ -68,6 +69,7 @@ struct rtl9300_i2c_drv_data {
 	int (*config_chan)(struct rtl9300_i2c *i2c, struct rtl9300_i2c_chan *chan);
 	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
 	int (*misc_init)(struct rtl9300_i2c *i2c);
+	int (*wait_xfer)(struct rtl9300_i2c *i2c);
 	u32 rd_reg;
 	u32 wd_reg;
 	u8 max_nchan;
@@ -134,6 +136,8 @@ struct rtl9300_i2c_xfer {
 #define RTL9607_I2C_IND_WD				0x0
 #define RTL9607_I2C_IND_ADR				0x8
 #define RTL9607_I2C_IND_CMD				0x10
+#define RTL9607_I2C_IND_CMD_BUSY			BIT(2)
+#define RTL9607_I2C_IND_CMD_NACK			BIT(3)
 #define RTL9607_I2C_IND_RD				0x18
 #define RTL9607_REG_ADDR_8BIT_LEN			0
 
@@ -325,16 +329,47 @@ static int rtl9300_i2c_prepare_xfer(struct rtl9300_i2c *i2c, struct rtl9300_i2c_
 	return ret;
 }
 
+/*
+ * Any read of IND_CMD clears SLV_NACK, so check it on every read while
+ * waiting for BUSY to clear.
+ */
+static int rtl9607_i2c_wait_xfer(struct rtl9300_i2c *i2c)
+{
+	u32 val, nack = 0;
+	int i, ret;
+
+	for (i = 0; i < 1000; i++) {
+		ret = regmap_read(i2c->regmap, i2c->reg_base + RTL9607_I2C_IND_CMD, &val);
+		if (ret)
+			return ret;
+
+		nack |= val & RTL9607_I2C_IND_CMD_NACK;
+		if (!(val & RTL9607_I2C_IND_CMD_BUSY))
+			return nack ? -ENXIO : 0;
+
+		usleep_range(100, 200);
+	}
+
+	return -ETIMEDOUT;
+}
+
 static int rtl9300_i2c_do_xfer(struct rtl9300_i2c *i2c, struct rtl9300_i2c_xfer *xfer)
 {
+	const struct rtl9300_i2c_drv_data *drv_data;
 	u32 val;
 	int ret;
 
+	drv_data = device_get_match_data(i2c->dev);
+
 	ret = regmap_field_write(i2c->fields[F_I2C_TRIG], 1);
 	if (ret)
 		return ret;
 
-	ret = regmap_field_read_poll_timeout(i2c->fields[F_BUSY], val, !val, 100, 100000);
+	if (drv_data->wait_xfer)
+		ret = drv_data->wait_xfer(i2c);
+	else
+		ret = regmap_field_read_poll_timeout(i2c->fields[F_BUSY], val, !val,
+						     100, 100000);
 	if (ret)
 		return ret;
 
@@ -640,6 +675,7 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
 	.config_chan = rtl9607_i2c_config_chan,
 	.config_clock = rtl9607_i2c_config_clock,
 	.misc_init = rtl9607_i2c_init,
+	.wait_xfer = rtl9607_i2c_wait_xfer,
 	.rd_reg = RTL9607_I2C_IND_RD,
 	.wd_reg = RTL9607_I2C_IND_WD,
 	.max_nchan = RTL9607_I2C_MUX_NCHAN,
-- 
2.43.0

