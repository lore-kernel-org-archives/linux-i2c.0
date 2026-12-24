Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112017;
	b=BXPkJmcBp8pDjHx+pXzFPjX1RhD+JoM2b5F/xTfvurKb7DXgBDHxnF8ctH9s0os3rdZC
	 jnJVvDvpRwDYKxwi3KQvsiXVTJImwkR/u+y4bRLkY2rzxmQ6Sh6W7h8vZ24X3jvhDs116
	 I4bgLchi0oS26PT6gOMkg2xOOU6p3nhHS+hzid1/J96U6WCLnWfg9B0II6FJsNywDfa4i
	 0kokFDzKhun/ToM9BMKz+niMWUGJwedSaof6h98eqRf3MQjn4nOX7BQpyOCjvsdkoJXz1
	 e9zeMiG0xPLkLU7Csd08mqFmcMzHLOUmNIPStvYUgPZ8voA18lJf3pSzN/5tmXfS/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
	b=eHENd/ug+8J9D++YtIlGYc25Iu3z9VwzmyZbG9sul7ztmDJRv4qPaFUaZKlJh7OgqSkX
	 hfKMRM/DQaPF0sPhhwcCa6H6eeE3WXYmQ+mOhuwAi5pEM778QIT0gBn+Um05k98yDpHzg
	 mQJ47w/XQOYWdpYnQ26ZGj/6rNdfVv6PI+T9cGeXrxXltr9nGRvWsrvoGjdXBV/rOGnGl
	 tf6qqchZbtKsrLthCej1qD6Ib4Vx+ohShJ2llYU8r6IxV8WHETtm5u0DiobR4jPHWsdJf
	 8BrNCrV9z2Om5lUZIMke8y3rcGKrWKqHVmF8/tbSrfvyNSbser+Qbf6C3yYLsuKEXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2OejW7r;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB02606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2OejW7r
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f5a03b2257so19945095ad.2
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112016; x=1798716816; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
        b=M2OejW7r8DrSdhkBmt+O8toqOwF0lSaw4sLTcZYrwtPEeka+5YIJhgQ9p2cyaYKUiY
         4W9qYPgb+7aydC00gH3tWcd7wyfMMVjunMphsmsaUBs1D6s9bIAllOD30+4v1cLkVZWC
         DAsNHuUHbvF9vmSzZlKnk7OaqUqoxemKS8ZVIdgzd+dQEu+qTItYG+FTuQQCDWofZfO7
         wCDeb6Ta9kNIDfd1VlP4XiKrSpmx+Oyo/gYoCoORDL+2Jg/ndGX/tYFwD1EM0uRh6Fui
         8lLF3waANnU29Qe4KDxWqRh36P3JHxrjcX+lbGI4Tz21Z6mWP44bCx2C/GdDnRFzSJ48
         mSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112016; x=1798716816;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
        b=bNkfbfDWFLCrSh/h4M6Evr1G69FhNovIq+rTkmr3f6NJai2speUoh+TgaCm6ntQ1Yw
         gSKmUtROfCVZCFVuXTmwCf/l3eT+610ESuEKsMA2UE4z/V8RtsU33puZsv+1r/C97j/X
         zxSp4qPE1Dyu70p5rXosrAtF8p5NcrFEcfNsMJQdWiooilgu00XlgYT14EUC/+dtXHLL
         v2nNETfHMShygV582jlljxsT07KIUh3yeW4TjaB5yL8xaroAL0dtYn6reRSonz69nWN9
         eBOWAAuLAJVNcRyUNY6zVtix0ouX57SGjcNyARG2GWdWu3coiqcQADEdp8u6RoDjOK4m
         SXRA==
X-Gm-Message-State: AB4q+uG69GxhVjT9BojGDZXR1vNQiR8vLM6AuxcBnAob+N1882Oi3xRr
	OHSdDEi+/pIA8kpfUflxGqkW3l3z8KUFWWvnnlxfGfyAYjjmHmDO8o79kMDVVV4B
