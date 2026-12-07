Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662354;
	b=29vwjHXXcPBHSGNcMJf9lOiB+GY8rkSfbNXpl/+NwULJECiHJH6/B/IAp0YxY1y9x8JX
	 wuNxGS2aGAKCESj1mXBJlKuBUdSOm4y00vZT0QS9VQOBbhdxa3mZ1V0yL568w80yOSaVT
	 3kiJHoQOd+ZLz2wdsGZz3Rf0t6rRzOofG7myQOoXzSQgpIJilPSJXKeqh5V8dCl0k1AV8
	 ot6DVb/kaJlwzmcEXj0GM9rQhUMF3d6bbMey/VnPKemjkhoQTLaXzpOd123cY7d9dC4+5
	 w/u5nPbpg26lu4l3ECX3SBPxl1251R1SvkZvSCMMpUf0VTedd6Udk/mxE+09UNpnWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662354;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=OEgtnTM67v2FG/sg3dH8rt4/s9EumA7O1bafGS+C00w=;
	b=SQR77nOdXaXv8YNRw/TKaMA94mBwrs3KNxzc5EYb33d4/NmE9H08PBxSqqxFjLm5x2E3
	 BAvM0Mtm3KYC8I1KPuoMbU4jiWEO1Qd9wwF7FEVBrGQ9yq8cGEB7niFVVxkrejQcpwNZH
	 3CM4LnR7XLE9iV/JlXyRs6o9OLBQuDgUw5PE8DCbEQNYFrugADhsdXP+zFapcD4DOe3Rq
	 Ufo5945cfHgA5Lk+T4dA8N16sp8jjGKhNuHHjvrtXGMDKEtdKckPFrbZUL7rH8TqVuNPV
	 3P8msbZ9PfFF4xSVG+L6VjYI1W4FYq1R3AFbYUITP4qhg3XCGnnOpaJtSlRGfZlVwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sP7ZYiCC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF5C60A2626;
	Mon,  7 Dec 2026 16:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF5C60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sP7ZYiCC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12DB3C08C87;
	Mon,  7 Dec 2026 16:52:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CC54F60435;
	Mon,  7 Dec 2026 16:52:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 229B911EA15F1;
	Mon, 07 Dec 2026 17:52:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662352; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OEgtnTM67v2FG/sg3dH8rt4/s9EumA7O1bafGS+C00w=;
	b=sP7ZYiCCRQj1AFyMBP8Bb7aT06Oif0zNoI7J/fRh+5CZCL7vUNMjIFsCloHdyIpyc+bJnW
	nN3MvSHrhvgS26Q3KmSOd6zvSaOkljgRhKyevBf53g+fU4XAIpMju/6i6tLjWu4CVenKdd
	0Uq8Dyrq7jWyYyEsSSyLPvdTeI5xUZPl8WR0stNkhznTnn2HJltI0WdK8RSbfz3dV3RvFC
	egQNoXwprVNdXkZ3Z6zCfDzzHZfLaWgHf/EnX7vnHsJl0jUkLlSYZH4ASm3s+bViS6Uj+C
	FEujkMGddgsQLV/HtgwHuCTBuxIfsNWTcuj5uljpnFcqykKGWJQ2OhG0gRNPlg==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:05 +0100
Subject: [PATCH v9 08/11] mfd: cgbc: Add virtual I2C bus support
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-8-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Internally the Board Controller has a virtual I2C bus with some virtual
storage devices (EEPROM and RAM). So add a new I2C cell for this I2C
virtual bus.

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index 1b45a1e41b03..ad2207aef697 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -65,6 +65,12 @@ static const struct cgbc_i2c_platform_data cgbc_i2c_ddc0_pdata = {
 	.cgbc_bus_id = 4,
 };
 
+static const struct cgbc_i2c_platform_data cgbc_i2c_i2cv_pdata = {
+	.name  = "cgbc-i2cv",
+	.cgbc_bus_id = 3,
+	.fixed_freq = true,
+};
+
 static const struct mfd_cell cgbc_devs[] = {
 	MFD_CELL_NAME("cgbc-backlight"),
 	MFD_CELL_NAME("cgbc-gpio"),
@@ -79,6 +85,11 @@ static const struct mfd_cell cgbc_devs[] = {
 		.platform_data = &cgbc_i2c_ddc0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_ddc0_pdata),
 	},
+	{
+		.name = "cgbc-i2c",
+		.platform_data = &cgbc_i2c_i2cv_pdata,
+		.pdata_size = sizeof(cgbc_i2c_i2cv_pdata),
+	},
 	MFD_CELL_NAME("cgbc-wdt"),
 };
 

-- 
2.53.0

