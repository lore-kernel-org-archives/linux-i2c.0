Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601812;
	b=ye+osKBZ0/LEcQKMr1KYxxiG9+F1L8BBJinT/cIILotypJPrMxPY539KDt18qmo8XAou
	 4PqI+xzszm0GldApnbk3H1Hv4wXxrESdo7KgezgEmoGcCnYrLai1hsRW6ZLr/WbLqxxbM
	 kS7tH5qnLul6hmftRJvSjJvNwZ3yr1KcJqFRJo/mEHKUizmmHm8XZVfGfscGofTpSUHFa
	 VCSqCAtlJiQKdROeAaC7RP9yPDe+ve52r62bGXDbTaTBGUSDfRgNXs6fV6f+JK0IUyIIC
	 wYs40m4qy29J51N2T0OGtDt7UfJP3e15dj29p+eSn/NXMOw1Fz+YgkUVH5+cmw+oYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601812;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=/erMyeTvUzY8qITKPh05uu+N3GukowAIu+VDoMVIUDw=;
	b=uLlQ/LXubtKJweJwriqREm91qfSnzU2P1HVFRvbXwA0dNdg7liAFJwhMPM9h/23dpsxj
	 8MdbYcV4660jI183cKRDZwhl29WIMZNl2d9UON/kloRJHVqjIZkoWij5buhISXZK6SnF1
	 t3EInSAlJPQG6NtnkoXzp60YCbJXSHC+yYegUE6MZlpHLoOjiV3wO4iJihn1ZNV9GntuJ
	 zZp11+WerLnO4g3z0WZFonQsi8jKvzE/MBfN5srJJWAtvLo4eaYklmeuv0WHKlKwHsSeF
	 o9XNaTDBNJVwxoXYtgFNOVSeSsFiwmFpvIZRgiIIjRorLEnx7OqkhqTRHOzE0tpqWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=FDsxGBbp;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723D2606A33D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 13:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723D2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=FDsxGBbp
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612181349591d8eca11eb000207c1
        for <linux-i2c@vger.kernel.org>;
        Fri, 18 Dec 2026 14:50:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=/erMyeTvUzY8qITKPh05uu+N3GukowAIu+VDoMVIUDw=;
 b=FDsxGBbpeB/OJSkzOTKTdWOvDFlP8E+T95gr0asd2D2YdzfxysuE2BqVsu3MHJecyza16Y
 RKmPe3bv89BTTQF0RuyczyWJohRwjFjFm+lQonAbC9EMaw57YvqjvTxpvAc4eCgnjA3j8kx7
 tde+SVWVLoNMlvU5xaI1wJ91GpBCecg3sEIwFPyaCe2J3Cb39kKt3fHZjJWR5d2w3+B13zO0
 ZDyLScTLunmWpsMe+7Fqdhvja7jr2vRBhedH2IA0/xpEdz0IHW0scSSIbgMYij6PuwIQdIWf
 BH70mFqc7r0daqW4wqSPW31jC86M1bAmzG0j3fiWqCjShEuz4XuNUB4Q==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	Antoni Pokusinski <apokusinski01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/5] i2c: omap: Never move more bytes than the message has
Date: Fri, 18 Dec 2026 14:49:51 +0100
Message-ID: <20261218134956.2170858-4-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
References: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

omap_i2c_receive_data() and omap_i2c_transmit_data() trust the caller's
byte count and don't look at buf_len. On RDR the remaining buf_len bytes
are read regardless of how many the FIFO holds. After a disturbance on the
bus this was observed on AM335x when a 128 byte read timed out:

  CON=8402 RAW=0180 (AERR, BF) CNT=001c receiver=1 buf_len=0

The driver had consumed all 128 bytes while the controller still had 28 to
receive: 28 reads hit the empty FIFO (AERR), and any further RRDY would
have written past the end of the buffer. On XDR the remaining buf_len bytes
are written in the same way, truncated to the u8 count, even if the
controller only takes fewer.

Both were done right once. The FIFO support read the RDR and XDR byte
counts from BUFSTAT.RXSTAT and TXSTAT on all IPs, until commit 6d9939f65141
("i2c: omap: split out [XR]DR and [XR]RDY") replaced them with buf_len,
assuming that buf_len "will always contain the correct amount of data to be
transferred". Commit ccfc86635667 ("i2c: omap: fix i207 errata handling")
brought RXSTAT back for the i207 affected OMAP2430/OMAP3 only. The buf_len
checks in the data movers were dropped by commit dd74548ddece
("i2c: omap: resize fifos before each message") for the same reason.
Restoring them was proposed in 2014 [1], but the RFC was never resent. The
trace above shows that the assumption doesn't hold on AM335x either, which
is not affected by i207.

- On RDR and XDR, move the number of bytes the controller reports in
  BUFSTAT.RXSTAT and TXSTAT on all IPs with a FIFO.
