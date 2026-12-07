Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662357;
	b=IZkVoc/nsyurzGv0DMWyj2wWnmzqbjxYho1kT7oHZk4OTYsOdxsYpSW2y+mMQOPGBmKo
	 Hb8fziYfg8uPrWdz6z8c0AH1vJktuz9DdQHGGShelLIBlk1y/M/T3kG28LaCr5RcTL1FK
	 kZIYrgQNU0OVfjL+0XFUMeDPvhMCZrXUdwqA+SEgz2Utfi/JpAAsM1YxBGjNCTuFHFEH/
	 yWNlvGEUBPyNKsPADRhj4XQS5cx1rwluTZcLM6CRTZYAn9RokOsDrJJiMmS5rW67Kg9fD
	 HQiFqPiY/6g9t1DJeIAma4XfqFwxKDMV8hbC8sdmQZmtOz60S6npNFpnoROkqleyR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662357;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pvb0wSX4vg4xhPnaZi6rbMbPfYCH5DVY3fz85QotWDc=;
	b=29Cd46iIJ3SNsFGMA5dANXAUCO4VNsEi6e78KeBclziLbWLdSSr6XHabqj97tnh+JxeT
	 4QS6YbCIkokJRdUc+yh3mpvKpmlbdyAUnvO+1RMDrBMjY5GNvgsXBO0ahJfPOKZbufpax
	 C+MfaJNhuPLmnVRt9D7QAQSfN4UJL7iYF98fVCulwZuOeWg/vHpF9o3lhUl0tbM98trCS
	 +wrHYOuu5qavUJubzUWCSZSpGOaFOMi3jkAXSvACB+rYdT7i732d0+L1fu4nw+RGas3yI
	 KvnN7RzTTnq6jhqeKfwkzX9NPSsOT9faF3fhmEVen0d+aY0aA5RfVdywFTpOF/frlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="X7Ng/13P";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7A5606A6B2
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7A5606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X7Ng/13P
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 72E694E4189B;
	Mon,  7 Dec 2026 16:52:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3FD7760435;
	Mon,  7 Dec 2026 16:52:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 834AE11EA15FD;
	Mon, 07 Dec 2026 17:52:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662354; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pvb0wSX4vg4xhPnaZi6rbMbPfYCH5DVY3fz85QotWDc=;
	b=X7Ng/13Pt2BjZwIhkOLKk2RPFZIdfnYDN3HT++mxUzi9ZJ2VglmilfmLEx9vHm9hmHsTqG
	Xymjpef696YZwjZPC8g5ZARtrNa+gFGlgt32knGZCryrGm0PWK+6OiVSqCN0GYLyvykXVs
	NN0BynKyxrks6+I19XJcpwRhTLnvJW8QtygmP6Kr4cgJAcvfRGtIn/EDuB8s38rCUvGyRG
	UFixJg9u5GUhuJF6ew33ZuRo8VWNF9QhnpsHjkkkXaUQq31tGOsWhlEqblsDAVCJpY7/oJ
	7As0qll3WQqP58EYfB1snpG4Y4fyRg65qvfq/9j51xOgLE+ZqSqvL+Lb8URHjQ==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:07 +0100
Subject: [PATCH v9 10/11] i2c: cgbc: Register known I2C devices on the bus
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-10-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Register any I2C devices defined for the bus at probe time.

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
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

