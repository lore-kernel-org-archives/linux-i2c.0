Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664231;
	b=YXVkqQF8lyzE+xs1mtVPZ56mB+VzQdpe9/QH3xOhIzQ0gt3sxs+VqQ3JM99d3/GViYQw
	 n7yGRfUv7w+aP8YHN5EriweF7CMVB1GAEdE2xXGHJ8TXAk1lYbZM41ghTxc2+KQSGqB4C
	 Gl7DqydTCynKgW5zY18IDjXR+GLIT45M53tdljKvqvsDyx9RFfVSwHNsaoAnQZK63qgFk
	 RA9gVDVgTCJJb9V7u2gPVHRSQ9086nSwAqjx3JyfguYr44cjEP7BlOVeQxnYzncLLlD84
	 qtarb50vkFZ6GB8s/pjycEdVpjWxaYFotsWRPgcbiWj+9HxGaoiDm6fkvFLNFe7HhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
	b=MwK0CK0U97BX5BuFTttPu0O31gR8UQ9nbAvEv+SkDoVFZfOl++4TUwp1WMUZM3j10fLl
	 IknMNAAsI2wQtORB6nh14ThTBuMF9LLbJEeNBYCadRxbYPCyT1N5KpvLEpSr7AyUyLPCR
	 D19vZHGinX28mItJEn7p5oEgUzzZ8a11U4b94VsMc/QWHaQH8gPg7euZoJeYT3W7DgIr8
	 ARCA6Zoyhr7WK2/UCef7ofAPJsqaG0GJ2HRAXyr31M3jP8GQQ3bp/zt5ukHGSRViqdaKW
	 UXzYDoF442UdMCnF7qrXu/MyyozsnTO2QTYUhrWtgs8udq5rl9NF6CpHCnBJXTXvn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB671606A338
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB671606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so27802425e9.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664229; x=1797269029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=aX50hc3GNx7t65LtsEB8lIr8/ilDdFv95rUqhIdy3ElF1Uw8G5XEz82VOIjC+V3Z4G
         Zu33uzMksCxXl7/uXIA704PRsWOm/48BWkPm4dOfhwPD82kxjZIofOqL6vzt9JsBjzBF
         OE1EaG80Dn3OeqdWDAtVtsDaZ0fa4AnxAuh+9CeTC8OpDJtRnqKMYEIx67A6+bYrEDiZ
         YXGZO4y8z1AS84aDoAS7jT2rudJjqXeywggBJV0F6VuHCbNEgiaDjba0enEbN+eb4jQc
         djFyRTuPfBQE44AoNkSm7+AZImEPlxevm9Bmxb73A0wICUU68boNZDyr3LqlZ45au4oR
         fGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664229; x=1797269029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=fQ86n3JmSR7brQ3JSaZwb0L0/6BT9Wd5lrLaraVVxI7jGrZW103XUKs7+qpGoF7E9o
         QyS2OO34jcxzLMlS++IlauyEdApKJ+qbVd66cBohKJN4FKYt85kvFwP3yZi17s3tu+Tm
         rcQJLl5bskHUZCPYinkY3YSeVAuJBQYhqblxZMVO6rmQrWpG/f58/vKu7yqpPge/JkdR
         0ugmLqnLZ0qEBHq6rKRIlddwMHNqLSnDMJ/xFxHKe4GLqgpLU+D/l0K1gR8LtFlmHtPc
         31sVrqnXdnuUA/zEuUZkACV+vxPg9NHufLyIWQf2znS4NEFAZHIlBS4fJmAWoKzTPHDD
         zSmg==
X-Forwarded-Encrypted: i=1; AL+hErHSziXkPRxdj6yZ9NWQgTVoOFSTIVp43yLN5XKP9Ez8193L1GKhM8PIA5BqqAR1cmEuL19kcBLTF68=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+JlKq8RMirFgJBHgA22TVYUSxwfjKEa0b4XMCC/alCDP/BiOA
	ObamTDeFndwFX6MFsYjmzCxD5MBQteYyqpIhE3h1hWpR1BceGx/jJcslTm/NybtD
X-Gm-Gg: AZFdTZcYWX8h8eu1OppkK3VOC09btaxUasCIzEyavOyDVYDOrnixQVrJq8WL/ScplT4
	TeS+mw/jKcgF/cRs9MlNHp4PbpMCl9BPbYDhDjFAiTwnIIAQ3tv6jT71gsHev4OPj83C9Jt/1gI
	2iGCsdIvV1Dbk0aN39J34L1bXKrEvFL+Ll5VtzJ/wRVbSMZqc9um2BEDIAKtweP3VK76fwhoZMp
	wMgdGdo41XOZuFg3eG8KlXbAZXhmr/+EwA4U6x8Fjabf2+gwfqZIHGtbMjZ2CkJX57952+V1QFg
	r6pOGeqcCbbtQANLebcWm8qMUGE55tRpUOeqDei2A8WBGz7fFl3DkUNYZKTfb53P7N9RK+4s9FG
	/o/8Wi70NncsLnj3UQ6c1NZAe94/KzUElsmHQQrJVastwElx5ebXk4M99KodwLSM4yrUYhFOqv1
	DlmbcR3URSY/yVNGUkRhMOlKAfAVXfxP7+S9uLCWp+eEBOPbtdo5d2YBgB0q50y5b9tCVT5VJRp
	n276z3zjKfOTxRspP50wFP3Lub4Suur3nR2spoR491TwJjav1KTJcVH934ybFnfGXNhp8eRUD+x
	96Da1ZHt7Uv6bbEBSAj7JG3tvHx3GGX/HuY=
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bbeb8d0a44mr212846745e9.26.1796664229126;
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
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
Subject: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:23:43 +0100
Message-ID: <20261207172344.3616028-4-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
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

