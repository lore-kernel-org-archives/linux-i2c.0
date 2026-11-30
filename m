Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048903;
	b=JPl9KWykukyg3oaYn9/k9z1dMwSMUXr9j9/seSsYzB7SwA3zG0fi6O2KVXZngw16/jt5
	 NKXM/IqFFNO2S9DZF+IpWyUwWvC4Lsu8cXFU3+O/4RP18CI9KdUHZmJms+U3HgYxkNfck
	 WqGA18QtpAeyLnVxbI/6V/FyiVa4xK6S9dwo5W+/uvaRuUsVMLs4y9/8KonX3ffePXUS4
	 DZKPiZjk6Vm/wvf3tCMyDL5z4KPVCLeb+4h9yaJXmNHO2IJrSecnwsOjpopc9MpMtMJZB
	 cG1sk8shDPmGKInHULwQN0o1QWjZSqbpidsdZ8E3+RgYGH5ULd7OQPtvvHG7+GtegZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048903;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IiYxbhfaOx0Q++iKRYbtpp1SJX5K+HM2T6/FfN15lU8=;
	b=Ku/x0/BZ1T1kbzWfgOhBeJnqL3dNDy+S4HunVwQwSVVy0QIqc36O8Ju9pBjW7xc2ZYa5
	 mwWKRo2dmEgviMo6DlKAksPYhNVU6BVOAdbrUqLY/sYyZC9YfQEViiBPf7ecf3I1GvYjV
	 tFEcZkx4faid2u8J2GbiCo8BIAibTgZuJqVpVLbHPlcYib1N53b6DHJcaXE3EmQXP0PO8
	 5PnR38JG/rF1dmDHJ8HUZ9RPnb1RAPtJpTtkuAuWRziYToJan6FCm+ALyiR8nD7wGw2zW
	 IX/bl608vXU6zr6mUuJsejHQrmYecPWlODVSsPvqRTxYo9oKzNIhXFPmlE78yN7pYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwU69yvV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A4D606A338;
	Mon, 30 Nov 2026 14:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A4D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwU69yvV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 81346C2B9D2;
	Mon, 30 Nov 2026 14:28:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 668236007C;
	Mon, 30 Nov 2026 14:28:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 184E811EA02C9;
	Mon, 30 Nov 2026 15:28:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048899; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IiYxbhfaOx0Q++iKRYbtpp1SJX5K+HM2T6/FfN15lU8=;
	b=CwU69yvVuL6bR90MY6rQ8usY6aaimBnLXCxOsmJtP6Tt8v/oebdwQQ6uKkJvLtmTkKRR2Q
	zoMyWhULObCCFJvXW2tObk1owUf2V24bPw1k5vIrRMjGnA1/hPin+4hCNyA66j7ju3Q3kS
	c+kKj5DujPq2J1UrvXyeYxbT5jiJjshr/y3QjZxdiQpph+ihm3DYMHNjKynXhLK/WiKgsf
	fWrW4oAOuYgqLbUpDiNP61TtwGGx+9xKAIJrJUM669VXFQp/DetG64t+Op6esnTNzCSob1
	bGFhOC8QixB/IjsFrHjLHZHFFpJEPtHEoxY/lyQjm3fHUcho3iNBHPz9XoMcLA==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:09 +0100
Subject: [PATCH v8 01/11] mfd: cgbc: Fix use of negative error code as
 valid session handle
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-1-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The cgbc_session_command() return value was directly cast to u8 and used
as session handle without error checking. Casting a negative error to u8
produces a valid-looking session handle. So check if return value is
positive before to cast and use it.

Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260713-cgbc-core-fix-cgbc-remove-v1-1-79274ad62b3a%40bootlin.com?part=1
Fixes: 6f1067cfbee7 ("mfd: Add Congatec Board Controller driver")
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index 8a63923d1912..1d5c99a38e85 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -103,7 +103,12 @@ static int cgbc_session_request(struct cgbc_device_data *cgbc)
 	if (ret)
 		return dev_err_probe(cgbc->dev, ret, "device not found or not ready\n");
 
-	cgbc->session = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	ret = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	if (ret < 0)
+		return dev_err_probe(cgbc->dev, ret,
+				     "failed to start a session with the Board Controller\n");
+
+	cgbc->session = ret;
 
 	/* The Board Controller sent us a wrong session handle, we cannot communicate with it */
 	if (cgbc->session < CGBC_SESSION_VALID_MIN || cgbc->session > CGBC_SESSION_VALID_MAX)

-- 
2.53.0

