Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112973;
	b=WWx1Jzuq5NCppZUU4C1QMRmOYIuunOLSBTe3cdaQksx+5uLx4Pg5X3inzSEG9uINWZgI
	 hhnrugb0CX0JSGqmh7mr5Y4UujrH2wInObI+zC8uNaZEiBAoLqB89s65UhzMFwrO8WFce
	 /5AW4LxNlV5axSlNWujSGtoe2Wye6zEzJdnEOhe1fdO/32Ra5KgU4TVagnaLjr4j4qJUy
	 q5fFuegZ1xWqt4lvSJ5xxlSkvHR3DLgCU6pIab2GfuEl87nZvdoMuGkGeRBH+ZapuVYK5
	 VO5HqnMmjF98d5fg6dSIJ+WcBTJ9Dp4jtJZIfzdm9CYrFrnN4uIoq96ZJqE5UmoTW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
	b=qKWh31UCbu5GG4dYBjyn0/QGNN7XEa+onMDmFSq+gsW2Fgk7OkT2S05kBQgJnAhXxvPP
	 NF5hTDpb8f8NoY3KxptX7PN3uqhfZL6WiA0RXhs96mRzIeSQs7bJq3IoSXWNmQYtNmVa9
	 z3QLWwYBETKrArVCXWFFz0fbOlrwPxRvXu3y+SEVsOzA2+QL9Q2Or2aa+cj5E+vBLjEFl
	 PtdivAFH2wMgBXljlcGrSZWddG6Wdv6UCly7WGEo6Nzbx6yFMAtlDsBrm4P8rZ5INbEfZ
	 2zKi6aJOxhylo2d4GQUtObj9DCFpKhPg2sY4EyaXFvq2+WU4iMD/OwnHzWZVZpbhx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjgRON1b;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01F8606A6B0
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 22:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01F8606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjgRON1b
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so1240995f8f.0
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 14:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112971; x=1797717771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
        b=WjgRON1bSYflcC9QM+2x3HUpw0/hp2mn+s82HG4aNDn9hTcu/9eSsgScgdp/JmXZvs
         7kerjaN/aA5G5kdUtrgWr35SYHHGd33d4lvmEb4O2qeUUUBO3rP2BkjywusrmIt1zhJE
         H11/7/MiP/efw1x8qf6TPjBtsyUX44BLg2O4tGb34C8YsaOx2kz0o2AiclXsXF8jxADW
         zHpYIDw1/LWwj+RltIv+5v+XgzvVyl840TLKgTtKLttW8m17J/oaipSX2XAqnpbKpkwy
         mBBxjjQDCde/otjL2MgvsviJNiXH1M19PMOj/DWd1utznjds9BujnhLfrrZt7/u/tEJq
         sqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112971; x=1797717771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
        b=MZI8evg/OcdZ4ExFSGBxp5YyRNMmC4tZXVbQk0+1F3QuT02dlyoMGI77RvLQzHwYEY
         fdHt5ToefAnubohXiRGEFTJhj4ESal9xUY+N16ifqltOHfW7nfIEG7umAVkDyi4eEufD
         Hf3f8hBgLEcbkz1GdqHAltEkb2Qn/3qWFECIxWNRGqfmQ+AfNyg8JPRP/bbFw0DfG+eD
         FSHbGZ66PL1wY8CG8iRA9k97D24+hJT7ut2Ihny7wMW79+dXesMAfkuPeiSjJoldO1l2
         ZdzgqET2lgdydvW7rRW1iyaC5JAP9JiwT/cx94BM9lPe1Qo+wXB9cJBqhy805P81j7G0
         fYyw==
X-Forwarded-Encrypted: i=1; AL+hErGyGL7NrNECsVVR9wQUlRc81TDGqlVY2Co0SkKGKCUnhYXQ3DE33593zOsy7JH95nmHMy9d8+jgmO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuQ9Jx0H5J6PoBdsjR6Msa2wWbT79OEj3bHzS2yZUH2atqSdA2
	cZs6aJCZ7vYZraEc/X9lFiJ4W3xCg8t/BnSYbKErkqfatBo73kw7a5pa
