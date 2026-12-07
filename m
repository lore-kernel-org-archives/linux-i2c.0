Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662352;
	b=zAhefNhDxuip7wb1u4mFfkbit3h4vWc1PXLH5m6w8IFdNfsFB6PkVIo+IOWtVtSmXDrv
	 L04yE/OVHtD8BgWyCBv1zajLf5IiaQLSDt52g8w3dQW3tCndKfTexBBbDDbSIjxbzEj5J
	 CdgAG+nPfUjtJGvoOeUznePYKr6gT8e6DVB7bCSzIuNu71RS6hUqcIUCdjySKE0hvOvTe
	 AFGtyHYiy1B0Qywoa9DRFRpXSDpvM13p2GvGx2gZqXU1h7UDEFy9tZImDJhPalUzxr42V
	 QUutVQGINc8g/xF72XM3YKRScOkWpTI1LIp6+Q0P8mBz8gsoOLyu4/zhhxv7AoyP7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662352;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3a2Dy4R0YxHlHna1QdxY0fUiUd7J6o4DXdI5zSGPs3U=;
	b=itJiTX6WqB6G+hMxly280c2m5CMUcAVynmKlK8nZdy1gYTNLUIhGHvTFd7Nk6YR3eK/N
	 7F6IrQPxeoagzFmnlUFqOx2ne5em+yS/KeR4u1+/srW/hBhrV+0kWuqVWShDBf/d2eQ1o
	 8Vc6zZc8+K6MqEY+GjMmDWCGalcKtMBMfqpaOsieS0P3qcVT94S6lwVDYf7UlQ98pHw01
	 ZgWjXGe0ruAZ7yzY8ujkIe7PiqlT5/+4JrR84ox87pp0itpixVXsrIDaSMf6qx889BHzY
	 wIqpQjJMyoVLw/Sk7twP2txiYL1lkMj/Qt+ZtMtei7kYe/cnrfXWU3l70RCl04ZVg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WFZq74PQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E85606A689
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E85606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WFZq74PQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A8F501A19C1;
	Mon,  7 Dec 2026 16:52:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F44F60435;
	Mon,  7 Dec 2026 16:52:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206C611EA15EE;
	Mon, 07 Dec 2026 17:52:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662349; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3a2Dy4R0YxHlHna1QdxY0fUiUd7J6o4DXdI5zSGPs3U=;
	b=WFZq74PQarM/yexLM0sLkP1eP+SH+lK6U5m9yzR3pCQWRyg73cxFn9BJ7f+f6B3y6rakIe
	acgKeg/oOiaPnPgIafDlo3AmMCGT0nbiVZD2N5dDAqETYSV+wZgE9aKHEvTFCb/yZ8zZoM
	E2m4VVzvq5tjWU4YZmgdVTgts4DzzlD+qHxn7/17FndeQ90YRbZ7hfKDBgn+IK2mJ7nnkV
	YpGSpRnOXkFgsORZKvxlwcr8zb8VfMZFLoVJ0NnHHJLYks+iZ984CAyhwMTNezcvM80oPG
	Qdzm8KT4RS1lcNrDNqsOCJhnR3G41LVqlzqOk6PA+kO/h1CRlNdrW3tdsxFasA==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:03 +0100
Subject: [PATCH v9 06/11] mfd: cgbc: Use PLATFORM_DEVID_AUTO for child
 device registration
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-6-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Since parameters are now passed to the i2c-cgbc driver via platform
data, the I2C driver no longer depends on the platform device ID to probe
the correct I2C buses. Drop the hardcoded cell ID in favor of
PLATFORM_DEVID_AUTO.

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index be5893889d0d..1b45a1e41b03 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -71,13 +71,11 @@ static const struct mfd_cell cgbc_devs[] = {
 	MFD_CELL_NAME("cgbc-hwmon"),
 	{
 		.name = "cgbc-i2c",
-		.id = 1,
 		.platform_data = &cgbc_i2c_i2c0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_i2c0_pdata),
 	},
 	{
 		.name = "cgbc-i2c",
-		.id = 2,
 		.platform_data = &cgbc_i2c_ddc0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_ddc0_pdata),
 	},
@@ -350,8 +348,8 @@ static int cgbc_init_device(struct cgbc_device_data *cgbc)
 	if (ret)
 		goto release_session;
 
-	ret = mfd_add_devices(cgbc->dev, -1, cgbc_devs, ARRAY_SIZE(cgbc_devs),
-			      NULL, 0, NULL);
+	ret = mfd_add_devices(cgbc->dev, PLATFORM_DEVID_AUTO, cgbc_devs,
+			      ARRAY_SIZE(cgbc_devs), NULL, 0, NULL);
 	if (ret)
 		goto release_session;
 

-- 
2.53.0

