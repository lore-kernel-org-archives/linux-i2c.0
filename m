Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036288;
	b=zG7wJQYANTkefzXcHxD7IoJM/DybIaN9Aq0/gtf1WMvs8coV5+NFOEMTa+NwJWZS75DW
	 qmhOXSF/Mp3TI8awqztQUv3dluYngIki1Y02NWOBSeM9UfYnF8t8KGz6oRYXb8MXX0hs9
	 41l3ypFBqjoKuR8nFBdmSvp1y8uHIywKW95acULT4SSOZPuhvN8JAFa9QnxAQaUIBTNLf
	 MFgeTjxUd+DlxGzm3EYdmHOMIbrJNzNgTXQWJHpqlzn3hoWmP24fQgmuktecgIN47ggzv
	 fMMqQLkEg9KTYfgZ3s2k8Sf0zEZZigWGZHS3+xdCcsfR305+GN4u9AAXaLxcs90VwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
	b=jcMvNoFPmxfAwcxps5Ro/39I0cfMLWMlWSsoDWtlsmPWa/+Ogj958oMTddjoXQTdkiXy
	 lDQkoOiJXq0UW5Fmu8IAt2ejI2vPE5sCVKmjnPzx905u/82/ZTaIeGSpPI9yHMIym46gR
	 G3Ol9dVCXHnMiFi9DSB76gSFzxr2TpwWt06H5GWGWwzRpkCA6X5HWGiDGJ1Nj5cVrKHEc
	 59nPkzfbJrKgMVjcVPgcvepNSu4qOyFN6Zd6qW00OUVvvagMVLnJYXgQ0GfDTb7ZQLu8n
	 8VmQYVQDFDY0C9mfXkH0h5tyhRvsJwodDhDRJWAA8+Yn2nsDDUzAsubZ9HHINAM4hFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsjzqAUG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F775606A335
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F775606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsjzqAUG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3edaso840819f8f.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036286; x=1797641086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=qsjzqAUGwH0wIhAp1RulezZIT9QDCdTwB4jDeJFm45Cb6mgFNAQQOk0FuK0r+Hu4I5
         xfQY5TYJe8ljwi7/wDzzfnYZ7vj1zDnotE27Qftg1MRZKCgKBD+OCTiRXy/GgLB1GdQ0
         f2StbHKoLiGoKXXJdcymPQWNZHoS1Mt2OqhjLpBH+y5DvTVVl/7j9kSra9hop3keGad6
         GsHltQepPsM0A4ZhzLX8aYNrwAIFLpNvEXUWyXlBp5/XXtm+5pk7/I+pBN3Xzx6PWk8/
         e5T/q4S9QOz3UY1U3BD+Am0gN33OD0jSJWgvb1fji8rHYYWTU/A+piBokCjf6KgNdIBA
         xzbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036286; x=1797641086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=SSnK3ztqt9TlnmmaTblPLIqRqzHKnZPjxmmuzKk7TDfSHQHpz1SstjunyMZTmZfVGO
         4wcwPF8gp/nV5MHYmqiBlrHZL0QULp274eDc0kssuXWsU9DQXRWATkYx8I/n6tQ4q4Ne
         XHUawsYuCPGFAJT2aFMYwNcsV/oAONozhel4xgQ8w/X/YnWcWK07NIdbtx/PXxD8tlHu
         4B3KVREULy4WaR0/rG2eGbzTvLOixJP0pwz2VJL1ZBDNSOb2p9X7k4jtqoOpSDf5ucMq
         +3y2TfvjDBxgg/TP+5Vw4HEkz2SeIbM3dV/EkQlZnwCjt+xC+FcT+tCmY44fXuNI0hRV
         5BPA==
X-Forwarded-Encrypted: i=1; AL+hErHegrgEipMO2zXG99SWD4puWWf7UsNHNLciVaA3bf1ZgOTcaV7Ow8kW1qHcifRFNIUBGTulnr1mNKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvwv4+aHX0ID/4cuP/A26srNMPF9ufcwUxrbhEhBmoK+Dj9beO
	sT8wiaoWRyxBTqDLVHQeHLTfWQJaC0ckorwsHXqFOoN6aCIq+LUAC70=
X-Gm-Gg: AZFdTZcVwmOveEKWxVAqeLXEa8ew1qNdZGM8iTbWTwnwFlzGehuZ/k8o//q24QKhCeH
	TwMXwb5bPEyBbAWiZ2FN53a+OVqgoUyovSVHeBfVD8/11Ptms8SyV6GMvSwQKZoB4Kote1RRMZ8
	mVQeVVsRPwmjWPiCxe5icI4ijwgq/Zm0+u9dP01QjiaUyGuxpPw4vqMc2bkHJcqlozFaP16AVQC
	jRk9Jr5pd2u0/JwurmTA6lTXLtNxp8gEEOgI7yV1dAoFsBLn915GRkyCfJc1M/qfQ4Cb3oYwKeQ
	kOXT4ro6RUMDnSlBCcvVBAZCs1TmQA7/rcIjzvDvcVrZ3IG61aj9HMN0OmdlSUmgdpih2AH5ONq
	u5vF7zjzhoaGAlQCQzE2kgB43dlUG5WNVY7oN1HYwShDQMJhFrjNOh0xcpuqYa6qbE1puGatXDb
	Ccm3UXwo7qXuv8uAMxh0gNtQBpHZyklxZgwUEUqsIv3h1gerGUVlEOKFtZqhNnLZdwkgcEsbS8V
	R5GUVOGiL/NCBYOTeRaelVYRt1NnOs4XfSB5XQ99J6lSS5FPerp7IuFj3iX62KcAz7KEIj32CMe
	nlcalgV7xFalUwu7B6EP0Om1h7lD8XZGNUuQIQqKebgtU9LLvEPpShKryyJTI9gztDKtJ3I=
X-Received: by 2002:a05:6000:200e:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e4b74d8bcdmr1513503f8f.25.1797036286455;
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Date: Sat, 12 Dec 2026 01:44:16 +0100
Message-ID: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
descriptor without invoking i2c_imx_dma_callback(), leaking the
dma_map_single() mapping (and any SWIOTLB bounce slot).

Move dma_unmap_single() out of i2c_imx_dma_callback() into
i2c_imx_dma_write() and i2c_imx_dma_read() after
wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
timeout) so the mapping is always released exactly once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc49..45c6b200ceba4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -1220,10 +1218,14 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1324,10 +1326,14 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.25.1

