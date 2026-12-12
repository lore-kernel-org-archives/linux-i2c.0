Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112962;
	b=oo1sM4bV2HYCKQGKUjnxX8njDbR3sMT1tZH6vfBCDosauOfD40N6O8AHMasN3sxywqEJ
	 7swGYHZoj+4qNVc1QRp9zWAAnNLB9Dlkk51iL82104iA24ZyMTVLgECw4lvUBmpaTkoIw
	 lRFEdZpDhGl6coz0fXD0YYBxsAh9lJNFmLcs4VU9hRzmfMaMzDAswmasfUjMHeJY+ZaJd
	 /6qaJcQZfy6Hp3EyqSxt6kEf5ChEHlfTB/gD1di4mZYa4jbZ4OyjX6pypXtLxF1pnROzm
	 +yOTS/EGri7eV+Z+cRqTEgycdltwTLE69h90Q0j1Fc+LGeNdM5po5WfQpZCt+ebwNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
	b=m8qoHfWlny28x4IgbZ81zD6PC77QSxRGi6QunwrGuqbq4x+PBbMZUulRdoBkRne+ZhbD
	 eYwo2UxgNPiTPwg+SqS69lR+nmJQ7qWYQkoWTpfWCSnfd+ySBNusHjHXB+GSXZRzF4NkM
	 Oa6zmmm5w/oCfkQPUZVN2dJECvPz6GY7ClIF5ZdPxmPKUrNajYaN0VPDV9rhRoJwICCwC
	 aTR8XVE16tQwFj076VjYSJfjlZx/QmX59QyWIeHZgL4IjQNUwSRZ9OG20h76Bort0TyGj
	 uKg4jmS1Jwc/zksUhNQ0Xq6fEEGhNT12wdc0fPucZC5kyLj6Do6xmEEsnDtzUcBd4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UgVaUI/p";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1B3606A68D
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1B3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgVaUI/p
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so20841525e9.3
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112961; x=1797717761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=UgVaUI/p+kOJiTl3xUNFLWszrvaYp8PwXYkEVECazroG3mvBAc8+7bgF7qS1wdRkD5
         3+mSocauMVu5c/cT+eT0A/23q4pKOv1UIo42K5crDto1UipD0wmhouJrxbOjE1Z9ZqjR
         YfOj0tY6yQ6yQuF+j2xOmbQv3wJgxexIYfURkuU81JNWB016e8ASOWDCWlarOWypTMv5
         1/vD4Wqa1Sp67er6ZN/SednqYPkEbPzNEzRjM+ly0AZylhP+lI04tY4NkYUG+bD/mVgb
         EiKKL4yly70QDeiLdjF8Skuttv7Lk6CFCrql/usnM93a/kPLONKIKm1XGqzGtngKl1YH
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112961; x=1797717761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=gqTscFla6OvXeWTWGsYgluFfS9mOnc89uVKT1kuhGXa5gsziaVMBRYg/3m3g6an9oi
         Oyg+ctQcIx6RFxUSp8dZN7W80dyRxEQDalDd2RE9OMNPNdo424WdiSUwaTxBZa2+1EHK
         IXbrkOn/gupJ8tdaXkl1eGr51BGLFTIyEunxes7ViXqG9UGA76/U01bFwpRXxIfcf8VW
         PGo7o6nLvUO0w+FMb41pdWlNSxaRBNdOTRVx/vlV3aJytG0PpwPw6K/ag1G9+VNxtmx8
         toYQdIB5AWqtRReXzL4oLFBHk8dttHwURzy51K8yMilaUsxkdekzA+is0RkGAjvbhVCy
         kmjQ==
X-Forwarded-Encrypted: i=1; AL+hErGTa4G5DB/J6Z9c85h6S4gu7q34KedVighuGMa9c4YIKqgAjWScM+c7fcv/KD/JJPw09wv0mxgzMM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BHJ4N9VhUDBaC2LT4/AM2Wr53yCgSgqBLcoeohpqKj4cd09Iy
	nbFUnI+s+czyGFrYlB4U6yxwIgjDq49wzPjVG933/X6cznsy10J+EYEN
