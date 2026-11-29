Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962055;
	b=sEwwyPmd6Bo/7pDWsK7oHO941I6PxMsMT0sdN/je0lKnH/q+rS/gT8DkUmEjYcjh/XgB
	 0ORDi6tHzYJe1xK4hk5Mk5Jn+jju6fanrjfZqofG7rlU0Eke4yfsfbkczTdmaA+PnLwD7
	 yujD0SEWibAKsGDZufMBBaCp8KwPEzBlkvG4rVeBu93EF+rXLUGxkqZ08L87HwzL+Lr8O
	 px0F1ITu1ZeLkveVK9UDoJn7lKFPdUPW7SFZ8e9ZoossEZTUchno0l2VDnltg3gB3rptJ
	 TddIeNg1RV7oG03RN6ZxNrUTcgIw7UIgrPc4v1wr6wDARKK6FOJOiWapZI31osCrDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962055;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=beBCCWqpBNMsn+8G/bStd8kz9WhQ0vOkZz3ab9TXF94=;
	b=Ea9msOCfjciuCF8k2oYFGGFtU+NBU5qrGPYqUbgOKuRh2K2EZH7r8XrH8PknryZnyfNk
	 XGRTdkfU7WubPx8oecImHUgg01SxpEiS+fOJuiZnw/wJacsrGJt8P2tvsa4bwAG3Lsrsw
	 90ntLCjaohOIpEAQvieILSrEPXH9NO8TYjbVZi7dYmgCMV76gmYBsi7ZciL/dS6sXSmMw
	 OwgmztvG+OD+CWnrQhqYD9Bg+QgkNV3E9F/jMXZzfvxbaAlSzJD9d+tX3hUhlUKrVdCNX
	 D1HPfo0p0NschEnZ3EK9cUTioRJi0I3Ab+Vlb92kaWmqT5oRYCKhvWqj6247ixMTLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=c0EZrVy+;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA5606A31C;
	Sun, 29 Nov 2026 14:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECA5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=c0EZrVy+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962049; bh=beBCCWqpBNMsn+8G/bStd8kz9WhQ0vOkZz3ab9TXF94=;
	h=From:Date:Subject:To:Cc;
	b=c0EZrVy+/2v1bZLqBAxTC+yevvt7sAIPBBZ+h14+mqIVxawJ4Zm8iYYxJRyOEXU0x
	 pti9Av+Q7dOU1yNp6Pz4FNXP/k/+yAoDclIUSZCs45wCR8GReEX4nmHTJ+6eVygJyR
	 VRKGKHV4hWBA6OiLI7JrDQy636awJE0IUzn2yzEQ=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961987tc75e51i6
Message-ID: <tencent_07223EC83BDD68A779C0865FB0CAD77AF707@qq.com>
X-QQ-XMAILINFO: Mzcurg9uYAemqFIAxev7vCsrdDMeZxlCirftUEnSLvAJT3+LBcDG7rT+EfG/sD
	 TOEjY/LrsS1ma/UQ2pLca+sjYNRE79ow9MSSPO42vZ+n9F3XOMRIYDMU8keYhViFcvkoEPYDr3FZ
	 Z543eAqpPcYwXwJJ0mbLJCtnZXgFUIqDbOICnIBkF1lZ8a3YySRFRANfd4n6m0E+dDhqrfKLkx0c
	 FAVYIdj86zhJQk1wZPXkM1IJKAme3Iyep2HG0ZCUvjwAiUh8iXF6XR0r9m4lOrptbtMqJ/QITiYe
	 eT7YFsRLZFk//Duq2vZ1SXoPy2JzhiFFyeMU5e4PxWN3+7bZ2tb6SerOX7UCUj7o3oV5izn4ZtRs
	 3TM5wUDD16Xp9aejrTAfjPljiwWFQYXt/4lBtxilVL5UN5z7jUMOgS0dh8+fQy9lsdFukeUOnU0K
	 7PqqlExm5ZZ2bgt5W9Ay62rt1/snjrXc/YDU4xXfJGEmSCkD5Sl87DaRP8HpJL0tWfYH+513dFV5
	 /2rrqOv+BKlpSAtHtxPExyk4TIRUXNq416SR/gItTtUy/eeltcW0e+cLBPPG8bpKGusWZ40q3B/9
	 uL7IIOQnU2/+MGAGWtr+uLzCrTmTa0LOz/RkXij9sT9S1l/SRsSRBt3cm5uPSQVO7WKmMng1nncW
	 Y8Vt0AxQ51U3uKi7qWoNBecnrWYVAj+6tRHVQWcnItctPZ7uDClps4JRhGRidpUbpGSO8PZZ20Kx
	 C0ZqYj+/eFqcHv36/JiRVwawSkE3Q0iSwDvIA5zrIjEX9WexsaRDd3K4iysKJzruMZVWY7YJHedz
	 wqVArZpO55QiH6/Aj3U95hYI/KK2+SK/kDoRwRCRWXzxyNDXr/8Qt2x3koljfSt20ml6A6hLCs2I
	 4Bx6ue24B5t6A68EfRzw4/Cv3UV4CF2cIWHlB6XcfXiDXUUUfxlZNLmEH/7sQQBjAiUyrgfqY3jW
	 0KwGr+EIqjDg3UelSDVRx6Le0uy+fQWUEuwhXASC3yHDFHrYIYHqcJxoc/D8CZGPKBLDlY99ZCag
	 lwqfXW4pkGgFeAigeDj5W58AXcqeAqk7lOCiVilrk1cUaMM5PJwmlppf/VrYwDmsUL/2ejtQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:46:47 +0400
Subject: [PATCH] i2c: axxia: remove clients before disabling the clock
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
X-OQ-MSGID: <638b766e89b7b9996961.1.20261129141947080715@1298662399.qq.com>

axxia_i2c_remove() disables the controller clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and a client may issue transfers through its existing adapter
handle until its callback returns. For example, m62332 turns off its DAC
outputs during removal.

Keep the controller clock enabled while clients are removed, and disable
it after client teardown has completed.

Fixes: 08678b850cd0 ("i2c: axxia: Add I2C driver for AXM55xx")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-axxia.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-axxia.c b/drivers/i2c/busses/i2c-axxia.c
index d1744c0ae7bbe..8350c3cb3a3f6 100644
--- a/drivers/i2c/busses/i2c-axxia.c
+++ b/drivers/i2c/busses/i2c-axxia.c
@@ -795,8 +795,8 @@ static void axxia_i2c_remove(struct platform_device *pdev)
 {
 	struct axxia_i2c_dev *idev = platform_get_drvdata(pdev);
 
-	clk_disable_unprepare(idev->i2c_clk);
 	i2c_del_adapter(&idev->adapter);
+	clk_disable_unprepare(idev->i2c_clk);
 }
 
 /* Match table for of_platform binding */
-- 
2.34.1