X-Gm-Gg: AZFdTZdnPzPzDMFYfon18ponTkB6vDvMvR4my2IJgZoVCGPcQhA5ZqH99z4FYeRXRkx
	D/iuG5uvynyX2dyQxChpMjVHwIoFmMes6xWO2CBNIa7mZz8fQYbHz9QQT8FrYDDsgnxyN3i2P8F
	PNo9YsfQ+J6bbSje6nMpem7QZBL3+k+wzZWffMHLbmeij/qBIoSVZgbuEMahRYBM3IpR9LmYIi3
	sMUwoud/9hsnqLm6GFCdtcp7kDpEuRO93/Kj3l2YaJbjymIF3XFJXCY23rwNGuoT/m9B0B8T5m8
	JJTga2POt4KnHq3TLSZgL/TDW3V2cUxAsXxvaDfvY/HmhUlxTtYSVBuawmDNOkfR7PltgTJVs49
	pqfCJtg6Q3dq/tWazN94UVO++/1GRNVb+oHOAC1o3yA6DLNu/ddEqu2fgiMDFNbcMHb2QwWxJgi
	1NMHiSHw4lkRb5OBq5ra04lvSmb0wcalxn3JWZv8DVRJh5zGS8q9XYD7TLq4SAeEpFmAtQElobv
	Z6OOM6p5Z2HGsV9/rZxryZGCXXwY7cR0x814Q73SqFH4vzwD6qsoxBd9Fq4OgGgJxG7+EgGgcW9
	rA/+vHvgt0Ta+gEBYv0iOdq28XaF2lg9VII0SeqGRr1lFPSBdoM=
X-Received: by 2002:adf:e011:0:20b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4e4e472a540mr3342574f8f.10.1797112970598;
        Sat, 12 Dec 2026 14:02:50 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:50 -0800 (PST)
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
Subject: [PATCH v5 09/16] HID: ft260: group sysfs attrs per HID interface
Date: Sun, 13 Dec 2026 00:02:15 +0200
Message-ID: <20261212220222.26874-10-michael.zaidman@gmail.com>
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

Split the single sysfs attribute group into per-interface groups based
on chip mode (DCNF0/DCNF1):

- I2C-only (mode 1): I2C and GPIO attributes on the I2C HID interface
- Dual mode (0/3): hid_over_i2c_en, i2c_reset and clock on the I2C
  interface; GPIO and UART attrs on the UART interface
- UART-only (mode 2): GPIO and UART attrs on the UART interface

i2c_enable is GPIO-related too: it switches GPIO0 and GPIO1 between I2C
and GPIO, and its store updates gpio_en of its own interface. So it is
on the interface with the gpiochip, the UART interface in modes 0 and 3.

i2c_reset is an I2C attribute, so it is only on the I2C interface and
not in the UART group, which holds the GPIO and UART attributes.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fixes for the issues reported by Sashiko:
- The i2c_enable attribute was missing in modes 0 and 3; it is now in
  the UART group, with the gpiochip.
- The i2c_reset attribute, an I2C attribute, is no longer in the UART
  group.

v3:
The err_register_tty path, which patch 3 adds to ft260_uart_probe(),
removes the UART attribute group of this patch.
---
 drivers/hid/hid-ft260.c | 58 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 36b921b8deca..4c6b37452860 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1563,7 +1563,7 @@ static ssize_t i2c_reset_store(struct device *kdev,
 }
 static DEVICE_ATTR_WO(i2c_reset);
 
