Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112437;
	b=JXJl8DmcDAEjA0VYWcu8a159cXJH4asBNhFD3ZHoy7YVunJcq3BbBeUNQ47Z8UDcxiSo
	 /k2M8GZ/jd65yWbNmhT2TlUjY46Nvq2SKQ8CAlnh8Ku5gH8JgqjErcLdi2ZljncY7Dwgy
	 N2VyOyOb/7rPw4UcY5Qt+zTWG6DN+v1/rr1s8NuLmhBh5zb1JJtbGHFrfm5YC5ezPpdwm
	 p7ZhalgAw/Y/gLAY/0nQSUWr6KFZM1xwz8Tf49F6AL9/wqniKfoY9O0iYkrluzZx6rQX1
	 HRFF4nEWVGniMy7vQ5XBETUcmbSJqYnmSwfsSZGYg16UXIwuKIe/X2b1mmCK2H4yyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
	b=pCLGscUYmm9UBb02EWnH2Bjdc31N2ePGEHBZo01uA7F8bty6bL6L7UjlKMlPTH9VSVgb
	 e+BA+XYIdR1stQB51kAP/QbLer4l7aGoH224kXXrPF+4ohRMvZVdkFBcb4Fv5ESYo2JqV
	 4qT6Zb4fUPA5Sd00aitxCRMHaTI9lHKcksDmZQuUX5yg/wFsRw1IHAusJLl+RkFWl50s3
	 OmziR0Ac4AexX0iJmLDHjaMZCOY5HrPE+c8gymEScLqnIjySpCNGdi/hh6CC5PkMXtynD
	 fQLJU+nIxuawyodFPouP0D/+yf3BgWMEvRKwtlzCUchsbMUveo4pB7trrotK9puVoyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8tTgmnN;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5EA606A31F
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8tTgmnN
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f262056765so1421761b3a.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112437; x=1798717237; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
        b=B8tTgmnNcqRN1XetquKsNX2VEOBSnQ+nKVkvaS05mR7J6+SPC2O/vGErKGmSDPW/tT
         +KfybrOsOsFJ0CxWQUPYcfbjfq0EfvUiyCO8Ghs3qU8TrH2pDStSa/Vr0KEU7v9OjHqs
         0ySeZHVYrfyzp3ZyyBuHV1bqm/pQ2sQtLmAvsmKeXY8XhRxs/TpdKnctR4vmDTL8EZn5
         mW66cbVGnIRdpjqxkXanawYxZjiL+Tm+dwJmWvpVH5JSCLc8it/jmkdtCHH3+yay+VrT
         9fdaCOU8FBRTWoeFsCV+rwOflIMEL8hdqx+Hkpwhb9WcsgCl6y0IxeF1jGC3ZqiX8hYs
         I9eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112437; x=1798717237;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
        b=z2LuMTie4Cr4ga00z4vd4EX1PJvGC+ZFSfrm20y7VFR0lXJz1cBisiFnY+EWNDJeUR
         ytGbHyCes4U4o0eYuMISgIBdE12yuh0vFrhKm9MSfLqOu6EAMLC1YuowMi2rbaLSA7So
         pfatUw3xXEBdIuZPzywc3FY7MUkPSNU9weQOcF/BH5Lypw5Dr1X2bY0vmSiBjIFwP7HF
         +EL5S38tqCMqIBeh7ZktTtRwFo0p77RDMntcQeux4MWtHD+S1I7+ch2vtgjt01yJKOpj
         I6hx73I29i0hdM0XKkNOWK8boMo5/58xlg6V8CqI5J3Mexca7TJDLKh1bMMPCxAkge8t
         IItQ==
X-Gm-Message-State: AB4q+uElqntWp3yJUKZNZL2ZcCHl4ayj+7ilu5pmPPC1LvUXNsqyL+x+
	VYnvy8dIKb7bISoaQ5pXBUU3809TSwtqwURnLnu+0SgMMHisrNIJ9Qyt
