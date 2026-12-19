Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720135;
	b=YUEq7YZBBik4D/ag9p/a3I+Wl2dBeldEkFDOxz18YWpLnJZpnwXhdnmwFWXOnN53ugWf
	 aGSPbgu34gJjUukmYRcK5X06hnlNEb9KWB+SkPRR7msoqYxNGy9nfNgSB8Besfeukvy9b
	 UGGcdrlSOhigHYEQZ/1JEKUMiF7bl62UcmOCmAGO/3kalMfBitcjQgD6Lvp4G6g2EituY
	 NwR4Aa4LOBCr/W5yn8VJXyrGQQLlAp+RbBLxKnVXFfmfTndfaqGmnkmVIiiwbuL1SC8qI
	 DzOrGG1aTsmsxqBidbpkmUhJoKufKlsyHcGoRQdr36fuEPKIsiBzs1uLof8gArJbWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
	b=LR3N9jr6muLgZgn3YwW2xsN/irxQwuh9Uqv4LLjBw56nKWh0iQg7uSPw0rdGEIV4Fh7k
	 vgf/AAX5rzsvgvdcYw2MbP7IE/fEPegeGnu7T8qYezs02quzcmALY5Y3Cau2W4+Lci6Pv
	 /V967BPeDo8o9048A4DCiTmMFwVCSGvDVYZagKYgGYO84gQ1n9weUDYuBAjT0GmAfp0sK
	 eNMWe1t9XPTj7+/zlR6VclM3dffJVoU6HLuDgz/lq5ZN2IRiyKBVXtCtnUZNHh6mf0Y8b
	 3TTQUqv98tUy7NSeACXMEIjYIchSGrQ2BWl5WQvAznQZOId77DOHElSE55IjFEj3syw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siNghp2O;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3950760A262F
	for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 22:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3950760A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siNghp2O
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-483a66818edso1883794fac.0
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 14:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720133; x=1798324933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=siNghp2OzlzpnNbA/+V44NpO5gfH7TNigkGtNMnpD9uAJuSSGDcMHLowVGufaUpHOr
         XIZcWtV61XfWSunDbrdbLa/IiL2+5SEqFhv8R8yxXTIT6W9LMexe5L69R5kQ/0/TEqqS
         xEYIlYc/9LjIthfsiiIdsHZDsKLiaFhqg+HPaybO9ORUrZP2kblq//T8/EUfoPGQHLui
         t2992dz/sbX+AMs0IuM7hPJQwQrm8Ts+XjTyU8hTnZqe8WVdWbogESOMmk4IRvjOlvcD
         aXnGMdL5BFDB0/D8LpWb5tI0MUmrLD5Z0uNFZNBaQcCh/XiYi5CWWl6YT/r+XR8VQMNz
         UyYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720133; x=1798324933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=dw4IIkNTgpaR1hn9AC2tKQx4esNp1nz4ofDAzVCbLnLPHeG7kjNWXHA/w0vRHsUQQJ
         KMmfhoN1oUWBRSQZhGs23jfcIxlSxS2QDgB0uMo57t9TGGh8GD8edIeFbcYHBT/w/xfi
         N2CXiTDs1il7vL8otN2xL3riqsQJRXGwKbtkRjr3QV/EXADU3J894YttgWNn/Mt9PgJO
         2qk2AaMYWARtqIcxvk3IbOLNSqKtI7mB9QB6gnkhVXclN1CO+/vUR/J8+8ThdHF3ffrv
         etjazFNSVbdWQCW8DjD3bEUFYFv9tN1Oh0dOSz2VV0f4hyytpEPKk+A78FwQpIE65hCr
         J4cw==
X-Forwarded-Encrypted: i=1; AL+hErGQbd9U1JNxhRuPEMrmhgo6/E/Q8j85PnekWvNToQXhVSRgEYrmgNcxTdAXFlW//XpF3Y6VSnFR+oY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFup6KLEb9752e3vEyS21pSKEFe9oMjYLMoIfGakv+scbEyQi7M
	XmELglNXg1zjVDU3WMAQvbPMZXiu7dhx0GE9Bds+6vfPQhjF5sXFU0La
X-Gm-Gg: AZFdTZcHzTautwSzOfuoR5sqUC1Vd/GIP1yS2U+Fqu2gmfKRdHuPczpPyXnpgSsDB4K
	8yFajz5F1HS8e+ZjGN9bLvlwknsnmxISIAcTNCmeo3wU5+8qD8WwgxKHm5UGEfPKc2TVO1bStYU
	0wpt/CEfjnIZqqojFPl9miR9qk0RGuEpECNrEuWmiSZ8ZHEwcb4gZhbfe3PuVI5xzaZbef4WrHL
	+6xUKh1cSOf0XRIejKMOICbGzrDVuPKSUV4r07llTv4+ugNiI/SkMfaqWjyCeG/RYGPEVh/YuXj
	wZhhScn5yCDs5tAjM/yWdAyy84mNWVXINFUTVZD8qGpDq8RSJ69Ha0PHCa+S2Sxs+3M7AkPb0Fg
	V9buZG+xlkDmTIOaH9YdhgDlou3LFmgPzZwvdOVraeLWtQa9sO7MVEq4jAft406oCJfagBqNjNL
	FfprdsJzpR/wDChk1cFO+e2aUgf5acPe/RiwuiDXU0ww0C7KWiorifi9JA85GSnPwFRj781PDuR
	9s77wHdDsregC5Uu1CW5k4VNoPbfsMSXtpDogqWMiiHghZtgWRuYibTqZbgBKUTzZDVPVZvlevd
	VGnQU0eZPu5IMQWUlbRRBHb7AkGwerjw9VXCUdK0k/S9k5too8PsLeze69mA8kYsvyTbqu76lhL
	rU/twrO+CD6ZNPXyCB+nANvUw7Rguw0PEGe2ktZNxKPITkvOxSAU7cm8/z/sCWs8UG5XzTY3Yrb
	mpSSoC4jdknbewmpN3MecvVf+AEk2swjd/Xs+xMUUN8JQBe4HLcLkp/v8ucUSa4j7BP/V9xfjuu
	GhV
X-Received: by 2002:a05:6870:d150:b0:4a7:455a:b186 with SMTP id 586e51a60fabf-5121f6e662fmr2176822fac.26.1797720133311;
        Sat, 19 Dec 2026 14:42:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:53 -0700
Subject: [PATCH v5 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-22-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers. Return -EAGAIN from both master paths
so the I2C core can retry. Release the reservation on a failed PRE or
after the matching POST or ABORT finishes updating the dividers.

This relies on the clock core completing preparations even when a
parent change is vetoed or the rate stays unchanged. A missed
completion would leave all later transfers returning -EAGAIN.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 1751b1ec4bdb..a44e0f8cf82d 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -184,6 +184,7 @@ enum cdns_i2c_slave_state {
  * @clk_guard:		Clock change that reserved the controller
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -218,6 +219,7 @@ struct cdns_i2c {
 	struct clk_notifier_guard clk_guard;
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
+	bool clk_change_pending;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -317,7 +319,7 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id)
 {
 	guard(raw_spinlock_irqsave)(&id->clk_lock);
 
-	if (id->xfer_active)
+	if (id->clk_change_pending || id->xfer_active)
 		return -EAGAIN;
 
 	id->xfer_active = true;
@@ -1441,6 +1443,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1448,6 +1451,8 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		else
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
 			clk_notifier_complete(&id->clk_guard, ndata);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
@@ -1457,14 +1462,21 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
+			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;

-- 
2.53.0

