Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101313;
	b=qpEvwOiZO/hg10yMLXLCGgKUDoFL/xeO5yn/0PTqI3HGdfxD/ljo78PHyx7Jm798qp9i
	 53Mp5n0XWCKFvJTrbb8s48ymd4gCKclUAazSdlsLzIpI0mHp2U3A+BcAbjw/9VV23Jhq5
	 t7UZDSD1tpHYpT6FoKGb9SYpi6a6IqSYlV0xeFg9aWAWsvoJEeO/XI+sJrqB0hPbNCWwM
	 aX909lBZ+s5zQejNAIqe14RQQgFIXVJ9vBUeRjrbvq+5J+veFLQy6iHyIntvnJODfXhCb
	 wV3/Q0OIs4zmJhqEyal/Re91zPMJts/qmJ7U/LBFCPaOKv0jmgu1UG6Ucl+vGDVZ+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
	b=lX+0nJWmISIun8autB3dZHrz0GZZrJENM/xaA/E902CQgjXKUyeWr67r8mVOLWGG6ub5
	 zhPnSy13l2DjJgTHXRw+5vzdDPa4YbRWjTmzKzUG5R9iM8ZPVjWDw8+wmvJmYJABYFh4w
	 LkNh4Uv+MCeEFAFFkye6LLEndKMSfWAX5FmPwK/mIhqZpTOrMQ0/EyaJ4A1sYoQGUQW0S
	 FK0RANNwkM9f5xtXYpkg32akoRqu+AQtl7vB/WVrqXD0fR0+74CTTaq0bOi5Gxo0pBd3I
	 FdVKHlQA1DgHEfyMnBjTei5JQkuDITn23p9vMs5cNbBaeEjtxZ89NAvfbYfu715XxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSBbMQR4;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33588606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 08:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33588606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSBbMQR4
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1285222a91.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 00:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101312; x=1798706112; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
        b=vSBbMQR4mTq28AAi/J60PDufveJnVGfvi5Yccu2jyqqMqkGUOKXuaf9589fb14e5I0
         IeO4knarcEIj24FNlaO0cIUv5gXxYoSzF3NhdT/TG0XprGkzTWNWoYG1xYIn5yOihFkS
         sL8P0e9TC+sybiKdcrc2IyI24j8c2hNx6p1vSa1qd1crLUdfuy57ilhCdoyH4MX12lab
         uaBV1DGdQZjowxP9GzYmO124cmZN+zE5lMsPl+rjcvja2XconakdSlKu62KsJr/hK2zQ
         ks3XLZ7E1JxMmi0bQGDilHgu086RoeuGydjKw+EicsMsshCPs+DIhu4S//QZFPsG57Hm
         Bv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101312; x=1798706112;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
        b=XmwnNI3/JGKT6snqlMyKLyobEo6pawi1AW+5JXvC+/ZZv3pQ5e4qoR/aFtjkdrKENq
         3zMTdRAHB/zuyLVQBE4bu1T4Dv28QQDkp5XeUPAeLzosWxaKee2ck+Ce+F5EvEoMML3y
         cK2b6gsfEmzyIEn2e9DaEeAQvjAJoy6V08UdJBXiwCyJzTb5QQa9GDGUrRKXL7tWCfaP
         9UDy1SBonb3sOoJvsvZlE9ONt1Bvl0b+5ZyX0KMrKx/okapuRs5+e6WhbPwW9ppCo96u
         6Lz+4qdD3y02Q2aEB9Q4HLLuIK57Eipg1mmGpingqSE05dPpSBj9+bnHDw6itAcsxTg7
         QuoA==
X-Gm-Message-State: AB4q+uFHZY6o8UuhIfB1/11gFttH3EL7S+iT4E5BInKa5Oxc5MB7dQMn
	XdrJqoQ2i2sGasrP/ygROtrBBr9jv5MXsUD38ibvvHNAVgv1fVG9qfpn