X-Gm-Gg: AZFdTZcYMDqmFOFysokIAiD1k5pLZ8vDzHzF8Ttmq8of5MydN4Kl7Bah70De5gHKr+r
	Sq+CNHd/MELX4eNS7JNRUQ7w9Lo1IG/a+/GR5DQjiyZ+Qek3S/iZ3sh2Ha4sA2ibZ6IEn2P12vH
	2j991HJgA2mvkNGRGB7YmPToqX41mczPMlu5IbVrBWfDNCuJP+u40OCfg8VjjBwMsBnphqosY/K
	GzQMtmAM7tAHtnMXNheQEWBEhdY+v2X2lnlttZ44SQO5yD3hTozvqm5qXvqD5lemZ2UG7DNvKWm
	KPrQPfcYRsMt2pjkF9mEDAtPCcjsqfq6i0X76gUhhITaJ16Wi/A3MSPuLc22A6EDsHWn5t/foEe
	xl+gFF6GK6p8VAo/tTJHIZk+JvSSgbFEGF27/Sd8EGCu9zHpRUarAEz5p+KzQHWs0y1ql2/xkye
	k61kAB+oxc9Tj4v4enW3mq1hHh3rRBh7skb9o9T75FcQKsIO02LQG/5aMrKfOb7crM++sf1BHuV
	FRHX5ooKmExTcJDkRTSbQU8glMZxnZ9PcSChBvFMFXTkFW4rCBE3dKzXXw6DUgrVIhKelNGuzvk
	7sUDL3tlPpCtbSOOdnjIxyNECgKOsUbs75IkNpTCqkUzgyRZyz4kylDIqKnS5w==
X-Received: by 2002:a17:90b:5906:b0:3bb:9913:8d72 with SMTP id 98e67ed59e1d1-3bbbaeb5614mr6728166a91.2.1798112436521;
        Thu, 24 Dec 2026 03:40:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm11658541a91.13.2026.12.24.03.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:40:36 -0800 (PST)
Subject: [PATCH] i2c: viai2c-zhaoxin: Stop the transfer on FIFO mode timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Hans Hu <hanshu@zhaoxin.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:40:32 +0000
Message-ID: <179811243231.3895161.2239576132741644856@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

In zxi2c_xfer(), when the FIFO mode transfer does not complete within
VIAI2C_TIMEOUT, the function returns -ETIMEDOUT right away. It neither
writes VIAI2C_CR_END_MASK to make the controller end the transfer nor
clears VIAI2C_REG_IMR, unlike the byte mode branch of the same function,
which does both on -ETIMEDOUT.

A slave that stalls the transfer or a lost interrupt then leaves the
controller in the started FIFO transfer with the FIFO and NACK
interrupts still enabled. The next transfer can fail with -EBUSY in
viai2c_wait_bus_not_busy(), and a late interrupt can run
viai2c_fifo_irq_xfer() on the message buffer of the transfer that
already returned.

Let the FIFO timeout fall through to the common exit, and issue the
END_MASK write for -ETIMEDOUT from both modes, so the timeout is
handled the same way as in byte mode.

Fixes: a06b80e83011 ("i2c: add zhaoxin i2c controller driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
      f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode
        - same shape: one timeout path did not generate a stop condition,
          leaving the bus blocked; fixed by sending the timeout through the
          same stop/cleanup as the other path.
      The byte mode path of zxi2c_xfer() itself is the in-driver reference.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-viai2c-zhaoxin.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-viai2c-zhaoxin.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-viai2c-zhaoxin.c b/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
index 9ba37a8f1aa1..98e9f64a3b11 100644
--- a/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
+++ b/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
@@ -167,9 +167,9 @@ static int zxi2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		viai2c_fifo_xfer(i2c);
 
 		if (!wait_for_completion_timeout(&i2c->complete, VIAI2C_TIMEOUT))
-			return -ETIMEDOUT;
-
-		ret = i2c->ret;
+			ret = -ETIMEDOUT;
+		else
+			ret = i2c->ret;
 	} else {
 		/* enable byte mode */
 		iowrite16(tmp, base + VIAI2C_REG_CR);
@@ -179,9 +179,11 @@ static int zxi2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		iowrite8(VIAI2C_ISR_NACK_ADDR | VIAI2C_IMR_BYTE, base + VIAI2C_REG_IMR);
 
 		ret = viai2c_xfer(adap, msgs, num);
-		if (ret == -ETIMEDOUT)
-			iowrite16(tmp | VIAI2C_CR_END_MASK, base + VIAI2C_REG_CR);
 	}
+
+	if (ret == -ETIMEDOUT)
+		iowrite16(tmp | VIAI2C_CR_END_MASK, base + VIAI2C_REG_CR);
+
 	/* dis interrupt */
 	iowrite8(0, base + VIAI2C_REG_IMR);
 
-- 
2.43.0

