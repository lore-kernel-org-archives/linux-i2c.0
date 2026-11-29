Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961686;
	b=U/fRPMb8AiB4GeWJ0Pxz4QIewUmtL32tdwnsHgQWeYJlXRXvjSY/+z/cAeLjHBPKEetK
	 LS+F7tQ1Vj8DPQcUD1z+2lp4d9kd+q2eJ6MBFyH6IrmtwgTtbi9bKt4w8CGVb7GgU5HkK
	 /WF1EWykVQ5pajRBzW7VZI3HuIpRBi4tHvTGVUQTKEyX8wiqMGY+ueIzXKTaQV2REmHLj
	 8gSS30C0+o94Xh4Jr/SLDMD5oRhjTG6idZH35rzjYIAVGb7uxh1zMkMQxYkMP6V8XH1RS
	 cBrt1uyduU12Q6bhpDVaF/LBMwM6bdVwzJyiwQ4bvIMU3bsQvuUD8bYYGSMA6t5WLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961686;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=ESpzasmUr/LfCQeiWo0Zx5BDboFVUPWMrVOO7BipXhI=;
	b=2qb3T5lturUoyxDmL2hP3l6nYtFgr9dirB0u8UxLhkgBDc9o/i7fZwq6wtyj6Lu/g9Ng
	 xLTTYDesXx8hQPb3zNG2aZK8O4FcPYF9K0rfVbNymOiWdVi+CY6WLgmdxQarKld8atdtx
	 rRJm/BtKZq7dFUhgP/ZDhc+ZxsCYBTcmtDx8ckHuonGKYzKixlOszmfemcDJs29RC4sp1
	 PIDslg9NZ9a/f3/Cik3AaFxG4hsRtKPR/DSEB7ymCd4Ig1/oK34EhVrAC2OJ8mh7fy1RP
	 zXDCoEl9SNIvnC39kH7BkzEH6Zrv/yY3SYiv0yuzqhKWcTvU4jAJQlEVPMdWwAFQ++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ej+8DY6R;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F78606A327;
	Sun, 29 Nov 2026 14:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F78606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ej+8DY6R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961681; bh=ESpzasmUr/LfCQeiWo0Zx5BDboFVUPWMrVOO7BipXhI=;
	h=From:Date:Subject:To:Cc;
	b=Ej+8DY6RJxolryYFjX8vO/e/xwWtp3wkz1Wbl7sHroYMgBOC0uOj52r+hPV0zdhIk
	 +M6IpcOkaxv4yXtUaMeF6+zTxVVLQKhiqtufAnB33h5s3XKIX4B+NP6zgifKX8wa6/
	 engQBhyP7o0fkLSWAtDvFWhQHpJ9DUozT4PXCB84=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961617t53kri8gk
Message-ID: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeZOwKN5FEjzUxPDX6BjBlBlRyQ/hTMU4a6VGE3HynqXvbChGQBM
	 mRjJ7GI8TmQ5a2m/iy1vRDIfGMZhLScQ+LLRpLwFDqW6FKXJ8xVEgM/K/hO+msCHEZb5MkKQ0xzc
	 L1sg8Dpb/O8HLYqLtmqw776AU77zKEbTdmMMR/AaquNkyt5AEnIAIm1iNTWHEZmm+pnLQcT1lu9U
	 qK18e6Dnz9NJVgYnJQZ8tWFrbUiUtwXe+vupP2gf8aURyymdFc0ecYxt+cXeuC0s7IwuiSHACg6C
	 CJCVSKLKA151Wb4tbANz5u9OcG/VOX21nGrVWo4UV185XQYe1rlqAt5Sol7RZcipN6DoJz7Z0KQq
	 PZ8ky3XkXd6YtqbzUTyBk+OBD1FwhIUCarcWsXq0u3SDE+oJnnQndLl/ZINg2b81IDXkl8SJx1Si
	 n3HL4k44kOMXlwWIA/uspQCjrnxrBkyGLkm3M+3+qf0eWRvQKA7XWrOXtykI93IOPqIunHU09oUq
	 8oI+0NhS0fIMiNs+tY3GP4Gj7DyeidXL/N4xxbtQ0RqGR1c1BJQSyOWKwmIXV+y5rk/AKmtt0OKP
	 SggDts4UGwa4m1Y0qS65q0KWI1oOlQZ1TqXHVNz/vg1SikSZIeVJlfsN4QFQsseQ673MhJyn9Ga1
	 IvS2IJ3PX02IL2OMWQo9yuoEWUf+V3VLIr89H+e6IZ3rdywLyAdiB8XeQk49UmkfIMtyJr7Qe4NJ
	 bJI86MNdmvQLcAu4J3x57CMrnQSf6dUdhSyL+NhLK8AOp+K/PGOuB/fhXoYqhN+cFGCDxyvJQH0r
	 GuxlLc5Ms6+EfHRznmDlwl0+wF0OisOnw4cFeMo6jWV23eh3Y8IyBseaZ59Wuvjz4LIfGQ7j444j
	 2p6peaWVbJSH4OyxKzrMlx01ummYkqjOzFM/X2sB99L0yCJcKmhfCcNc5xtn5bTHddeteb5mmzc9
	 3EBHQlctzW3TPLRgfPl6Tw8q0unFyNdqPQjWBT8M68AzvqBsyI7FFx8Vj51fXYMrmLhiEY8h2Q/u
	 RuzyDaS03DdBcm1HZL/KEZu2rCVQRTcEMq/7aKB6Tc+8ksCwY4xrrj3qGf0abVYJmxmEB2vg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:29:28 +0400
Subject: [PATCH] i2c: bcm2835: remove clients before releasing resources
To: Andi Shyti <andi.shyti@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>
Cc:
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 linux-i2c@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-OQ-MSGID: <e3292a74fbb3a80196f0.1.20261129141337475942@1298662399.qq.com>

bcm2835_i2c_remove() releases the exclusive clock-rate reservation,
disables the bus clock, and frees the transfer IRQ before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and those callbacks may issue I2C transfers. For example,
ina209 restores its configuration and calibration during removal.

The transfer path waits for completion signaled by the IRQ handler that
has already been freed, so cleanup times out and may access the controller
with its bus clock disabled. Remove the adapter first, then release the
resources after all clients have gone away.

Fixes: f3b54b9a066e ("i2c: add bcm2835 driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-bcm2835.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-bcm2835.c b/drivers/i2c/busses/i2c-bcm2835.c
index 0fea44d4df6e8..a9067390c1f73 100644
--- a/drivers/i2c/busses/i2c-bcm2835.c
+++ b/drivers/i2c/busses/i2c-bcm2835.c
@@ -506,11 +506,12 @@ static void bcm2835_i2c_remove(struct platform_device *pdev)
 {
 	struct bcm2835_i2c_dev *i2c_dev = platform_get_drvdata(pdev);
 
+	i2c_del_adapter(&i2c_dev->adapter);
+
 	clk_rate_exclusive_put(i2c_dev->bus_clk);
 	clk_disable_unprepare(i2c_dev->bus_clk);
 
 	free_irq(i2c_dev->irq, i2c_dev);
-	i2c_del_adapter(&i2c_dev->adapter);
 }
 
 static const struct of_device_id bcm2835_i2c_of_match[] = {
-- 
2.34.1