X-Gm-Gg: AZFdTZdM2uKn9Tuq97kUnhT26Z7+MrbPa22UFVZ4BA5nX7628bwQBd36dZ68XefbOln
	xzItU/uAtBn7P5lyDnE9YrU6Y0ky45OnxdDgjewoHeZdWS6vvier9XH9RcmQnCFQryQ3QXVApW3
	6OW5irbrrpRsnhwaK9H6+PJ12parPgY/VPlcviMAibr0j5rC5x1yrWTQxxEz6kSzWQ+DCL6AJT2
	Hs+yLDsEjxIKKhBDs/NUyclNtZA53mo9Wef7U3apEtU24Z71ucJRvBequHviZw4zep9bXdVNR5T
	aoB9TH7BDOFSwK6pbNHOi8IhAUoKqJ3iKG/llTZW+Azi6aVU4PWoUbLDiwN04a7FG0y5NiK/3SQ
	pZwArxImMxJeApFqDnpMSvqEX0FvzT6P+U5MyKnBgU/JlwsoCv9DBMpC2SdJVmQy+M7XJ5czdAv
	L/R1V+KmA1HBza0LTxK1e0N40mqhvPXl8UKblhcyQV/lTdfKr5icmT5pEIjeqG4IDlA9ITC6B+Q
	WJEf7yP8h2MSyyIlPtWpAseknzBLoIQUcQgi9qUPE3qqWrzeMDH/limgHjHF5jOUYa08ODHKUyX
	BGHFePtQ386Se6Th4+EMOR8EaHJXCIq50cdOz9v9cGwOQdigXd7YYieQb2XcRw==
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr87022365ad.53.1798112015876;
        Thu, 24 Dec 2026 03:33:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm60808325ad.18.2026.12.24.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:33:35 -0800 (PST)
Subject: [PATCH] i2c: ls2x-v2: Generate STOP and disable interrupts after a
 timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Binbin Zhou <zhoubinbin@loongson.cn>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:33:31 +0000
Message-ID: <179811201139.3891902.17128781965439826554@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

loongson2_i2c_xfer() sets CR1.START and then calls
loongson2_i2c_xfer_msg() for each message, which enables the event and
error interrupts and waits for the completion. When the wait times out,
loongson2_i2c_xfer_msg() just returns -ETIMEDOUT. It neither generates
a STOP condition nor disables the interrupts, unlike the error path in
loongson2_i2c_isr_error(), which writes STOP on an acknowledge failure
and always disables the interrupts.

A timeout happens when no event arrives in time, for example when a
slave stretches SCL longer than the adapter timeout. The controller is
then left in the middle of the transfer with interrupts enabled: the
bus stays busy, so the next transfer can fail in the SR2.BUSY poll, and
a late event interrupt can run the state machine on the old message.

Disable the interrupts and generate a STOP condition on timeout.

Fixes: 6d1b0785f6d5 ("i2c: ls2x-v2: Add driver for Loongson-2K0300 I2C controller")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout path did not generate STOP, leaving SCL low.
    - 98f2e9e6d6f9 ("i2c: iproc: reset bus after timeout if START_BUSY is
      stuck"): controller left busy after a transfer timeout.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-ls2x-v2.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-ls2x-v2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-ls2x-v2.c b/drivers/i2c/busses/i2c-ls2x-v2.c
index f99af3fb8a96..7e4e34b2d3f8 100644
--- a/drivers/i2c/busses/i2c-ls2x-v2.c
+++ b/drivers/i2c/busses/i2c-ls2x-v2.c
@@ -381,8 +381,13 @@ static int loongson2_i2c_xfer_msg(struct loongson2_i2c_priv *priv, struct i2c_ms
 			   LOONGSON2_I2C_CR2_ITEVTEN | LOONGSON2_I2C_CR2_ITERREN);
 
 	timeout = wait_for_completion_timeout(&priv->complete, priv->adapter.timeout);
-	if (!timeout)
+	if (!timeout) {
+		/* Stop the transfer so that the controller releases the bus */
+		loongson2_i2c_disable_irq(priv);
+		regmap_update_bits(priv->regmap, LOONGSON2_I2C_CR1, LOONGSON2_I2C_CR1_STOP,
+				   LOONGSON2_I2C_CR1_STOP);
 		return -ETIMEDOUT;
+	}
 
 	return l_msg->result;
 }
-- 
2.43.0