X-Gm-Gg: AZFdTZcedFAvEMoZsI2zlSpxMAD9p88k5umdUSkI3Pv2fTyHdJhnlN5IRZqhOSJz8uu
	SEtmrHKodyIPUnDdaGIB/4yR+Be9DPAzPxUVI81YyMyD8RSRc2LXr/XznRi8ARzIXkKl5YsxIQB
	F9erasb23tsc29Q8CQjs0s/RAa1xiwKmZ5HGPPOufhdAexlRpcfs9Qg2uVsCPIVqTh1S6rLWl1X
	Lji+Uk0iTJubWtDQ0I8LXOisqBqpo4ZPovOH+9zHec9giqgNaOpec5LV2MsnVYoUI4omz6BHWKa
	C9hSG8AR+aCv4t9UnKYWjInXsuQpPbhqi4po8AOx+/AqPgKWTH7/zI9kqa/cIy4N+P5UpCU0Rv3
	EvyG739OqRXrPhQOnworkGqvD7JeICb7rg0jy8vk4+IwYf5oQVz5E2XdlbXL2J6Tynfd6tG+0oR
	d3YkFeCMKjKXu7WIAAIGh4zkoMXzkBXa2GdKJCiCAF+/tRgZyYO1Kbm1BGVf7iinxSqp/Ib6z6L
	xieXHuNO0l82qpJtT8Wz0r/ZGiOhmpTrX8F4F0TV2avj88iqdRvRLBcfsUZAk3ke37TzEUa6g+z
	mye5CQWtv6YeAVvP+tx11+mdRtcUBUZnbJhKwphatBWxHLu2eg==
X-Received: by 2002:a05:600c:474f:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc368b5f11mr40086195e9.25.1797112960613;
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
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
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading time
Date: Sun, 13 Dec 2026 00:02:10 +0200
Message-ID: <20261212220222.26874-5-michael.zaidman@gmail.com>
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

The HWMON class I2C client drivers register the address range to scan
during the I2C master module probing. For example, the lm75 module
registers eight bus addresses scanned during the ft260 module loading.

In the case of ft260, the bus is scanned by ft260_i2c_read, but due to
an excessive read completion timeout, it took about 40 seconds for the
ft260 driver to scan the lm75 address range before exiting the probe
function.

Adjust the i2c_read timeout so it depends on the amount of data to
read, reducing the lm75 address range scan time to about 200ms.

The 25 ms per-report budget was checked on a UMFT260EV1A with a 24LC512
EEPROM by shrinking the timeout until reads began to fail: a 60-byte
read still completes at 9 ms and times out at 7 ms, against 5.4 ms of
wire time at 100 kHz, so the fixed USB, HID and scheduling overhead
costs a few milliseconds. At the chip's slowest 60 kHz clock that chunk
needs about 9 ms on the wire and a 180-byte chunk about 27 ms. Scale
the wait by 25 ms per 60-byte HID payload so a last chunk of 61..180
bytes gets 50..75 ms, not the single-report 25 ms budget.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the timeout of the last I2C
read chunk is computed from rd_len, so a chunk of 61..180 bytes gets
50..75 ms, not 25 ms.
---
 drivers/hid/hid-ft260.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 0ee56a9605d9..b12ddf4f82bd 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -65,14 +66,20 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * The ft260 input report format defines 62 bytes for the data payload, but
  * when requested 62 bytes, the controller returns 60 and 2 in separate input
  * reports. To achieve better performance with the multi-report read data
- * transfers, we set the maximum read payload length to a multiple of 60.
+ * transfers, we set the maximum read payload length to a multiple of
+ * FT260_RD_ONE_REPORT_MAX.
  * With a 100 kHz I2C clock, one 240 bytes read takes about 1/27 second,
  * which is excessive; On the other hand, some higher layer drivers like at24
  * or optoe limit the i2c reads to 128 bytes. To not block other drivers out
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
+#define FT260_RD_ONE_REPORT_MAX 60
 #define FT260_RD_DATA_MAX 180
+
+/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
+#define FT260_RD_ONE_REPORT_TO 25
+
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
 #define FT260_GPIO_0_5_COUNT 6
@@ -704,8 +711,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
 	u16 rd_len;
-	u16 rd_data_max = 60;
-	int timeout, ret = 0;
+	u16 rd_data_max = FT260_RD_ONE_REPORT_MAX;
+	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
 	unsigned long irqflags;
@@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		} else {
 			rd_len = rd_data_max;
 		}
+		timeout = FT260_RD_ONE_REPORT_TO *
+			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
 		rd_data_max = FT260_RD_DATA_MAX;
 
 		rep.report = FT260_I2C_READ_REQ;
@@ -754,8 +763,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		timeout = msecs_to_jiffies(5000);
-		if (!wait_for_completion_timeout(&dev->wait, timeout)) {
+		timeout_jiffies = msecs_to_jiffies(timeout);
+		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
 			ft260_i2c_reset(hdev);
 			goto ft260_i2c_read_exit;
-- 
2.43.0