- Stop at the end of the message in both directions. If the controller asks
  for more, disable its interrupts, which would otherwise keep firing, and
  fail the message with -EIO after resetting the controller.
- Don't report success if a message completes with bytes outstanding: in
  that case the read buffer was not completely filled.

Link: https://lore.kernel.org/all/1417294803-14729-2-git-send-email-al.kochet@gmail.com/ [1]
Fixes: 6d9939f65141 ("i2c: omap: split out [XR]DR and [XR]RDY")
Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
Cc: stable@vger.kernel.org
Cc: Alexander Kochetkov <al.kochet@gmail.com>
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Co-developed-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v3:
- reset and fail a message ending short right away, instead of
  setting cmd_err outside of the IRQ thread
v2:
- only transfer BUFSTAT.TXSTAT bytes on XDR

 drivers/i2c/busses/i2c-omap.c | 65 +++++++++++++++++++++++++++--------
 1 file changed, 51 insertions(+), 14 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index f7d26c4649969..af186d2b674af 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1037,8 +1037,16 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return -ETIMEDOUT;
 	}
 
-	if (likely(!omap->cmd_err))
-		return 0;
+	if (likely(!omap->cmd_err)) {
+		/* buf_len only counts down in PIO mode */
+		if (likely(use_dma || !omap->buf_len))
+			return 0;
+
+		dev_err(omap->dev, "Transfer ended %zu bytes short\n",
+			omap->buf_len);
+		omap_i2c_reinit(omap, polling);
+		return -EIO;
+	}
 
 	/* We have an error */
 	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF |
@@ -1297,12 +1305,25 @@ static int errata_omap3_i462(struct omap_i2c_dev *omap)
 	return 0;
 }
 
-static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
-		bool is_rdr)
+/* The controller wants to move more data than the message has */
+static int omap_i2c_data_mismatch(struct omap_i2c_dev *omap)
+{
+	dev_err(omap->dev, "%s beyond the end of the message\n",
+		omap->receiver ? "Receiving" : "Transmitting");
+	omap_i2c_abort(omap);
+
+	return -EIO;
+}
+
+static int omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
+				 bool is_rdr)
 {
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			return omap_i2c_data_mismatch(omap);
+
 		w = omap_i2c_read_reg(omap, OMAP_I2C_DATA_REG);
 		*omap->buf++ = w;
 		omap->buf_len--;
@@ -1311,11 +1332,14 @@ static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			*omap->buf++ = w >> 8;
 			omap->buf_len--;
 		}
 	}
+
+	return 0;
 }
 
 static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
@@ -1324,6 +1348,9 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			return omap_i2c_data_mismatch(omap);
+
 		w = *omap->buf++;
 		omap->buf_len--;
 
@@ -1331,7 +1358,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			w |= *omap->buf++ << 8;
 			omap->buf_len--;
 		}
@@ -1440,28 +1468,35 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 
 		if (stat & OMAP_I2C_STAT_RDR) {
 			u8 num_bytes = 1;
+			int ret;
 
-			if (omap->fifo_size)
-				num_bytes = omap->buf_len;
-
-			if (omap->errata & I2C_OMAP_ERRATA_I207) {
+			if (omap->errata & I2C_OMAP_ERRATA_I207)
 				i2c_omap_errata_i207(omap, stat);
+
+			/* Drain what is in the FIFO, not what we expect */
+			if (omap->fifo_size)
 				num_bytes = (omap_i2c_read_reg(omap,
 					OMAP_I2C_BUFSTAT_REG) >> 8) & 0x3F;
-			}
 
-			omap_i2c_receive_data(omap, num_bytes, true);
+			ret = omap_i2c_receive_data(omap, num_bytes, true);
+			if (ret < 0)
+				break;
+
 			omap_i2c_ack_stat(omap, OMAP_I2C_STAT_RDR);
 			continue;
 		}
 
 		if (stat & OMAP_I2C_STAT_RRDY) {
 			u8 num_bytes = 1;
+			int ret;
 
 			if (omap->threshold)
 				num_bytes = omap->threshold;
 
-			omap_i2c_receive_data(omap, num_bytes, false);
+			ret = omap_i2c_receive_data(omap, num_bytes, false);
+			if (ret < 0)
+				break;
+
 			omap_i2c_ack_stat(omap, OMAP_I2C_STAT_RRDY);
 			continue;
 		}
@@ -1470,8 +1505,10 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 			u8 num_bytes = 1;
 			int ret;
 
+			/* Fill in what the FIFO asks for, not what we have */
 			if (omap->fifo_size)
-				num_bytes = omap->buf_len;
+				num_bytes = omap_i2c_read_reg(omap,
+							      OMAP_I2C_BUFSTAT_REG) & 0x3F;
 
 			ret = omap_i2c_transmit_data(omap, num_bytes, true);
 			if (ret < 0)
-- 
2.56.1

