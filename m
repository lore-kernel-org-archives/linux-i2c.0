Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962117;
	b=Ev3vEXyyVcIm4Jq3lYU2iOcLh4GEtc+CJQksmciJxC/OPPiQ7P4Z5xgEPsKPvoEICSNK
	 AVinhj6bb4lc5thhFGxo0Xns+st1ugXUDBqiYJSRAa+mkBRyK1tw8vz9yF+iJu8X1pNUH
	 pGewVgq7XsCYdnmuQiXWkRI/lC2DaRizq1Uy70m4g+53M+ayDxjbyMgW6pkuGk78cqgzu
	 lo0iBusaIOrOr/blQBBP0S04GlkJjC8Ck2MqWBn1JaFVJuqTxiTm7LTNkSmOuxJJDjvn3
	 2BD/PAl/PwT/jD9Mdj7PbyqenCBah9MihB9jQWX47dWISDuNLJCQF9UqSyoMeb61M6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962117;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=6I82Ah9mK5PR+dKWI5ovpRsrJW5+Hu803iVOeCTFscI=;
	b=GP2D+cTRYpbTt4kl8KwxxOKQqnjJaPJztkJAtJkRDZzfj5vwww57Tzv/yuJe5SHjZCfS
	 a8EXN9HjSn4VZTP2aPBr2y8EjIcL6Xk2qjAVVNkxtDRwnuP70fOAkhdIUKxyME0ctB01W
	 w04er5VjTkM85PttIAkmW0/TKx7txbfChLnSVuHYzGq6z7bYf5vUWHgHPFsnRG/CyV9vt
	 X34hHrtL5z+LWgkTbvjoAMBYi/HTU/aJKJoV1+kR/4IGaVS0X53jnHsJulF8RtZ+5Mdf9
	 1TJAaLgHJzAvlpbGGbvQMN3RvqJ6UpQGnmi+ogt4/rfZz7NjW4gkOuzee0zq1W/o/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MWMqvEZM;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5272A606A31C;
	Sun, 29 Nov 2026 14:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5272A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MWMqvEZM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962111; bh=6I82Ah9mK5PR+dKWI5ovpRsrJW5+Hu803iVOeCTFscI=;
	h=From:Date:Subject:To:Cc;
	b=MWMqvEZMa8qS5/cIPilXW++TmviCdgyrp9hRBj+LGUKV+gy/YJd1R//mkuUMa9Hmf
	 hKk1k7YzSFQOOa04ybLcX71GpLMadlmxFNBgnkpd8f2rGBVhbiWrP6Npo2M39DQdSS
	 9Ab6XrSTk83GlDrlbRYWP1Ehl/tC0tA4YKgIwWjM=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962048to5xf579o
Message-ID: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
X-QQ-XMAILINFO: MqG4KXyEKpQyEFOhqMQwYHKOvMHMCQi4LgLwq1nB6XGFxn9B0QkrogNUSVAtyH
	 gG84bHpV0bUdKkO+b1J2zk+ATMf9S+bc2e1dXua8Z0MyCiB55WnBl3cUbpfMMMzKpj0g61yqkklB
	 hDhultIcjt2Id4LVoPXmgk07n04hiIv4w3WKzAmqzAdbJdNR4M6goOIsQO4NPsIeg/PKR0Y6Xejp
	 S0jt8nGN917/G58sI58bMsdNuJfKnRN0PH2fF0ShZ9sPIc+OFqWua9+DusVzRYyBigm0rTtmla5F
	 6yfTNRg88MPidHNJ48THugxTJJAG1sWn7F4U11bia4GuKlCSrspcQ5f6yHy6BB+YOVULjRDDIXdK
	 5rZbYi9bj4nUQ2Bb/Vuf1iqiVIDseSeu7Kld/7mDpxdtL1U9Hw77riX8p2J6UAyJI6x1N9+1diKu
	 B+hu3eqi2W/lQa6VABs+5AbY4y0GRaNH/zYvWdbhOlycaZgPkHuUOZTCNHK1lIE8wEzliQhRz5gD
	 7SGpfZ9PT99/qfKTr8s8bhlD+75y0fkE3KW5bE8fvrR0PSY2Xqn8ijcky8BvQWpM2zsjscYpvCMv
	 CJTBUjK/Q8eUMQO2KkaBoBk9PIsEdgIVrNzkjmdNQeMAcQg9yxZdfEV+Z8s4bAKxX3R8AHJUaHyR
	 YjHOyCvH/AngGJu0tKcOg5w+nr9oI4X8ahTcHm6+WH3/3xgdj13v9pfWHvQw6wpe53f9sAWTMwdo
	 Gf8kG6qxHkClkBxqy1r3J7gtTH8c9MCUseYfHaNQfpentRp05l0wO/EzC0Gyyzvrs4CC1uCK+WKx
	 n91mVZPH3Wc1wrx1ErwDN9uWJ5WrjcBg9vpm3crTS27GeoZ6PURPO7sDEMPDb2+uKSvuOiAcVTJZ
	 49GI5llhSdbdI1mo7tOfL4QyF9nUcYf03W3BhWDfgs5uvxHj2nf6EtDVEmKzQmqY2o5YQUtCaChq
	 vQaHbbs4gehwYlVwukpXe5Edmj/bjlDnG5c1+oDjM+PJCDP6wmzxm6FzeIn2V/mwSNREFu62yr+v
	 tSOcCuYYgRtQRs8S2BbBzEqVhdjz5lQXNaiN+pTNM54a4yHWKlq0k+zHD+R0lfkKM74sng3922w0
	 JZtpA2
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:49:59 +0400
Subject: [PATCH] i2c: microchip-corei2c: remove clients before disabling clock
To: Conor Dooley <conor.dooley@microchip.com>,
 Daire McNamara <daire.mcnamara@microchip.com>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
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
X-OQ-MSGID: <5920de06b81a7d3a05dc.1.20261129142048335570@1298662399.qq.com>

mchp_corei2c_remove() disables the controller clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and those callbacks can issue transfers through their existing
client handle.

Keep the controller clock enabled while clients are removed, and disable
it after client teardown has completed.

Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-microchip-corei2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/busses/i2c-microchip-corei2c.c
index e5fa28f20228c..7e772893f4a4b 100644
--- a/drivers/i2c/busses/i2c-microchip-corei2c.c
+++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
@@ -620,8 +620,8 @@ static void mchp_corei2c_remove(struct platform_device *pdev)
 {
 	struct mchp_corei2c_dev *idev = platform_get_drvdata(pdev);
 
-	clk_disable_unprepare(idev->i2c_clk);
 	i2c_del_adapter(&idev->adapter);
+	clk_disable_unprepare(idev->i2c_clk);
 }
 
 static const struct of_device_id mchp_corei2c_of_match[] = {
-- 
2.34.1

