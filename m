Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036283;
	b=FZPIuGvkEkmK823fTQiAIjwUaPm/89gcatYc025gKUpDHcauZBVX7ELRLWYxE2WBjxE8
	 sN0+sJDLrRbmODyGIX6D2MyZVUa5KrzblgfhbbsWcZ3gny7LkJFCPuP7DxusKTj7/uGCa
	 Sb/IIWaHXa8GlnYE9+9knnvWPfQdCvFvL6lpjG9n+Gx0kHQu2Vr6ehO53VAlILbeShRnO
	 4Z2h8nqPfpgDlyk8xVMZpqEh8nB/WUFqabdHC6yo3vevS6WA234MLh402CXZTos5U/iXw
	 qK6a02B08q6H6RRe9a3D76KI52cogWTAS3YgIAKcuCEzVxv464A+DTmt9SOyfOMldEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=;
	b=5anL6gLkOtibXkVCBWyR02PM31Qs3tXCuwd4AA3seeLFwqOdyVYaNXy/1PBfY9caAQEU
	 YxWPdFEdYXlOur7T2UspldqPbwwqXozUoLMwU+bAPkN3Njiq93fQUwhD8Zva8qUp7yXc4
	 h6/LLAtlWd6jwo8RL3O5Ucz50s63Ac2eG0npyVYZSSp3/GPw6z67Fdclapj1JbpV72hCU
	 /0RjHJMwUqk7hRz/qd9P3+ZB8bYJyRLGuULkjWMk3L9pLWmhcdpT1jQubBtqr0aKbbA+r
	 Jza8rB3R5qSAWPKZnvlD3+vbrkPxQ3mfZ6je/AdwnI/eJjarl5o3/YCPW3dwJoJe5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfKzywij;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFC3606A331
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFC3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfKzywij
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so872584f8f.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036281; x=1797641081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=;
        b=NfKzywijqNJKskVsMY/ryY3EtsYsT/U7dtz65M1RIhnmMYBo0X1rGIcwdfE14nfYZr
         H1H4S7EfURPre1QreKfuucr3z75/MQFYA52q4Kvojv1bGSOPPOUcdmefUCdxtH7wI7aq
         kbnt7n2jqjbKj4ChGmuxG65BOP+ouAKKzqmtCowdlz1URZbqypaPyrMceg48UqT3vbId
         I9FiyiswtTdAAPUF6t490DL45L2Mfj4fc8jOvKZFGSiEcnF40R7tTEzSn1RVVRGl3jOO
         E1jeL1T8/nCahQk1qnBiIvn3Ql3V69kEL5+uvIsuZOKdDK7eIrVeTOHfQ4MO6DuNBqMD
         wXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036281; x=1797641081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=;
        b=eiUtXAqXBhxAX6hYCXECsvN/gKJ7lNRAydTobTeSbxLYGFJjrzSLwmlEIyLn0TFBYQ
         9vwSvjtxp+RvxfznfzaCWCMzy0B2ITZ530k1Eien6aC/E66J1qFV3Hv8bTj047tFakei
         KjzOVKAW4vRlxqR5o0jaBQD3mJwhf9Bbk2o7zgbWy3YOECBxqu1uz5Clagt+LGhxDxlI
         ZAYZq8YTpZ6AAq2ywZHBDWiQCxOGYwBKAtmHd1E7LzGUFQJhEsUGYPC0LYHmcV/Dcfs1
         xydN8mV6zsuWavlS5Ie4hAsl5OBfsLB38lFnAIOfCQhmLuhV/YhnQarL0BvSgeR3SCBx
         GLMw==
X-Forwarded-Encrypted: i=1; AL+hErGGqmslnSqD7RSZ+w7De9GunoKjnIWB3NxvyozLAzb094unTTuoZIsAV1gWPL9xGmXCVTNbfF7PMnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+6Aq4Rb8H8fadbTs1GAbSgPAt4N9Blj65vulYzAYaupl34UcM
	LlOdkZHsSp1WLdpX57DStl8FLvhK4vRbtVlxz807QXoMwUFmCaEMrzE=
