Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753446;
	b=ANmH295pYyvKgGkfI8y+SAwbuX/f7lpKBHNwlqMXMFbo090BwnwfO0Tub+12vOjmbl0m
	 1P/ZXAbyQKZ5BZ2AasovwuEf9Zuj++y/tY09jq0UMaT/6tWbv7IKHY45DK2GIzawvfDsQ
	 OxHyej+cNXNOgq+wPEl4qTQXSg7ncWqipuei6TAOfx9Menw44U8PYToHoNVXekKLFcSEW
	 XCF+XNoDzhWvjvU1N5SSZPUpCVG/FFSx1+V8ViVX94M4ox5wxnSBsZpdaGJqEMKuLdBU0
	 YYTMzUfaU1LuvUtWW3Ly0eH2AandK93IfCu7K31kQO3nvT5a/87s7jxQV+POwxUyHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
	b=rxzMV/KACgQLLA7o65TjhwpBoawgD3CinQBNjwx+4Efuvi2cT8gzCbOGIcF5MgBBViz8
	 rVrxyi/FKl+Ch6mB16BluNINM0PW5CKy42mOyxrNrZgSX3lH76uCcCRBGT67bJpg5f+2M
	 vp3EvcUFbwKqFOhMxP23UjilZVVlW96nVHfax+a/v86wQxoUDSpL67Uu4cH6Z0L48V7jC
	 CXVScl+MlmYGsSqNQsRZejARdN277vQcGYW9AJR4/eThsbgHCr4e86L5JtrRJVctOcckU
	 XPpfYqYhHl7OcxfNDCi3WelpFRBziehgPIZ+6rDBuiQ+0fgT4klyL0qtQN34BVCMZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C5A606A699
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C5A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso101260f8f.1
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753443; x=1797358243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=Ht9V0ajbrBH8e5afwzcB7V9OeDyRxHgl3r/CO/I2U7xxz0JLD4wHKZKMIz08ln+VT1
         91GpLpMk9rVh/NPfwkvYqBpK4boTwbqQ05ABm/iGVIH8rRjknwb7gUl6KPA76bS3LC7J
         OdmVyZTgJNOFkU64HHnslwUC4VXGT3+Ztp6Hbd/q6vLKlsgzRanJzgUgk73Ifq3T3y7G
         YCcel7AEu27OrlIRb4x57v2/j1xovk6r3TzRDCu7uMQU1L71s13ZiuOb/vHCcUFc12wZ
         UrTqVJGFeO6Xq2u8ui65MBtZTO5ZG0gXDcWTBJeQdcCOdVGVxHrEzYEG2jjYkaTKZlwd
         Njfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753443; x=1797358243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=u37xVMZoQ8q0wFLpylTwp9brA5pq2HkTRzwZ0YJbfonmDt6DQ32JEEkns57ANd4tlw
         +DG06YwknnbatMDBgMrJCGwwZYfUG/MrjO0PBLxHtmjrFX6AIZdTMvBkk7UcnKHjoZQ8
         2rNDpp3xiPtGOQIcBYwSJkGYntg1VTIHP0miKd6Z/o6EAUDxKSNpeDoGJ31XglkaAnsZ
         fp7WL73WAoCcQI//+u60TAr8UqZuJuTkZWg5LRAzF1aJzyA0ztZtXLKz2rK/ujFc/dja
         VINOXmyBwuIOjXNR3SGOCtPZbIm3TULcsXk2R/P6MGpocpXg8akRKeLsIDEZSjRe3B0F
         xqMg==
X-Forwarded-Encrypted: i=1; AL+hErHN9LzMw2lujo8H/ZNna4AVWdz5umU2DzxtortXYg9mbAsMU1i7PQHb76ftlOv3pAdckMqxpGfoJoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MMLclHi0Xj79loL8ykzqGIh6YdBjkR9AD1huDvmS1QxOMBp6q
	ppew1faYiDkYM4hoef1++xQ+PM83bUIT/+jwjR2AwYPpDWhLY9pNG9BX
X-Gm-Gg: AZFdTZfQ9YDmbqZ1v8j+d2gc+V0NMhjWCAiKbWCCWRo3jVdxdFuJzSLdpD5FvIrgnI1
	EamLeB3IxtxvQfvNlFpuuddLZoErVSmIpay2637lJOcOg9X7mu9ZPpm+xHXurROcTHEiiUB6qn7
	HzNNXHQ0VoPBxZJvksO0Djz7Haa4m3sHeHSqtijfBpJiKbaVRzcpPkGmuFtjOwmyDIh/1jk0lW4
	vJ9y1eHTrJWQGagslke6Uz6ESOR231vtQ1rw40PDGDZDvaKgYNs3t0kustv2zXLSGRmpdBa1WrV
	LIDmL3+wsLc+YQM+Pqybb/8Pk9reuUjd382nuvffhBmfeezX2JJiHIVtuWd1Ypm6mbs0EwAzOhg
	kUteAKJE3723PhTbtBniyfAWBR7dKg20ih2FCHAC9E4gnQuqATRQBtP+l5oc/9ugipdB58LV1wR
	BEI0oMRleBJyfLRTCejR4Pcj7QQMAHqMEyL+KED0grL2hQUmD7I7u02CQAk1yeNcRMt0xz8dsf3
	nGI7YA6Uks/d5vXlVxBg1aK6dFzWxhF8Zoz0TG34sjRG3MJ+AGrFn318SR+vESYV/oaJubLXLP3
	G7kZgqVTkQlV5Y7wwfHPYf8odkbtU0vRxOhIHNKPBtkz6MjpFProjiXC
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr3091215e9.14.1796753443380;
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Tue,  8 Dec 2026 19:10:35 +0100
Message-ID: <20261208181036.1795541-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

