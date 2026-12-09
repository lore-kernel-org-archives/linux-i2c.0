Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842521;
	b=IWHrMl/ib7n87qgTWNrpHvJgpgdXD5sKc6kN2XRTRuTUmYKv8G7YV9+jAIi+GwSzmcSo
	 w9G6nOk57/uhx/UrXf8QfLqP+j2Vh/2c464FUbG13rilqrJjMohYvO+MPhvFFwWqVLZt9
	 zdQ21zDa255AxmO7H22BvNj0SbTeaPtQsUy/hhRsJd5Fy2fE1oN8Pe2yynOH+XXFeBCas
	 O2/4ing3/o77Dih4+mAJ1UTrwcdaJHCewDbN95XZITfpgaLkVdF1TxLMFRvW7hfX51D+y
	 rgAQs2yIWsiZmd2iQJUIFQYkwiC+RGQ2L8Vl9IBzwRkHN0romxGdraXTIdB4PvQ2Hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 Message-ID:To:Cc;
	bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
	b=ljv6puVkfkla+I7/HNthnU3vHrAMBcyVCa0YBgM0HYQLX0uSUkyA2yt4x+eNkIZv0IkS
	 jvQMsjlphOqcpCgY2NExiFTK4uCeymXkEzIaprHgn056xWuUVL5H+gG68Dk1XvK27FgS9
	 zJhD43yrKJEUkvdn9KFAzFYIqHkxCpddOsHdvkjw3U59fIMdyUanxRYUYiZtoLAQFkC78
	 CNJouOvyM3zYFFc2bddzvn1RnN0A7RsiBPVgGV3B7kFXt0xNOCzoK4pZjlP13A7fhpKOE
	 SooLw5blX2iIoBt75EceIuartyIO+yrPcGg49cmBqlbHgYGcphGEWnqInYrmwPD1ULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njzux3bf;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363EA606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 18:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njzux3bf
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1460114e87.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 10:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842519; x=1797447319; darn=vger.kernel.org;
        h=cc:to:message-id:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
        b=Njzux3bfSg8Ei4nv12JI2s4ELi5LFanBwn8n9nTcRmK35gJF4bN3KcsMv+hHg/umpc
         /aRryHwsy1i0EgJdeMxLhBY0yKvF8+P+Mg6eS6CV/11LmKRe0sqNzOEYUKfIZ2E0/52A
         uSLMxHkuZzTMl9GhvUTAsXi+KHpu/2Wd2I5q9idJlFXb/9JTbS1f8rlZyAFousvKwqkP
         2QctFm/i6oMcNN9atBhHk1jihjeLHNLbuxualBT8910N7GRm7IebERRE6l6pTszkE4iU
         1Lkgk3eGIsEZOnHdW3qvhZKh4whG4/jXp8wpCa+/wGlXdnWdfT/GPIzXgfapfzDR5EoJ
         BTTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842519; x=1797447319;
        h=cc:to:message-id:subject:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
        b=kS8XAQysMAP7A5Ettdp2FUFLYkBlu7adbCUW3VS1PBIz1b/eqHIm5iZPcIN+AJdqWd
         39nOY/SPKBRTgNDttjaPdR8Flg9yMmH6MSt/5wxeiCyjEvfIbCDw+ZqBofx0PkClftO+
         INxR91yHm/z6tbMmDRhRG6c4fyFBm8rvlryTI/RkPBG3NhUEsSItCphFpoYu1bk2AS+J
         PuFB6GIiiLEtHo7u20OjhP5smQQyhK8KCAF6hQvR0YUVDcBs1jeSNDS/UTdnGc3d70rI
         OkAl75ggUgkL2IbbtCXBTVvJ/OfJ4JFxKYkK5Sy5XZsX1WpnLGMsZ9CqlXAp4HFppQ8W
         JX7A==
X-Gm-Message-State: AB4q+uGc9BfDWPXwzxhxILf8r0dGYhtCyiCyGLR3QLtshHtLy0HvPXQB
	dIUe8td7VoyKyDGrLc2Zzl/7tTTUhLpPPlAvYPmcBpSRKOoHUV+JL0Ebh3YXtqLTfhg=
