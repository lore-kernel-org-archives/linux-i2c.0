Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961993;
	b=Dh0s2e2K70dU52zS/VutKETZJNmbn1o72SZnoP0COj2unB3gduXca8HXCtSCa9B/C1Ca
	 YfONuOUfmXj8sdGDQZaulbL9BFFnD+LJU1k+TA5zru5arub5ROAJ0VPkG0iDp3vAuXjbo
	 gBmqaZqXVcVdo3I4G99OcyHg0C0pDwPdyJC27U48NvpwBLZl8keZWdOujmgk7fXNAWGYt
	 DXxvfSKlsv1297QltLJMctXQRp/0ixx1EacEdQ12ct8J/6ixt2j3DUoR9AWjd5jXbkAcf
	 +NRU57FTImQaEQISBwpDrTQnieAN15EkM2/dqI2fMV4RpIYkuO54dYYvn4KSE+Takqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961993;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=3He6iSlwX3m/N8A63/aXGC5AO2iL0jE+zT5F9/qdDt4=;
	b=dganFSwJVmP/oP1KqCO6bgEn1ZVOBSFpYIk4hGkWhjByn5/PULyyBtNPK9JmRavIjqZC
	 aRXS1X6aUkp3F4tu9DmpQTLPBOh5UCUJ8cpC7ycWvloS8YDOinF6lIICc1LdZdhO37vta
	 hHbqKdEphWc7LzJx6q+p0XoDh+t7gwY8iyRuhNIG9jViZR2y1PZcRpa291VbRV64z5XiY
	 pjoEM00pQpOHX+SQZouoaRJ0cB8ANhZtPRUYT+jPBHM+v8wPY4XatlJ/i4REIltMezEKj
	 +ZpSGiKclhHvsKb4+IoZ3vJp0LIvWehZPm1INj0TsDGCkwGoL+nYM8xXcNK96cdh20w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NmYuEDrz;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16E7606A31C;
	Sun, 29 Nov 2026 14:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NmYuEDrz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961988; bh=3He6iSlwX3m/N8A63/aXGC5AO2iL0jE+zT5F9/qdDt4=;
	h=From:Date:Subject:To:Cc;
	b=NmYuEDrz38flCp3t+YLL7rELTW4uW8DUcF+jSDuAO0xy1U6748hPQkTBvHeJ3Lajw
	 TMJc0MatAwKd4bPeBeIR5BPovlTKx64anM0FMBzMgInm628jI8zgsLpe6xjzilWG3A
	 e6lrBKLMg5aVrtW4e5Jx8spAHXsZWT/1nwls8FGk=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961925t6wh5leai
Message-ID: <tencent_515A9547F54F45A59027BA654E298091BF08@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL8ZNMxsYj3gctprCHkSgjGSBsURcz2nW5C6L3Teuc/ccaTWIVaq
	 HE6Vb3h98vlQgVmsxxIgXqzBZ+ZDFj9dk8NJ53ip/Pgphi9cOZk0jpIBNZUAG4/3sj1rDVXVzNj/
	 XCygxTMnBC3Vsiy1jVpzQhinVYjDIBOWFs9FiTocVsdjq7ti8A704IQ8hPkfIohMsyeTyVKvYjP4
	 8Cq2IYhOn1VNUzibUChWaAZd8fxkgUC5XXuDtJsGMh/FTzxbRa5AdffXTDS+jqmxkt6xWpYmHWET
	 A6/xGWdXhLQyQMumZcQ9b4mcsn8d8ZYGcv2mdFGwiXapk82hvd71ln6WJCEa/S+wGpRFRZfcmgsd
	 Y5j2TaMVLgTYsVfpV34TMJo48fd/KUr1lCElQ8ZlIz3l9RRWR4YX0F8EX6K5Vr+VaWDIsdehc5VW
	 GtFbcu2v5e1lo/nXkIOcqmwsABVjV3T9ignRCZSoMtmjj0zqr4dClu8eQoJsv5+zWBBYPCmjuiml
	 B8YHwL5VzTlqVSJDoLR3x1dn7mEAzJ3c2eNJGiEu//0KKGncQxlfWo/396tUuB9qf8oX5FupyYrm
	 U1SUGieupE8rUY/MEkklZ9RfB/TayxbIdYmftNLKaB3ppFSaqHktkK7DNXhhWZ5uRFuKmh/t3Rxk
	 0bk653r9ZQ56g8eACThquK9idwa3JHOZ/wD1PiJ2qcj/9Zhv/537r3kYa0Suj3aPrHt2kyYZkbbf
	 b6BZQe1k2nWD+VCoKgkorjea+QMXKyJa5VN4O+/jEoOrk8b8Lj8UoWP0fdUpw866fjSxgmQvhlKz
	 iYKhjlBttNxJPvNum3eo1TpyamqMZZw1JEj9mgMW5wUZADtdaqhfK17o0eCMMb91hLuBUrnePjhR
	 g93lbL2xArbCav5CZTRG3LgF0I7QrZT9P/ibRsHrg2xk9HiKsA3CpkSnIQPc4i7dg2YVQLQxaf9M
	 mD3yq9VqlylNC5XL8nISX5DplUuby0aP5aUDrGh+09JNfeR/eXNT2W5aXaVMj6qayQtt/vhhIEQK
	 uPuN8qzoJDI7J7E/0Nc+CHzPh5zCBqud3m3UgJsYOw6vQpUUlk8q07HnbEUM62NsLGyExvCw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:43:02 +0400
Subject: [PATCH] i2c: altera: remove clients before disabling the clock
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <5cd5c4633b9248a671e8.1.20261129141845827499@1298662399.qq.com>

altr_i2c_remove() disables the controller input clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and those callbacks can issue SMBus transfers. For example,
bh1750 sends a power-down command during removal.

Those transfers access Altera controller registers and wait for transfer
interrupts, which can fail after the clock has been gated. Remove the
adapter while its transfer resources are still available, then disable
the clock.

Fixes: 0560ad576268 ("i2c: altera: Add Altera I2C Controller driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-altera.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-altera.c b/drivers/i2c/busses/i2c-altera.c
index 0174805ff822d..0bd30199df45b 100644
--- a/drivers/i2c/busses/i2c-altera.c
+++ b/drivers/i2c/busses/i2c-altera.c
@@ -469,8 +469,8 @@ static void altr_i2c_remove(struct platform_device *pdev)
 {
 	struct altr_i2c_dev *idev = platform_get_drvdata(pdev);
 
-	clk_disable_unprepare(idev->i2c_clk);
 	i2c_del_adapter(&idev->adapter);
+	clk_disable_unprepare(idev->i2c_clk);
 }
 
 /* Match table for of_platform binding */
-- 
2.34.1

