Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112975;
	b=cB2edkHSysdhfWpqGjPzxZlyVG5LV7T+XsNXJttOxKqEauHgGVYoBnnkU20xyjPktFWv
	 HpnlDUxgD0KOH89EdP+yEcJBoFcWlvDOE7v2ZJt1VHpBUb/+8oUtE/QDlecb0J6hkSSyZ
	 rMCURahu/WtjCp3xRfLml1cvvEzhVZ0GGPMqmkagXX7Xqt3onczyrzcZF4jORCXHQMFLU
	 HXoVWZ6hsMAbxXBg+9bC55p7fMNnW8ZXeqF4inzVZgCSHKu7gTOpK/eU8hk9fjP5y3ETC
	 GOdhFlpwQrDWfwyNxkcRfEaNGbAV522b3cBO+ZlhMeysfxeFBuCNuW8Ox9Vi8qwYrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
	b=qmvnFxQeTFKwBXRpyWk2gNIACo9Fs3SxyhJCui2Gb1Pj/Zu17MXQxw1nLPvAbIH14LbH
	 u6ZCUqoLkirv9106TUm6HDdU2ymXXmQiPQ8sLcgP6e8Kf476SMi5/MEIsiK0gvnb3dNU+
	 Zqt17Ah2ZX9nMsqH8oLYGXc5tjZ0mNvDmhfai6rcN3QnoWGMKlvdZuEmSgSL/r1nPo/KP
	 BFt0+5yTJcj+3IO6YLf/3vbXRcV7ZzL7eprThZ4r37DgWLT2sps4Px3yrbrdBmBUfNM20
	 veIApQ1Mye9E48Pz7DFcZWXs/7Fz5n/l5hFr1mHON0jgdT7TqRTGtdcvTv9nAItFIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ApJ/BnI6";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2422360A2610
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 22:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2422360A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApJ/BnI6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1645727f8f.2
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 14:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112972; x=1797717772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=ApJ/BnI6mrt7Il0ukdACfhvaFEvxVmZ2/GnQnTSSKSIiIEceQD/686lIDhF9vsea0G
         UeXjofKC01tVv79L5miZn4rctXarsXqM6s+qoC28l1IRM3+1ehBY1H8W4rFHhX8llCh2
         Eb6SnEgMtfQ8EDAbn3ZzuVfonNHKMZjN7aBUzYdLR1bHDW/tFx5EPisxweiib5XrvRQo
         FHQGjidoZQmJyBUqGL3gWTcxM5ePHw81ZgzeYjnG+yToc9boug4Up05ihQcfLhmEO37H
         NtCS5QekLM3xN3RU7KHS6rjRWYt4qGErXhENeqnjsQNZlPJlxbnwUg7X50FF+Hk4PE2z
         Fs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112972; x=1797717772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=ggHp65H01xld6/YQaSUOcSUN8MEIy1jCFSycD29qmwYj0X+B9NEdGRlm2T+7aHeIlX
         r5MRgfEo4qrDpZ5znGDmaC20yazV0UdpUhxpW+Z8PLRt4zrS/t9eVkfIGNuvKFCBownN
         D0QgUBn48M66Y56b4FO0E2qiYNi1N8lpU72pqtYkS5mhh+8RLaBxj6jwr9KiZys/dkb+
         eEg2JE7iZZqb8UZ9GIMoAcivEnA6W4CoX55hAt9D2fRgGz+k7w0PGbJFcpoTiWvyuW7w
         d8UyXWx386N2yZFuFH7l/2PyTuXfS+AE0QRlB6zwaqpFiBtq2/B7W5HfkBwq2Gj4XHA7
         sxDg==
X-Forwarded-Encrypted: i=1; AL+hErG2bM/zdXJ+H95AEE3Si86zS2DlBpS0O/Sj80BiL7OyFPgRL2jD+A2xV4DXjapkfxz/FiMilJySmMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZqafGNSkIN1drD09GJXJ5weTLuODgr7LEpyknpJq3iMwxZV6H
	b+jPanHI5YQn5YyzyFvtlyqYVpRblGAFQ0zt7+dBnDr9P3H3IL5z/5Np
