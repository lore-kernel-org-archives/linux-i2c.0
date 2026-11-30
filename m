Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048915;
	b=M/W+KkyLVf8U1FsNgiDGRaLIwCIRbScFpK4pVzVw9XbojxNn5i3KD7arYYs06PitKvm9
	 PkqPOgGsljBSUBvnwZNLixYYCNiTX8eOYn5Uufv7RBMEE7+JXl7fP0l+gwzYU3KeoVsCu
	 zIJ0NtAPI4z4KeuphgUyDDbY2SknGuAK6+T+5pybfPhHZR+gD2q9M9j728gtEGzg5Mb7N
	 VwQLhuzJTOw4zxao4qQuVoBhgIonC7ZhYGBcPusrGg59BshfCspibuUUOiaMxRF8qxqbt
	 PJ1t5KYMkRQ/4FVHkZzghjHqE0XgdNFCZ4Svl9kWiJ8552SK5K0pFyY+24GOYmXx9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048915;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SMGbKVNWVH94KZte8MWYqEeAj1Jaiz///jEzY3LU7Gw=;
	b=yFFXRcbTcX4Q+lg3DLPguHkWhahBo1J3h6DaC0rscFFKIBBswFbd7QCSfqf6RcBuuspn
	 byjBJj27HQuJ65u9P5B6poZaR5hQ9EnlSnQ6vI83YAuMoNLj5FpKSxyi9VryID9t7rOix
	 l/aWhZFGT/7qLKEb4kytLnXXDJfdIvXi3GlmYZQQaMxAN/3zVyIDZXfi4M4ZIkgsXo9je
	 A6/vgj8/v7H3lmiOjndxf1E97AS3Apq75GqbnXDgDaQSPnZ3/rH/6dGlZvjiW9bXmyium
	 FMkCs85pYajOVXBEgZPoAMRwHV5+D6UOgzYvbveWx1sZk3VmnXPz/IddorHX9yJ+Hrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UzRNyhsJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC703606A6A5
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 14:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC703606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UzRNyhsJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9B6591A1893;
	Mon, 30 Nov 2026 14:28:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7067C6007C;
	Mon, 30 Nov 2026 14:28:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6691B11EA057F;
	Mon, 30 Nov 2026 15:28:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048912; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SMGbKVNWVH94KZte8MWYqEeAj1Jaiz///jEzY3LU7Gw=;
	b=UzRNyhsJCk8ZTOe4PhJDD2lj+mDjKC21mLs5pa2okCF/t3ZbgQ2rZHcKdb8rutOSLPqlhD
	GjtLbIef6Y/rmksyDVLBoDQtM9gpf9xyJNfOP/HF63E/vEQ2BtQMl05CUKnTkHvPRy5Q6e
	gtJdWabBNkAWD9X2RWybTtqM4Jodv8OhQjpr7Fi8NKWlWJIdLMI1yaKyYeDC67xfA+IdVp
	iKYHHqkTjidsXLPCIgaRgFG87AZX5P7nPk4kGFEUbJUTM9Dfo1gjHlJc/WaRW4jVBjwhrO
	BHzdCyJtkF1RS9x+L82WFT56eF0yLhWCTmPZrlyjLXq/hZPP5vLjWZ0wz8vPGw==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:18 +0100
Subject: [PATCH v8 10/11] i2c: cgbc: Register known I2C devices on the bus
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-10-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Register any I2C devices defined for the bus at probe time.

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/i2c/busses/i2c-cgbc.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
index 5b39778cc11d..c936b650a2d7 100644
--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -363,7 +363,8 @@ static int cgbc_i2c_probe(struct platform_device *pdev)
 	struct cgbc_device_data *cgbc = dev_get_drvdata(dev->parent);
 	struct cgbc_i2c_platform_data *pdata;
 	struct cgbc_i2c_data *i2c;
-	int ret;
+	struct i2c_client *client;
+	int ret, i;
 
 	i2c = devm_kzalloc_obj(dev, *i2c);
 	if (!i2c)
@@ -392,7 +393,20 @@ static int cgbc_i2c_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(i2c->dev, ret, "Failed to get I2C bus frequency");
 
-	return i2c_add_numbered_adapter(&i2c->adap);
+	ret = i2c_add_numbered_adapter(&i2c->adap);
+	if (ret)
+		return ret;
+
+	/* Add known devices to the bus */
+	for (i = 0; i < pdata->nb_devices; i++) {
+		client = i2c_new_client_device(&i2c->adap, pdata->devices + i);
+		if (IS_ERR(client)) {
+			i2c_del_adapter(&i2c->adap);
+			return PTR_ERR(client);
+		}
+	}
+
+	return 0;
 }
 
 static void cgbc_i2c_remove(struct platform_device *pdev)

-- 
2.53.0