X-Gm-Gg: AZFdTZeyW+FV9tIyCZuw93bfWwNIQ/DNeXVtsjn6U2nz9SLX9m4GVOppppovQVHmTIH
	f8BPAQAJn82nKec3kMdDInYMi6c4ROUfIPcGnf7MX1RNzVif9MOLl+JN30LDXKBYMU/PxWlamzQ
	hDj1kMfNls/gdCbDpyC8s9BZoNoYeP0Vw3Bv2SoOFEOb8TForP5jLsP9TiI3bd9cWzPp8tEyxCl
	RFXjvwvXek11gZRkLV1dKSdyrG0hi1KnQv8frNzSDcasoaOk3gdFAvoycUGMQJiCuRnf3wrB2AH
	EvJ6FBJ1nK1GITkVwqTgXPHljKUAUB4s05+nUzVgIakCui3xL7W9ask/qJOJ56Dr970hyy908lF
	MvSM5qDURT2DmFyMyuTeDc9ZFqZeiw4mn/czot724tp64EIEd49qAtw2omMU6eed2grSEpm+HF0
	t6lJLd1z6qZU6F+rSDg1eCkaYer10PgHa3810iyEczzeA5AY41hjhzTC1h/jjiv67X6YU9pY+6J
	hb8L+zsVWhdqx0/oqz1eA5SvAHacDbAnMfqYJLbqWoN4I5fMGahB50zXlAdAHYs8DXorVRPdOY1
	1y++M1+r3NR9SL4T0vd66mwTCM9lWFmvbo11RlsPZOeGZAuhNFdBrP7iZ6rVgA==
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr6505570a91.34.1798101312456;
        Thu, 24 Dec 2026 00:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26535159a91.1.2026.12.24.00.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:35:12 -0800 (PST)
Subject: [PATCH] i2c: algo: pca: Reset the controller after a transfer timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:07 +0000
Message-ID: <179810130797.3851008.2987742061596346944@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

pca_xfer() drives the PCA9564/PCA9665 state machine and checks the
result of pca_wait() after each step. When the wait times out, it just
does "goto out" and returns an error. By then a START, slave address,
data byte or ACK command has already been written, and no STOP or reset
is issued, so the controller is left in the middle of the transfer.

This happens when the SI flag is not set within adap->timeout, e.g. a
slave stretches SCL for too long, holds the bus, or an interrupt is
lost. The next pca_xfer() only waits for the idle state 0xf8 and then
returns -EBUSY, and pca_reset() is otherwise only called at init and for
bus error states, so the bus stays unusable until the next probe.

Call pca_reset() on the timeout path, as the bus error cases of the
same state machine already do.

Fixes: 2378bc09b91b ("i2c-algo-pca: Use timeout for checking the state machine")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - i2c_transfer() -> pca_xfer() (drivers/i2c/algos/i2c-algo-pca.c:182)
      -> state step, e.g. pca_start()/pca_address()/pca_tx_byte()/pca_rx_ack()
      (:71-75, :126-129, :143-146, :173-179) -> pca_wait() returns 0
      -> "if (!completed) goto out" (:344-345) -> return -EIO with no STOP and
      no reset.
    - pca_wait() = adap->wait_for_completion_cb: i2c-pca-platform.c:83-98 and
      i2c-pca-isa.c:65-80 return 0 when SI is not set within adap.timeout
      (HZ by default).
    - Next transfer: pca_xfer() polls for 0xf8 (:195) and returns -EBUSY
      (:201); pca_reset() is only called for bus error states (:329, :334,
      :338) and from pca_init().
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): same bug, the timeout path of an I2C master did not end
      the transfer, so SCL stayed low and the bus was blocked.
    - In the same driver, the "SCL stuck low" (0x78/0x90) and bus error
      states call pca_reset(); the timeout is handled the same way here.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/algos/i2c-algo-pca.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/algos/i2c-algo-pca.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/algos/i2c-algo-pca.c b/drivers/i2c/algos/i2c-algo-pca.c
index ee86df4cff4b..98133fb50568 100644
--- a/drivers/i2c/algos/i2c-algo-pca.c
+++ b/drivers/i2c/algos/i2c-algo-pca.c
@@ -342,8 +342,10 @@ static int pca_xfer(struct i2c_adapter *i2c_adap,
 			break;
 		}
 
-		if (!completed)
+		if (!completed) {
+			pca_reset(adap);
 			goto out;
+		}
 	}
 
 	ret = curmsg;
-- 
2.43.0