X-Gm-Gg: AZFdTZdyJJ+RhYMAeQtsqWpUXBB2kQ1oiPovzmITBM6NH+cD32HByfwc7QYsxDMw44i
	I72pO2eHGWKlyI0dw5HRmKIfrXgUZLPrVBpLXNEucP9vtR6wwoAL1YIT+A+lmJPV8JpXSjxmg4M
	ykXGaP/43C1ODATwwIQnCjwsuC+H4YJ4yDIbw4xFSaSNIOwQfJIHFC8BIuNqRMY638FutgWeWA2
	POaBAJ7+HHwleJePSOQ7d6ylIXV3APWnP9dt8paH3ueNqnBRik1hwSYn7cZdHYCDlVAdjATL8VQ
	n90NRtm7iSQNjUB6KhD0QiiqDBnBiTT4UFLKe4UDa2+Iqrjt9f71fPzlXOjHBhmiQ3UuACcpnUt
	YDQbvWDBdgQkeKAOZWa3wCULTlEi9zm5ct0OAZJjgFXNn3LM9/acXLCSDWx0NccZ8KnpE+D2qQ/
	FXr3LHTROv2xn/5CBY2RAzNxFtpP2Ut4vRad+M/ggnmq387bOdYXNCLbxUrwo7q1B5kdCLcwPyG
	S/TN8oAxi0rLed3lonDdMaj+xG8x/ReiWAs2oTy12UoUDS7sEoT1OUIyRdRqf3AllxR3SwLADJI
	QIqADSn02Y2uxaHIrGnM08U/2Rv9pbYHZLwAbW3fc9gK05GqX1/6MxmIt23KnbmXt7LvlrY=
X-Received: by 2002:a05:6000:40cd:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e4e81934cdmr571359f8f.42.1797036281128;
        Fri, 11 Dec 2026 16:44:41 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:40 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Marek Vasut <marex@denx.de>,
	Wolfram Sang <wsa@kernel.org>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/4] i2c: mxs: terminate and unmap DMA before releasing bounce buffer
Date: Sat, 12 Dec 2026 01:44:14 +0100
Message-ID: <20261212004418.25588-3-gianfranco.mariotti94@gmail.com>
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

Fix three DMA buffer lifetime issues in mxs_i2c_xfer_msg() and
mxs_i2c_dma_irq_callback():

1. On transfer timeout, i2c_put_dma_safe_msg_buf() freed dma_buf before
   the timeout path unmapped sg_io or stopped the DMA channel, causing a
   use-after-free during DMA teardown/unmap.
2. mxs_i2c_dma_irq_callback() called complete() before
   mxs_i2c_dma_finish(), racing dma_unmap_sg() against
   i2c_put_dma_safe_msg_buf() on SMP and risking a double unmap if the
   callback raced with wait_for_completion_timeout().
3. i2c_put_dma_safe_msg_buf() was unconditionally passed xferred = true,
   overwriting msg->buf on timeout or controller error.

Leave only complete() in mxs_i2c_dma_irq_callback(), terminate the DMA
channel with dmaengine_terminate_sync() on timeout, unmap sg_io in
mxs_i2c_xfer_msg() before calling i2c_put_dma_safe_msg_buf(), and only
sync back to msg->buf when the transfer succeeded.

Fixes: 62885f59a261 ("MXS: Implement DMA support into mxs-i2c")
Fixes: 5190417bdf72 ("i2c: mxs: ensure that DMA buffers are safe for DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mxs.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b3..4bfd90e4383d2 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -174,7 +174,6 @@ static void mxs_i2c_dma_irq_callback(void *param)
 	struct mxs_i2c_dev *i2c = param;
 
 	complete(&i2c->cmd_complete);
-	mxs_i2c_dma_finish(i2c);
 }
 
 static int mxs_i2c_dma_setup_xfer(struct i2c_adapter *adap,
@@ -609,11 +608,14 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 		time_left = wait_for_completion_timeout(&i2c->cmd_complete,
 						msecs_to_jiffies(1000));
-		i2c_put_dma_safe_msg_buf(dma_buf, msg, true);
 		if (!time_left)
-			goto timeout;
+			dmaengine_terminate_sync(i2c->dmach);
 
+		mxs_i2c_dma_finish(i2c);
 		ret = i2c->cmd_err;
+		i2c_put_dma_safe_msg_buf(dma_buf, msg, time_left && !ret);
+		if (!time_left)
+			goto timeout;
 	}
 
 	if (ret == -ENXIO) {
@@ -645,7 +647,6 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 timeout:
 	dev_dbg(i2c->dev, "Timeout!\n");
-	mxs_i2c_dma_finish(i2c);
 	ret = mxs_i2c_reset(i2c);
 	if (ret)
 		return ret;
-- 
2.25.1