-static const struct attribute_group ft260_attr_group = {
+static const struct attribute_group ft260_i2c_chip_mode_1_attr_group = {
 	.attrs = (struct attribute *[]) {
 		  &dev_attr_chip_mode.attr,
 		  &dev_attr_pwren_status.attr,
@@ -1571,7 +1571,6 @@ static const struct attribute_group ft260_attr_group = {
 		  &dev_attr_hid_over_i2c_en.attr,
 		  &dev_attr_power_saving_en.attr,
 		  &dev_attr_i2c_enable.attr,
-		  &dev_attr_uart_mode.attr,
 		  &dev_attr_clock_ctl.attr,
 		  &dev_attr_i2c_reset.attr,
 		  &dev_attr_clock.attr,
@@ -1579,6 +1578,28 @@ static const struct attribute_group ft260_attr_group = {
 	}
 };
 
+static const struct attribute_group ft260_i2c_chip_mode_0_3_attr_group = {
+	.attrs = (struct attribute *[]) {
+		  &dev_attr_hid_over_i2c_en.attr,
+		  &dev_attr_i2c_reset.attr,
+		  &dev_attr_clock.attr,
+		  NULL
+	}
+};
+
+static const struct attribute_group ft260_uart_chip_mode_0_2_3_attr_group = {
+	.attrs = (struct attribute *[]) {
+		  &dev_attr_chip_mode.attr,
+		  &dev_attr_pwren_status.attr,
+		  &dev_attr_suspend_status.attr,
+		  &dev_attr_power_saving_en.attr,
+		  &dev_attr_i2c_enable.attr,
+		  &dev_attr_uart_mode.attr,
+		  &dev_attr_clock_ctl.attr,
+		  NULL
+	}
+};
+
 static DEFINE_XARRAY_ALLOC(ft260_uart_ports);
 static DEFINE_MUTEX(ft260_uart_ports_lock);
 
@@ -2289,11 +2310,20 @@ static int ft260_i2c_probe(struct ft260_device *dev,
 		if (ret)
 			goto err_i2c_free;
 
-		ret = sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_i2c_chip_mode_1_attr_group);
 		if (ret < 0) {
 			hid_err(hdev, "failed to create sysfs attrs\n");
 			goto err_gpio_remove;
 		}
+	} else if (cfg->chip_mode == FT260_MODE_ALL ||
+		   cfg->chip_mode == FT260_MODE_BOTH) {
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_i2c_chip_mode_0_3_attr_group);
+		if (ret < 0) {
+			hid_err(hdev, "failed to create sysfs attrs\n");
+			goto err_i2c_free;
+		}
 	}
 
 	return 0;
@@ -2344,12 +2374,14 @@ static int ft260_uart_probe(struct ft260_device *dev,
 	cfg->uart_mode = FT260_UART_CFG_FLOW_CTRL_NONE;
 
 	if (dev->chip_mode & FT260_MODE_UART ||
-	    dev->chip_mode == FT260_MODE_ALL) {
+	    dev->chip_mode == FT260_MODE_ALL ||
+	    dev->chip_mode == FT260_MODE_BOTH) {
 		ret = ft260_gpio_init(dev, cfg);
 		if (ret)
 			goto err_hid_report;
 
-		ret = sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_uart_chip_mode_0_2_3_attr_group);
 		if (ret < 0) {
 			hid_err(hdev, "failed to create sysfs attrs\n");
 			goto err_gpio_remove;
@@ -2378,7 +2410,8 @@ static int ft260_uart_probe(struct ft260_device *dev,
 
 err_register_tty:
 	if (dev->gc.parent)
-		sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+		sysfs_remove_group(&hdev->dev.kobj,
+				   &ft260_uart_chip_mode_0_2_3_attr_group);
 err_gpio_remove:
 	if (dev->gc.parent)
 		gpiochip_remove(&dev->gc);
@@ -2486,11 +2519,18 @@ static void ft260_remove(struct hid_device *hdev)
 					   dev->index);
 		ft260_uart_port_remove(dev);
 		if (dev->chip_mode & FT260_MODE_UART ||
-		    dev->chip_mode == FT260_MODE_ALL)
-			sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+		    dev->chip_mode == FT260_MODE_ALL ||
+		    dev->chip_mode == FT260_MODE_BOTH)
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_uart_chip_mode_0_2_3_attr_group);
 	} else {
 		if (dev->chip_mode == FT260_MODE_I2C)
-			sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_i2c_chip_mode_1_attr_group);
+		else if (dev->chip_mode == FT260_MODE_ALL ||
+			 dev->chip_mode == FT260_MODE_BOTH)
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_i2c_chip_mode_0_3_attr_group);
 		i2c_del_adapter(&dev->adap);
 	}
 
-- 
2.43.0

