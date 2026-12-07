Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664229;
	b=4CLat1bNKr8Xpx14Cy8OtoS9fF/SvMEGKC8xOBgjhrQ6EhOooOkmZprDBV1FgvUv2OZF
	 1I1Jk3kPYM3VYXwt16DBKFoACsrlwahYagwDGek8E0ne/HHqzjHg00HLa4Bwv+tju9k61
	 q6JXWd/oOSKpjZRqiML2XfFgf+q9IMuPSYva0dIz1vXMgs3qzw8pSixSoJ79fUIlydX8Y
	 dRgNJZTywbww+hFiYklULHLHG0hSl37hx1elBj3Geepr4Y1RRyJ4jd1zFEgj3iFR//U2e
	 ZD6T1O39emuuhMiC5oTZvv5vbc8bhNcHx9lHy1rQX4GgH512m0q+7JRSIhepVk2VKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
	b=vXNaMAiQmH/Cm37ysbbcGvGeSJQWi4VY0T/yibKEgBByG8aG2WlB7b47wg/Pr3xW83d1
	 ud+39L3iUPQoIY6OJoPJQar8ARCLb/wMR30F/H6sJ9FS9nwpdAsR1eC6MwS3mPcmA41bD
	 Cmyi1d2RCsJTjKbjlsA9S13JvIYB6UBo81i/Wf0ZRtjQp7AmLJf+KVQs7l32iaITge1dx
	 Eetd5bRf2q6ZbdF9tn+fyoL74kzZ4BBW9MGq/h7+h28K6Tva1FDG2tyqltCAZvtdFaqvY
	 pvcbTDPGlOaNxpd6ca645QiRAzlJq4Ks1CXMuex1K2dVWFmVO6M8Ve7PzFOXlbARadw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB71E606A330
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB71E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22243655e9.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664227; x=1797269027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=SuerE6OPh3m/Wx7C4ZxcWBFCp/4O0D12L51kCpuZL3qGrXTAK2YoySQZwPO2U7ctjO
         ZRBh4xox0DsU9uJ7nCwIh0TBzOm3zLFbsyqvS/AnFJSG1xyBR79Hv8fZsZHbSUxIYu0f
         s80zhR0kB/2BXb5ht7IHOtyb+npXazrtrKOVoZfQk+CxYyF6h6bJFInyJlJl756esZZZ
         OkpVIurBTJFL2fqN/zRbwBpCkpq1iuJ3y5cIqI7Bb4ErRuE29jmu3CpBZkeeTZnfufjQ
         VP1s4rn1eK96RsljFibFJAFwZCyDuQvDL3yFS9wHuY4gWOLoCEsuzUXQPacAOSNhvMwu
         QITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664227; x=1797269027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=Ccap3PbnhX0pyAQUFwsC4R8BXmaSRsAqDhqqKbXQ/IXKdDKcJHuOVZt+ZXb6d3qgH2
         T4ixOi2RjoFN2M9vaPTD8RjnE4xyGCs/hbq7zg2kpDsvmpdbdne02+4Scf/4i0jsfqLi
         6kLhBlEMmS4FjQLXFZ0mbqJDfH9FmWJRIZpedf+0o+/pxHejm8HRVEmIVpuQTiscC3L0
         GjNyu2AurtUMEK9fZYChv9Neqy6lE2liig8RhgVr9tKVMtvs4JJ0z5qnGhjPllOZ16ON
         lsxOvGJao8e0zuILcTNSEaZ3YERA/cOT9TwTkL5aAPu2W3+Od2EW9KyPRerdzvCCml6r
         JYMQ==
X-Forwarded-Encrypted: i=1; AL+hErFmEkfY9j3sN86+QX2rbmFsVGbhRlQdc2RXWjFCRV7rFBFjYMGcuTK/HVZkfnwK50fdYAj5zR0thjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/CMDuAm+jwxTQ/2hGOAw0DKifvYPnMsWpTwzeN2UW3BE5qkmg
	ejRXG1ruunIDoo+e5+kwuvPK1q+1gnZLGkerKvnZPzWRA8ZcA8kOJdn/
X-Gm-Gg: AZFdTZch3Xj8zA8gX8ataUIDIye/pImqZMPopr9hOUIA3H9ZRPBH43o1R7+XQFiI7d/
	rQNrfyqmm7S5WDdBbqdQmOAxtGqAn4a+7Utl035QNlCMxPEO9aa25YwzeNYW6VrY6LmgDCf9MEp
	evPu6GXUKQU9+v8qFvkyagRMGd4cYEDCuihn1TEUA6AA+9q4u3kYJ3PYO50KD6yfI+kp0zAGW8X
	pFWrpXMbF0rU3GO3Hxjs/OBsWybQwi6Hr394C6FazAimZUmoR6EFInFg3BArR+I6Y/ZC06IcDUj
	rjP+WNG/dw5Ofz9nr1fJuqycGEO4npucZyQ/+C9UXyZfD8FJKu/2LSxNZDPWrarCJUSt89/X9c3
	+GGZG3QL1vxXyWzGACp0OvRhyF2/lchx9vv6DuL/oaELhEVz/tPzS7z4eePWUeOkqkvuUQnQGwu
	IWyWO8JansF0BBrMYIagYvzkK1UhnFGsR5T/srboDEp/fP/XdAKGYtJVGQAq4XYSk88URT1U22B
	+wzn5oj+ZXUu44BTKkTv2+unkYcVF3LBbFFjUOVhARcUf6AqH3hz6preZ50qPL05nwHQjC3xUM4
	y9rTvXztyK6E++WyyXojW4rFCui7Hs4Fy9w=
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr219084985e9.2.1796664227245;
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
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
Subject: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon,  7 Dec 2026 18:23:41 +0100
Message-ID: <20261207172344.3616028-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
without doing so, for example a DMA write whose address is not
acknowledged.

The stale status stays until the next DMA read. There
i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
and returns before the address byte has been sent, so the read returns
0xff for every byte without an error:

  i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
  i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
  i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data

Clear the status when a transfer starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

