Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048912;
	b=UGjS5nN99guPq7QNEIgIjoQnm0zG6flFjW0zROOE0MbsJgXhSUcIIPaXlCRSFkCH2ybe
	 F/u8GGt7HdAxeAplHDwtzSz1YGw3kdILPJO6FMTIYIqlYLtpxIQuU0cb16gxU3lj8u1Tf
	 mMJziY+06urYFR5Rwwp4SYwaoMI6ARtHTOKYNVxCfKwcJSHPSRmp+JwzIaumOfdMLR9I/
	 twE2gxgFVg9nYXEeMiEVD6A7hlcT8NxNmwed4QdaX43bMFUdoEiI6lv90dT4h3ZAkFCRB
	 gYtdSNBeJjNEwS0Ohu6YuJzv2U5O3ZLmIWKI7t1liA6EWflDxiUswOQUti3ksM31I4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048912;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=cqykWOtScnn2p0ZVOutyoQbXZ/i7/ANOa2dg8wfH+fw=;
	b=LwA9vWpGYIBSAgSyJwIOFe5/V5vzLcsKVe+AHj1SMk1YB1fph5Dbn/18mAes7A7ZfKyh
	 XHofkqMdmfnl8x7a6xgbaCMwRsHJAT/SgkKXvLdjpb6iNs7aYlOdZgwpQ7q8NRJoVhI+K
	 MpYwSdvkONpmth4h4TjrOUgjAXV/sIBsULZlKld5eVRdcljHWSzLEU9Kyl9UNWTyCNwf/
	 CcIEJz4wgmORFBNMpc9OuMBXBDBImTNmdO2VTkOTRWWRysvIGK+arKyMjV/paoh0Yxk7Y
	 yOoMQJJbDNyaWZiBYlrjlvUlbttFqJKStFOrIqkQ/G8Fw1yhtl2xpS2WuwpGDD3A3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOn6hZ8q;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F11606A69B;
	Mon, 30 Nov 2026 14:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F11606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOn6hZ8q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B088B1A188F;
	Mon, 30 Nov 2026 14:28:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 861B56007C;
	Mon, 30 Nov 2026 14:28:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 80ED811EA0567;
	Mon, 30 Nov 2026 15:28:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=cqykWOtScnn2p0ZVOutyoQbXZ/i7/ANOa2dg8wfH+fw=;
	b=wOn6hZ8qqpo02rt4fax2LRPIxyI9sMcoP6K59qcWBMDKEepkM6KjWNY2r4mOcPZ85W5wEU
	1g4A8frLVx+5NUhksl/y6sEus1MgbSSM1qJK6D/MHtVCW4fYHa0jym3jG7aarpkcBu32V9
	6owEhnK9QO2vrlLoCBgIQ93aYfaj7TbSh9/JJs0MCF6v/3gssKnzw4D7MAJGEAM7lQ79T9
	tO9OcVIXhhhjskDiCccSmZPig8TQplLUF8x7Ol0QGAvmbjVVEU2kcp07GpAV6loCNjTNpA
	tDPj4iE3lI4r4AxJm/WyLkNuQu7JgLrQWg/d3S7yDEItwzEIGWp8Gs09/SNY8Q==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:16 +0100
Subject: [PATCH v8 08/11] mfd: cgbc: Add virtual I2C bus support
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-8-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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
index dbd6a7539d8e..db22674affbd 100644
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

