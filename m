Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961749;
	b=dFQ3YfOfeLuqsuuJnizyXBJl57+k7QThScNZGTJZHNH2JU3yKYaAS2guIBpzBBJxzOaJ
	 wZF03rMz4AGp6z5eyV6HKZHdpcdAFMfmC6gGmOB4FMVnK2YO5f3vElYhmapk1tjGDiAqJ
	 SaaP+lHp5PIyIT8NuEavJ2lGdpb4Su3vV8vvqVmwkGOyWJ6zfgkWY7WiHF48Utv74hQyh
	 9xl5s9KQZGG5ZXoGg5MSVgqSE0FY5IiqsKhm8th/FHzfjuqoxDdPSRY7LDc5dLzkIaHIS
	 HLHm2yPNjIjWQSWVTX1/y3JWeKrsanUtTLTGnamjbFmdZaIvPzqexHJlZSNJaekaz2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961749;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=tpXNrpTKAQ41ms0Se5OiO+wVBdr0dDAtAbfGpnuiImc=;
	b=Eu0P2w6EUS9ay69ou96/mBn+QOyDtJ61cA5EWQ0itzc6FAPiPlfXEYqnz3HUQctRuzwN
	 kWQb/w4xlaH4m7A/keibHss4t4f4o68HkUgkdTs1gVkQRfghhRad2orNeRxVd+jpjbzPN
	 RfFGeobHfUuZXoLxkFF7op6hBSje5TRS6RMONh9zjc2ulIUUTJfteZ9dQUpJJxVrA4HrV
	 Is6HePi5q8If1WYUu8JzJmeM+0XlcWOwxGFsJKgQQ/QS81TSJManNkGi82M/aUyhcloxa
	 JcPxyXxqC5qThB2TjPwV3Jq+EI6C34v42t3s2XtBtRYhT71n/eAbSW7HEtHM/JtKbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wavAhqHm;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B3A606A31C;
	Sun, 29 Nov 2026 14:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B3A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wavAhqHm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961743; bh=tpXNrpTKAQ41ms0Se5OiO+wVBdr0dDAtAbfGpnuiImc=;
	h=From:Date:Subject:To:Cc;
	b=wavAhqHmerMHLC3wWAXcxZnuXHOKj8K4b2Odqt5nzsWXm1QlPTMbf43GUfgzkb7UN
	 CT4q6J6yDsKSt/d0/eKyQqFp9E+a+TWPXm205yBHD+ZVz7pggCmVppnBve2j9dzG3p
	 L6p2Z8ronFEDCrrOKiwSvM9oy5P4Ob6UzACPqncI=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961679t51kolvpk
Message-ID: <tencent_51A172B25EA8A804F25B77CF290D30F43705@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uoQ1BxH5cKKHsVvixLtmpnsOVqHJMBAhS3vlV353j5Ri+ioHICa
	 KCXWbQ58zEhl7O22+6H9d02OMcLGesuHc4x+6+yHv76fCJlYn+3XptS53kpsezbM09Xez+eBo+8J
	 twt/MuHMlwkKZ6kVldkMMlmE4uBDjj/QEUZc5czSRIcvcdGApQQFwEcT/P+4EmO9gmwAwPopdqud
	 ur+yADWk7GJwIA9D9UJat/xQ3+5P3VEdamhsbMx8uWfqWppEHlQbwW9dbT1ikUR7kEKkdIjeWudh
	 WfvjK6gkuCmCEy4CRxPxkAJh+8ROEdHqTm3ZBaUg1g0HgDtZyQ4y6Ecv8DGrsLYySHoPVwpYTGL8
	 L/zaJu1itvoDV8W8arI8IbB2Sw4Pzv5pLLBDDDNxFfxg/sMjRDEMsufaYJk6+ntn8WahLuDzFB+K
	 GYGvox2/y2PAIzKqQ50xvB79eSkj0ROvxRSeWsZeTrJcCzIp8X3CJmllJHDprN7rniPE4WIU2zTZ
	 UXNXOaOT3I25gK14DfXQMVcARiMJux783Cg10mGpBA4fPXTdQBlRgYMN84+jtNLJPdwjE9FfKlHX
	 p5LlKHwWJ5V3IOSP844S/Xu1bdQNo9qEAwXe4vjOCAJogRSOe9BDFKq3qEpdRxwopt7BI2cTyHfg
	 6P3MbnVloevO/B6vAtp6CwwmZt2sBJuNw/kuGX0qWmwkt36kfzcQwuNb7m5WEaqfKuJmcpHSh4tf
	 8BFkEOHGr7soItCqJcec5WZ1yJBmjy3IIcxHVz+uZho27p+7pLPsq7YVF+H5KDKEx5TXyLI/D5B0
	 hxAr7wkU8vyqUH9y/Fer8rlTolF0l9YDqwOO/kP3+A10PtOKxwBuM2xpIyg+NoFrwlIoXWQSmHW7
	 wBgD9YpIvdOfy+iZjng9LVz0ZS4AmDrJYAHR/XGCRWwg0v+7tHoxQeU7+R3Dr0ES8fAqNDesoKiC
	 fpGnvjcsK8j7hvdXBYsMNa5uZ31F3vIAOwFzX8Uqsef69uNLh0EdbEZFYi1LHVRaIn0QN3uInycP
	 6w0vmOwRXbwuJGYwXMvVcbq01xyeNLk3/RvnPrjF3odQNjM7WbOFP/+Rhq+ng/VCvcK9O1wA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:45:25 +0400
Subject: [PATCH] i2c: s3c2410: remove clients before unpreparing the clock
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-OQ-MSGID: <7445ccc38af1b41a0315.1.20261129141439724191@1298662399.qq.com>

s3c24xx_i2c_remove() unprepares the controller clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, which can issue SMBus transfers through their existing client
handle. For example, ina209 restores its configuration and calibration
during removal.

The transfer path calls clk_enable(), which fails if this was the final
clock preparation. Remove the adapter while its controller resources are
still available, then release runtime PM and the clock preparation.

Fixes: 34e81ad5f0b6 ("i2c: s3c2410: fix ABBA deadlock by keeping clock prepared")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-s3c2410.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-s3c2410.c b/drivers/i2c/busses/i2c-s3c2410.c
index 35583d7f34a74..7c6b2649784fd 100644
--- a/drivers/i2c/busses/i2c-s3c2410.c
+++ b/drivers/i2c/busses/i2c-s3c2410.c
@@ -1136,11 +1136,11 @@ static void s3c24xx_i2c_remove(struct platform_device *pdev)
 {
 	struct s3c24xx_i2c *i2c = platform_get_drvdata(pdev);
 
+	i2c_del_adapter(&i2c->adap);
+
 	clk_unprepare(i2c->clk);
 
 	pm_runtime_disable(&pdev->dev);
-
-	i2c_del_adapter(&i2c->adap);
 }
 
 static int s3c24xx_i2c_suspend_noirq(struct device *dev)
-- 
2.34.1

