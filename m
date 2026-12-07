Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662350;
	b=sZGt+5tudCslfOUbJ2gMeGSVB/wEtvv1eYPI5dLejt34MRGeoC1Og1oydbEC/dkqkZLw
	 2XyKdNAX5AqTzaKwFr6tG11iyiz9b/u3AyOOKFfi+Vm+V92DcTNuMVyU4EPGz26ubTcgm
	 y4Ss6oC+uQEyRTx9fiFPzIxLfcpHDam2j9upAg/jwaOaKysO/Bbc+rG/o2tQh5Yl60I/4
	 K1mIbehXMTctLZtmjWT786AJ51+6Zbd6rPG2WX32xrLqWLNiRVLTdfHqkVs1maLp+4Xsm
	 r2o0BilRtaZj/u1nbRZ6gvMhsFcpgyjYZPIxQmkFaQAQRTpApDBQm6eAdJfQc4+XVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662350;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=ry8DW+7lMMgLWyBtqWOd+FP6yG4Pbh9Z7O+EhknOPqI1eU4XvlCMUc4SN0TVQ2c1y3E4
	 FyAdSBJxwC2i7xLjciCxSes3dfzD58SlOZc06YNjxrIkYW7aP87Hd3I97p5YH10Otn/Aa
	 xHDbWA9ePXpBy2JLU3rjY7KML2rTwDpxJp7fUWa/xRFVN+mIR9bct/0YIvYhQfdyLGQL4
	 B6TMnqbBbi7JDd5H4GrUuJZZ39K7LnoY/hJ5m1mO8WZQOMRQrQt4g02QgQwf3upAIlE06
	 zuvtDsRSqArxTkyVEKDvCWsyOvCGNTp/NBor89gxITqR/4TxSKQoalWn+/GsGJ+wm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cwD9lzHH;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B7E606A683;
	Mon,  7 Dec 2026 16:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B7E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cwD9lzHH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 85F844E418F6;
	Mon,  7 Dec 2026 16:52:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5358860435;
	Mon,  7 Dec 2026 16:52:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7D1411EA15F1;
	Mon, 07 Dec 2026 17:52:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=cwD9lzHHgrtnMbi+O+IUlf5X3+yKJn3DyaPBJI7ELKJuYn4Y4zDrCRnATVKGwjNodMH/t7
	ZyfZsT2cswlOXzuFrG2u5O3Zzs1KWlE2b3U/WttGC1qeEZ/h+mq2XkjAlkKziBhK06bYqI
	Fq+seZg62SMmSRCBRgFd12wn17aZ4e7PEybcI+0ZxnVuYeOu9gryifc0VjXeCI6s7MlryX
	gOTXbqR5gYY6AemgfnIwGw2D5+iKSceIA3lH0YsIZmoR1mGQ1A8ewxde8pYQTXZBsoRcJi
	/F25sJbTBpiyGuFfmWuLD4toLbFQ974J4zzn+1bhjjnvawEaboFssElF+df7Vw==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:00 +0100
Subject: [PATCH v9 03/11] i2c: cgbc: Use real I2C bus names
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-3-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The adapter names described the expected purpose of the buses ("General
Purpose I2C adapter", "Power Management I2C adapter") on conga-sa7 board
rather than their actual names on the Board Controller.

Rename them to the real bus names "cgbc-i2c0" and "cgbc-ddc0", matching
the naming used by Congatec.

Acked-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/i2c/busses/i2c-cgbc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
index dfdb9ffc6447..baf02bfe090c 100644
--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -358,7 +358,7 @@ static struct i2c_algo_cgbc_data cgbc_i2c_algo_data[] = {
 static const struct i2c_adapter cgbc_i2c_adapter[] = {
 	{
 		.owner		= THIS_MODULE,
-		.name		= "Congatec General Purpose I2C adapter",
+		.name		= "cgbc-i2c0",
 		.class		= I2C_CLASS_DEPRECATED,
 		.algo		= &cgbc_i2c_algorithm,
 		.algo_data	= &cgbc_i2c_algo_data[0],
@@ -366,7 +366,7 @@ static const struct i2c_adapter cgbc_i2c_adapter[] = {
 	},
 	{
 		.owner		= THIS_MODULE,
-		.name		= "Congatec Power Management I2C adapter",
+		.name		= "cgbc-ddc0",
 		.class		= I2C_CLASS_DEPRECATED,
 		.algo		= &cgbc_i2c_algorithm,
 		.algo_data	= &cgbc_i2c_algo_data[1],

-- 
2.53.0

