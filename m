Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662348;
	b=mUmIIGuJRosdUbmDnDC8LZnYYOM/gwc99XnTjr2kcbhqOw2HVVu03oyWfFCSpZWtUGNb
	 KQ/9J11BDCzVqxjax+QgYgKMEh515ecB6BuetShJSc/p7n68BVAwZsb29DL9Vc9OV5NPY
	 OrtzBoYe/o4fYt2Gm2NCYkQ8FNa9kC+g2PmrZFEytKqf19a4rV/JwdYZh42SPkAfRDaXH
	 /i+v2xaISTheACFhZsEZ1UdUd3mEkoAATOuSgJDe7l3VAhCTKmyBQ7fcy44cBdm+Cfmhn
	 YElD9/rnf3otHcOeAQJVms770KusRNwf6oePnrLOALPVM+q5dxMDRpRKI7r/elbFV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662348;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Dy2VYDzoRkKbm1vz4UiXP+HztkvxReubMR95SmgAJ5A=;
	b=NK0q+icV0DDR9Z6gFRTcs8LxQ8XmAWGm2YRD1KcGVxE+jIhnb6S7jCfBYsnFNqoyd5ml
	 MCTLx6S4xwKDAFAAsLoqWu5Fx3Sarg5NJy6W60b02Z9GnlYitUCPjoaLuZ0ScGVc1QKEW
	 tx01MbJmpq438mXbcOG5lBl32lAxNop+DoBkjgtyhPzlsmpPDMW3uJ+xwgyYKgIP+2bLy
	 MESx/UO7SncJXunK2d4sV6WwvKCkr4ICkFYBJ0bRB4VKq6ngp9khP8T9VNC2O2ZAaPP6u
	 Ov53qsjiD+qnizraMbF55FjltWBvPNcb0J978RulP5IU4m55AVjlxVCQwyvuJEzCpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YrmgA3EZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8576606A333
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8576606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YrmgA3EZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7D3C2C08C89;
	Mon,  7 Dec 2026 16:52:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3AF7F60435;
	Mon,  7 Dec 2026 16:52:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BE2E111EA15EE;
	Mon, 07 Dec 2026 17:52:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662345; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Dy2VYDzoRkKbm1vz4UiXP+HztkvxReubMR95SmgAJ5A=;
	b=YrmgA3EZzQ15OcG5ZadqFxIph8PEG+wqhDFhUiyyOV93+eSyV9rIqZu/gBiojBm8NEkKsX
	8K03gBEIAfFr2e048TBoIz981Xu4Er8tc65hh73x9az90vd0tsGo0vHj1HhJiBmEEIHkNf
	m8ipzmDvgL5BVDalC8s01xcK/tnwOgnaVXv1DhM+mw+aeQBSXCEfW7xKppDRMWnWRSv1fT
	aPw5/drvNybgKcs7mF1AfBrqoh3Y0fSQyL75GRU1annK0RWM1woeXwXKuu4b+twdiqwVqR
	nbbM4e+5oOoq8k1Jhw7nyTt8asrLhhYetUSb7+6+c3CnGV43Czc2qeiQyQgmlg==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:51:59 +0100
Subject: [PATCH v9 02/11] i2c: cgbc: Propagate hardware errors when polling
 read status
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-2-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Lee Jones <lee@kernel.org>

In cgbc_i2c_xfer_msg(), read_poll_timeout() uses the same ret variable
to store the polled return value of cgbc_i2c_get_status() and the
timeout result of the macro itself.  When cgbc_i2c_get_status() returns
a negative error code (such as -EIO on an I2C NACK), the loop condition
ret != CGBC_I2C_STAT_BUSY evaluates to true and read_poll_timeout()
overwrites ret with 0.  The driver then issues CGBC_I2C_CMD_DATA, which
completes with CGBC_STATUS_CMD_READY without populating msg->buf,
leaving uninitialised heap memory in the caller's read buffer.

Store the polled status in a separate variable, verify that it equals
CGBC_I2C_STAT_DAT, and check that CGBC_I2C_CMD_DATA returns the expected
number of bytes.

Fixes: 6894f640b8f3 ("i2c: Congatec Board Controller i2c bus driver")
Closes: https://sashiko.dev/#/bug/linux-66cbf4b1-a219-4012-969d-236417bf419a
Cc: stable@vger.kernel.org
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Tested-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/i2c/busses/i2c-cgbc.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
index 164be9b99eb3..dfdb9ffc6447 100644
--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -205,9 +205,9 @@ static int cgbc_i2c_xfer_msg(struct i2c_adapter *adap)
 	struct cgbc_device_data *cgbc = i2c->cgbc;
 	struct i2c_msg *msg = i2c->msg;
 	u8 cmd[CGBC_I2C_CMD_SIZE];
-	int ret, max_len, len, i;
+	int ret, status, max_len, len, i;
 	unsigned int cmd_len;
-	u8 cmd_data;
+	u8 cmd_data, data_len;
 
 	struct cgbc_i2c_transfer xfer = {
 		.bus_id = algo_data->bus_id,
@@ -266,17 +266,32 @@ static int cgbc_i2c_xfer_msg(struct i2c_adapter *adap)
 		if (ret)
 			goto err;
 
-		ret = read_poll_timeout(cgbc_i2c_get_status, ret,
-					ret != CGBC_I2C_STAT_BUSY, 0,
+		ret = read_poll_timeout(cgbc_i2c_get_status, status,
+					status != CGBC_I2C_STAT_BUSY, 0,
 					2 * algo_data->read_maxtime_us, false, adap);
-		if (ret < 0)
+		if (ret)
+			goto err;
+
+		if (status < 0) {
+			ret = status;
 			goto err;
+		}
+
+		if (status != CGBC_I2C_STAT_DAT) {
+			ret = -EIO;
+			goto err;
+		}
 
 		cmd_data = CGBC_I2C_CMD_DATA | algo_data->bus_id;
 		ret = cgbc_command(cgbc, &cmd_data, sizeof(cmd_data),
-				   msg->buf + i2c->pos, len, NULL);
+				   msg->buf + i2c->pos, len, &data_len);
 		if (ret)
 			goto err;
+
+		if (data_len != len) {
+			ret = -EIO;
+			goto err;
+		}
 	}
 
 	if (len == (msg->len - i2c->pos)) {

-- 
2.53.0