X-Gm-Gg: AZFdTZf98lxNZpvw5n1qlcwljbwO3L/FpcL5WekNWyuov0c+TXR8golLkXxuaecjWxa
	w8f4LW9p35GtOV4T+gcvg8atNf8eT0W7p3WNwu6Wd1OU66jRpNmihXNeim9G/2rDtDw5nrXqkEk
	hBccVXRRzm8hLx3kthdsoBFV2vxVReBCNtism5jvgX8bKk9tuwuAt0G1idbgKFmDU7Z5bKehK88
	UBYnDzd361cg3qztK8eNO5zWSoppisjEkRXx2xf4qaw9oGtN01gRlbJDMGgula5tWz8V2c2jqEh
	Yu8m3/FezrTLBaND7Lc0lapBD2jikHWYMwg+2157i/KvuhqGbz3ASaWuZvdu/gmx1DvC3aiTYno
	Icqb9V0szpkbd1bkiayLhc7wT2Cj6Ffgn+hcOqzpAoTTTGeTFazhHfbUP01HdZc3J5LuC2s8inC
	h5VfWHsarr6C8WmIO1JeuwxX9w5uuFjbip54wtEJzC6pZiEBWkBxXB6psvBod26zg62+qsTwHOR
	I3HwHVDl34iBAXaqtWpKuW+8yEfixnktmgRjuh2VGSHxHtoMBO1Yu4+5RLchiAZe+l8i4qfH2Hi
	uaZa+aQHglE6xl4gGexqfFhS/fo9G7hhAeuparw3K3YeoLXMcQ==
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr3120108f8f.3.1797112972592;
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Chris Keeser <chriskeeser@meta.com>
Subject: [PATCH v5 10/16] HID: ft260: i2c: fix large write transaction failure
Date: Sun, 13 Dec 2026 00:02:16 +0200
Message-ID: <20261212220222.26874-11-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

Fixes a regression from commit 5afac727defa ("HID: ft260: missed NACK
from busy device"), which waited for bus-idle after every HID write
report except when the report flag was exactly FT260_FLAG_START.

Multi-report I2C writes keep the bus busy between chunks for atomicity.
Treating those middle reports like a final STOP caused ft260_xfer_status()
to spin on -EAGAIN after the second HID report and fail large writes.
Write-then-read combined transfers still worked.

Pass the bus-busy check policy from the caller: ft260_i2c_write() and
ft260_smbus_write() wait for idle only when the report they send carries
STOP; intermediate chunks and the command phase of a combined transfer
do not.

The SMBus side matters for register reads. The command phase is written
with FT260_FLAG_START and no STOP, because a repeated START read follows
and the controller deliberately keeps the bus busy to keep the
transaction atomic. Checking the busy bit there makes
ft260_xfer_status() return -EAGAIN on every retry and the command write
fail with -EIO, which breaks probing of clients that read registers:

  ads1x19 6-0040: Failed to read config register: -5
  leds-pca963x: probe of 6-0008 failed with error -5

Fixes: 5afac727defa ("HID: ft260: missed NACK from busy device")
Reported-by: Chris Keeser <chriskeeser@meta.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/35
Tested-by: Chris Keeser <chriskeeser@meta.com>
Reported-by: Bruno Giacomazzi <brunoceg1@gmail.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/42
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 4c6b37452860..6a16221c0b4a 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,9 +555,14 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	}
 
 	dev->clock = le16_to_cpu(report.clock);
-	ft260_dbg("bus_status %#02x, clock %u\n", report.bus_status,
-		  dev->clock);
+	ft260_dbg("bus_status %#02x, clock %u, bus_busy %#02x\n",
+		  report.bus_status, dev->clock, bus_busy);
 
+	/*
+	 * Do not check the busy bit for combined transactions
+	 * since the controller keeps the bus busy between writing
+	 * and reading IOs to ensure an atomic operation.
+	 */
 	if (report.bus_status & (FT260_I2C_STATUS_CTRL_BUSY | bus_busy))
 		return -EAGAIN;
 
@@ -591,13 +596,10 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len)
+						u8 *data, int len, u8 bus_busy)
 {
-	u8 bus_busy;
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
-	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)data;
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
@@ -614,16 +616,6 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 		ft260_dbg("wait %d usec, len %d\n", usec, len);
 	}
 
-	/*
-	 * Do not check the busy bit for combined transactions
-	 * since the controller keeps the bus busy between writing
-	 * and reading IOs to ensure an atomic operation.
-	 */
-	if (rep->flag == FT260_FLAG_START)
-		bus_busy = 0;
-	else
-		bus_busy = FT260_I2C_STATUS_BUS_BUSY;
-
 	do {
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret != -EAGAIN)
@@ -640,6 +632,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
+	u8 bus_busy = 0;
 	int ret, wr_len, idx = 0;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
@@ -652,8 +645,10 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	do {
 		if (len <= FT260_WR_I2C_DATA_MAX) {
 			wr_len = len;
-			if (flag == FT260_FLAG_START_STOP)
+			if (flag == FT260_FLAG_START_STOP) {
 				rep->flag |= FT260_FLAG_STOP;
+				bus_busy = FT260_I2C_STATUS_BUS_BUSY;
+			}
 		} else {
 			wr_len = FT260_WR_I2C_DATA_MAX;
 		}
@@ -669,7 +664,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4);
+							   wr_len + 4, bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -710,7 +705,9 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+						   (flag & FT260_FLAG_STOP) ?
+						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
 		ft260_dbg("failed with %d\n", ret);
 
-- 
2.43.0