X-Gm-Gg: AZFdTZdPnbTqx5dCbDGUSM+xAfSAw9B53fADUdXLqmYMyo6ks3agf725uofDnU9Mcc1
	Ph/TIgUKJ5f8WISF0mVx3ZjJ7Qi51rnw4wuilCW+M78vadb7/t3xGNHg32sEmKf/Ltb/WpJHjlb
	17LIeMMhgbe+fGJIwBaYrtEA0fj+FZANNEnrVBpJJuGHL/p562ukSil5G7zHGQtNflWfmRJuy9J
	RzNxIgX8AXL9sHEKyyWbdXnkJ1nqjznoSnFvVt5iKrud5pEKr0zpqnjTcsjWJ4xJJMPvAJD9wJD
	q98UMCzVhncMvEExk/yEo9DWABTqCgTd8R3Uh1cqGaXZmvzkc5Wqftz3NA2FF2cB7Zc1e5M7PeR
	NdjM5aRxy/8H6TQ2WvRIA4bKDt6VShjhmRRrlX9h01S+TF94r0aL0wpmf35qXMv+dV8Ck56xNeA
	e/Psw7wv1uBlu0ygYZqldVkOE+l7bLTbY9/Gs0xi4LZtZbSiha5WysLPu2b3JX2Bti+s3A9ulVi
	GsyNAe8aau+PEOOsHyBEY15k00aynuUW4OvjBBCqJHmBdFl2CnJt3yhkmgUUXyeGj8TsyGR5EHK
	wtuCgLkHYdrwkr0fdOBCDqj4ZE/e/c3jnxFCJ6ONYOk4YB2CrTs/rL0=
X-Received: by 2002:a05:6512:3a8a:b0:5c3:b437:2925 with SMTP id 2adb3069b0e04-5c3b4c09384mr900161e87.24.1796842519246;
        Wed, 09 Dec 2026 10:55:19 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b459632esm722411e87.13.2026.12.09.10.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:55:18 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Wed, 09 Dec 2026 21:53:56 +0300
Subject: [PATCH] i2c: cs75xx: reject unsupported transfer flags before
 starting
Message-ID: <20261209-cs75xx-i2c-transfer-flags-7ddf9318deae-v1@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

The adapter implements seven-bit addressing and fixed-length messages.
The I2C core checks adapter length quirks but does not check all message
flags against the advertised capabilities. For example, a variable-length
SMBus block read is processed as a fixed-length read and is reported as a
successful transfer without receiving the advertised data.

Validate the complete message array before driving the bus so a bad
message cannot cause a truncated combined transfer. Continue to accept
the DMA-safe buffer hint for programmed I/O.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
This applies independently of the earlier IRQ teardown patch. Tested
against i2c/i2c at 8ba659b8abe6. With the driver callback and a mock
bus, invalid flags in the second message cause no bus activity; a
write followed by a DMA-safe read still transfers both messages.
Codex assisted with the review and callback tests.

 drivers/i2c/busses/i2c-cs75xx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cs75xx.c b/drivers/i2c/busses/i2c-cs75xx.c
index c5365448c..18badc0ec 100644
--- a/drivers/i2c/busses/i2c-cs75xx.c
+++ b/drivers/i2c/busses/i2c-cs75xx.c
@@ -253,6 +253,14 @@ static int cs75xx_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	u32 val;
 	int i, ret;
 
+	/* Validate every message before starting a combined transfer. */
+	for (i = 0; i < num; i++) {
+		if (msgs[i].flags & ~(I2C_M_RD | I2C_M_DMA_SAFE))
+			return -EOPNOTSUPP;
+		if (msgs[i].addr > 0x7f)
+			return -EINVAL;
+	}
+
 	/* Another master may hold the bus for a whole transfer */
 	if (readl_poll_timeout(i2c->base + CS75XX_I2C_ACK, val,
 			       !(val & CS75XX_I2C_ACK_BUSY), 100,
-- 
2.53.0

