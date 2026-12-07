Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658415;
	b=ryiS7mnPXVuerbnK+cg5XAjwsWTPE+nCM9/Vc6DzE5fgerl4i9Bn3a8Tj3gVEF0R+gXI
	 3K6pPa9mDh8a9ReKvbdLuc4Q5LU7XOBOJN097xGj3v0bXCipQyXTT0Mf4RqAT/QYotMKO
	 la0BvfeTBRT4mXUFV4wADbZWYXHOup8fJuUkHydq3PqRrilRQ0GpfSf1sjzWza+aNO6jM
	 vTbseNSu/JHRWhM/bZ8jiaY+Ye0HCz5bDygMZ5GrcfX0Tfk1Kk9NtRhiB4JdJxF5xvi4p
	 AeF/KpHfhHbR9zZpUK1+Bt3VQKBtGk5NdBV/m5gfYPXo/DAz9OZ0e4dZlUwfTY5kfyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658415;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R8sfGFedbL3MrDDFxAggq7bqs1q8RSg5uS+mdTUOhW0=;
	b=ITcZ3gjNQ7/m3vI9xVMLOmbae4k++nGzLqyO8ptvajfP3+XYtCZe/7VvmdoTcxgqJlND
	 pg5vrAi3j331AeiA7TLjNMU2J0UdOn7UH26uUVpVbn7KxyXBpwPCmXHK0vLpZ0Skstfpz
	 y2GRO4uGSgPHQ7QRXgiKNog/et17t3ATmQTAuyUNddrF4/+qO/YTNfBw/vIWSnh0ODfMi
	 o39uUrNdrNTzE/heug6QTpa9PjfjSex9NvIQ9oCEBASqVRjUo6kwwzQMjA/uTfpX3YvAE
	 NcZU3z9OGLh9YBiDe0qGva+A5lTeNpXL19RAu5ZDaUjwAWE75uGs8F7sER/kL/b/z/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3dD9jxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEAA606A31D;
	Mon,  7 Dec 2026 15:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3dD9jxs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796658415;
	b=bXv5ySRg/LpSKhq5l3WJLgLcxFX39OlgoF3J05ZkDV1LdcL+TxeZFq0SaXXahIgzGGOS
	 KWJoCvezAsxLm8Sm7wzx7EujydvwBCgq9D8rxQFcfdCfH87CZI6YAW4x2zeHW36hiFsTl
	 osFC9VztiN1MxFNgHkymK7YAU1icpqZUOx7u5HJc+29/4XrFXieK0XShLO2g6jF0hHUKl
	 DnDerGaq6Hw2D3zgNYFxNap10JH83pobGW9LETxMHKGSVXvD7fy4jep1JiKBMHNWTPNr6
	 RRQFhLHfhfm/WxHbAZTzF1RDWTGw/3A2Ma2EILzZQr3KPOB1m+k5j3pfRN/ZxLMdqbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796658415;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R8sfGFedbL3MrDDFxAggq7bqs1q8RSg5uS+mdTUOhW0=;
	b=iSMMmXFkLZO/ndhZM8d9eHWXzaG9rzUQpFCpLyG/1NuuoQifejFznZZ/UnnH6zlfNTJK
	 LCRvlDNCeIlJ/OGQrVIXBVZGcH2Zv6V0boFcN/zyjM+TDSQU5UcQ/Im13pydazzWjLobd
	 58R5X1VA0U4Q9ZhxLtyfavetBC50sBsZvf0F8KsvHRlpLhHKdQAHxL73OddUdelX1ePS7
	 uq81z+Um8iI631p5h0L8RuQQuS1q10Jwg12XiYk5UETfvi1bd59jPRFwaWCVovtcI7m7Z
	 7Gc4v1rYDghHxlsbXrZ8Bzy0l1GOkChFgmUqXhJY7ao5zYypLB9tzQBC3nYYRrmYibg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8780A1F00A07;
	Mon,  7 Dec 2026 15:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658415;
	bh=R8sfGFedbL3MrDDFxAggq7bqs1q8RSg5uS+mdTUOhW0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U3dD9jxsKLxC3aeg/ooDy2zZwPKucEKJv/K/fCvxTbwBZnGyB+8zRIXwq3d7UPLyY
	 0xtuHmSIEwnWXX4EPp+AmJy3pi+oQmNyVoUnQV+pC62Ol3QmlqZuobapEcjem9mQh2
	 UmK/BCmjtI3onAlEiJNLQLMRjt3J+bFNO4qde/neKxese1uMkKGfPHm6BxZnDVx2iP
	 zt9fiDSmh8AjydiknrDzG95e2SbEKLZ8k1XWl0qh84sXL6q6kQxgBcEBkJOi5D73dE
	 zAFGUNxEL5pB1Hig/+syZExoX/FhcltL8kGDHJ17qBXrvhViarkAGOCJhNbPRuh4wr
	 f6FJJMxQXJBkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBDBF50DBA;
	Mon,  7 Dec 2026 15:46:53 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:46:53 +0000
Subject: [PATCH] i2c: sh_mobile: Disable runtime PM on probe failure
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
Message-Id: <20261207-sh-mobile-i2c-v1-1-3095369181f3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOzUFmsC/yXMyw5AMBCF4VeRWWvSVqJ4FbHQGoy4pYNIxLsrl
 l9Ozn8BoydkKKILPB7EtMwBKo7A9fXcoaAmGLTUqdLSCO7FtFgaw6CdUCZPGpNJxNxA+KweWzq
 /Xln95t0O6LY3Avf9AE1RQ/RxAAAA
X-Change-ID: 20261207-sh-mobile-i2c-1793d780ee97
To: wsa+renesas@sang-engineering.com, andi.shyti@kernel.org
Cc: linux-i2c@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796658412; l=1609;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=MM4L9/0TkmYf/Fy6a9LuhRbwyMxV6S/qwjsVgKzCrzQ=;
 b=8lOv4K+ClsBq1/97b0QKyOoME59BgJsJYOlPBadUM2Hi5J5qjdX6e9JC7HgwEuL1h5OT7GGm5
 Y6Bu+mMxdNdB7U8wdITwYbFNjAMxw83ZBzPRzieFt26Md+u45CTrLMY
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sh_mobile_i2c_probe() calls pm_runtime_enable() before the hardware
setup and before i2c_add_numbered_adapter(). Both can fail, for example
the setup returns -EINVAL when the timing can't be met. These error paths
return without pm_runtime_disable(). This leaves runtime PM enabled
after the failed probe. If the device is probed again,
pm_runtime_enable() warns that it is unbalanced.

Call pm_runtime_disable() on both error paths, as remove() does.

Found with a static analysis tool and checked by hand.

Fixes: f1a3b994f9df ("i2c: Runtime PM for SuperH Mobile I2C")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/i2c/busses/i2c-sh_mobile.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce..c34c969c2fee 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -911,8 +911,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -939,6 +941,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 




