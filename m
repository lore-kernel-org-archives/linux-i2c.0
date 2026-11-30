Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048905;
	b=NT1fHA3BIOGHGFHagYCXMlREEKGi99U7aOQ77JL6tmbbrKR7dRlz9dwDU8Invwv2SZqd
	 3DSP8QaETpOuxtAvc+JcAX4h50Wk2XQqmzblfQWpxQuLChyElGLhoU0r2I0UGaXmPpj9a
	 NNFCUp5pLCTfpEkOdN9aM9l5TlYYhhx2ng36DLkr2SM/1RQqaikBpw9uF0GubGG51J3oN
	 Ck7xo5QSGkqUhB/N6VrBwZAcSlUXhKhDweaYm8vNBsEO5dlHwGdONG7H7L2FO50bRF8IV
	 UkOUt6jFC8pqrQHkv3blMC4aYwJB78t8X0SQIocUdBH+GdZM6UXJdpd1Lc290hJSXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048905;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=EJR7J1CZJ5ZdTQ3WSjzDkDWcTklTgEYqKCdnqEtezlgFREEOZnrAbP5p+MUf9Q40FxrJ
	 qYW3WPL+tMsFZ2FUgZZbwRR0OcwjScMjOXnFjnDZHifKpe0WS1/3U3Lfd2W/gXDAjE2d7
	 54UKf9ooLCdSqxUOTAUCt4aj74+lORLL3s/w6hG4CF0loe4NBmdEC6wmpzuF+ApMcAR+/
	 /ETUmRF3tRjo3mgGmQZVwepc7jZEYGD/qNmVyTkXAOMeLJx+cji08jIfofXDTN+BA7Dj3
	 n66J31mMl+qxJeIdzjT1qsc1PBJhyxyBkgkV7ShYxmitMa/4lDQEBJ8kkkCPcM96PcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOvMn4td;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC01606A32F
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 14:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOvMn4td
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9B1374E4181A
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 14:28:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FB2F6007C;
	Mon, 30 Nov 2026 14:28:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8167C11EA03F7;
	Mon, 30 Nov 2026 15:28:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=wOvMn4tdt4MnNWzgNV8h3TIqGmOItOE6voMSrU//KVRNI7806dP/HAxsKg31RmvY6fprpp
	o2itgd/BzLRBHYgcFCssOz+vynP2YZwzAdSDZMg3gdYJTkuS42naUDWSeO+FxASMqmihpo
	sFtrcusH+71VBtUFGBu97OlX1xZk7ImAnkd467+2Rub1tRdysdSMlx+UGupU9/ijwxQ1YL
	/3lmpaol/ygdkSmaWzQvJdRIanYU4VqR7LyYTuXABcxpn2a1ibhZQD4kUqER4JUIIj1DYs
	IYiDTChwBv3tPAptzPiT31vQ0sfpWZrbAvMf7cqjDZuODdQubeEak+oNTJ4g+A==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:11 +0100
Subject: [PATCH v8 03/11] i2c: cgbc: Use real I2C bus names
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-3-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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

