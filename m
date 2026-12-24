Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112081;
	b=WR2YTQsdnK+IwKkD2l+sU5XJry/4eEmcCCUX2wlrCM64yWeHgKZwaFpvv3n8LERBJiyQ
	 xssCDWZvR5sPdUWkehWrIy0mYDGOqkQ+DarkfEugcaKaStLymstN/dlLlKEM8g2R0wZRF
	 UaCBaRFZM2K4dobGZZluTkZLelptXmob6bXeFNPsrJE+T4aQEF2jGS9Uez15V0ULGNPlI
	 6V6KYkoJ5cH3ktN3pnaNZPOZQa6xxbbHpzXn8JzdIuW6o7WBhZhgYhUabCA2kqtu4NRN1
	 arUGffd669PDT448uZWY39YPjRJruPc0COoPITOerxBN2FNt4UAw22jtxP51AIMfEMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
	b=jL3RiTNHL7zyiWLwJNf0N6WjscKEtFg6KKVjkX2w2fbY9/BoWbXpRPPjJsnHusvBnANw
	 lJlf/VnmyyP02B7gUFrXLSRr9E1wjeDIRz9j7YUwCZRDM2/ZdYDIHJl+HnDo4HzuulPwE
	 I/dkyzKoUQnv2CqBQBb8tC2DNMzBZlg6kPO98XNmRubnz20rEJIT2r5hzRrAuDf2zlccs
	 rszdT6JsJJThzc5Nop4cNT3/Ua5y9xvoFGB7G8ZD8ZJj/4GjkWemUBUIbc7lPw1WbUQJV
	 zWPOdyuLYiexUS2thWzJtmkdgzKrJC3qKL2kT7Ys6uREekn1hrBmw5CIOdpS1QtEj/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqy8EjU9;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C30F606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C30F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqy8EjU9
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1271402a91.3
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112081; x=1798716881; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=Lqy8EjU97F7EMe4KCQPoo9kflmwKz4r2GYnwEbtu3jdZvD4JlGIy9Rfm05kXzLExW/
         BQVHWr2HUDc4LV5B+4O9aAill2ldTgCGLSV2NX7GV/hfESJsbIm4W+vV+cAAb97quMZU
         BKMelYWy8X8Dtt/XAWTzsKa0zi8LDmpTVL3BrL5v4kSvCLVyTDsGb12lNZDDgfxecoQU
         24oVzF4ykL1W5W69+NC9MN/iLMnfV9PT6WhDlrMLh5im4ITO22TR7Fx8kSt8uFHxpfiO
         3WCBPFPZtFvQFHpM28Bsg1kh82irY3GxLOVom7lXglwu1OEjv51JeGpe9gFANEEofBlY
         y1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112081; x=1798716881;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=zfdaWzKQxs2oQCKrxRSuYKqXuOteClnLZr+WpI+EYLeeZeyE8KaiJRToNUb/zN7JeY
         PcUwMSBTmxvwHPItFHQfGAH9PNpqS2Znje4Z7s5IzFIP8vK10hJI1q0Xz0ZiKW3hxThl
         FOzFmRAGD0m6nK+KtECqveTpzZPeSVhPuxlzUhFtpAWVUUsSve4u/JhGe+jIsohmVs/Y
         kE8Rx/gaA4KcWQg3XmA5XAynvMzneEb9PHc+cjHhH/jvF1WKvFRripBCM6musqMb3wgV
         v9S+drPcrKjYdaUUZKh6zSMnnTa5RtOX1RyYNDuu0To3eurbE2VtK+98I7Fu37yelEqn
         DfTQ==
X-Forwarded-Encrypted: i=1; AL+hErHLPKSpz+IYZGbs9TOyfVEL5MydJmi5BM1IcbOJtdxLFKARiU5y0GH9SNKxZD3rP4dOwKJw4RefoPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEQL1WAbxg/er9zspOTt1zV59yfp7brkYEXoUecm1S3XB+xogX
	ki1P9UXM99et8W1JlOHj84OujXpGob2eGJf7FixfTHSyiiN30CZFs/ADGyGlLuCz
X-Gm-Gg: AZFdTZeDyUuj90NF+ezu2R9+U9LNqAnzJTcwQiCDO6ANckDx2W7slAYz5d5diCAG091
	gGLpcR1VotC59XGscj6ZI+YPPxGuThtdkyQ5fve+QcxKZ8ypEBYNFveNRHs4INWzjJ8TqCjz8mD
	C225lYKH1SLKZlHmuyG5YeiXFd8lZCXSjrIyTJ77roCyRGTXQGVKNddYJw/UNF1CJ935YJrOcaU
	AwsQHYJ7H2G7AvgrCqCHAB7+pUPs770tA+T+wypyQvlBewrr/I/WI3287fv3nqwhdBidwDDacmO
	EMp1jgSHH0UKLectyOKaq4LWEffTxwudaicjt9hy2DgckEhG5VYvI1gcoOSed5XxmrPJuyh7nYy
	GnpDZ/6zNuKHKpKE0rKXgHwZc2ktTc3pfvzU5KV5J5NMmhmRl5TdItf6eNVbXQvgWaTM7nSKYLC
	4/hvAYcg0wCMZo+5tB8d1iEn/F7Vp3Bl6I5KTWmjcejRuUuJG7M0/+I2yxlFCFAqLG4lVXo6BfN
	JlVIJkYn+hd7dXtJR1kZuxvjqBvwmmdyEVnUbSfn1vv4X2940jFO76GeqgyzcLFrHPl80myZ2og
	Uo8IBd9mCWLnAn5R/sAENrngccpVGpHt2pj9QdURIY6ATmuNAJpWHzY1l8fJ1Ww=
X-Received: by 2002:a17:90b:48:b0:3bb:ac6f:48bc with SMTP id 98e67ed59e1d1-3bbbae070c2mr6320855a91.0.1798112080617;
        Thu, 24 Dec 2026 03:34:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm26092905a91.10.2026.12.24.03.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:34:39 -0800 (PST)
Subject: [PATCH] i2c: microchip-corei2c: reset the controller after a transfer
 timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
 Daire McNamara <daire.mcnamara@microchip.com>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:34:33 +0000
Message-ID: <179811207303.3892554.12145876467182055640@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

mchp_corei2c_xfer() sets CTRL_STA to start a transfer and then waits
for the ISR to complete it. If the wait times out, the function just
returns -ETIMEDOUT. No STOP is generated and the controller is not
reset, so it stays in the state of the aborted transfer.

The ISR ignores STATUS_BUS_ERROR (0x00) and STATUS_S_SCL_LOW_TIMEOUT
(0xD8) in its default case, so a bus error caused by noise or a slave
holding SCL low leads exactly to this timeout. The next transfer only
sets ENS1 and STA again on a controller that is still stuck, so it can
fail as well, and SCL/SDA may stay held low.

Reset the controller (clear and set ENS1) on timeout, which aborts the
transfer and releases the bus, as the driver already does at probe time.

Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - fee465150b45 ("i2c: aspeed: Reset the i2c controller when timeout
      occurs"): reset the controller on the transfer timeout path.
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout path left SCL low and blocked the bus.
    - 98f2e9e6d6f9 ("i2c: iproc: reset bus after timeout if START_BUSY is
      stuck"): subsequent transfers failed after one timeout until reset.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-microchip-corei2c.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-microchip-corei2c.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/busses/i2c-microchip-corei2c.c
index e5fa28f20228..110b95a6aa2a 100644
--- a/drivers/i2c/busses/i2c-microchip-corei2c.c
+++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
@@ -412,8 +412,15 @@ static int mchp_corei2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 
 	time_left = wait_for_completion_timeout(&idev->msg_complete,
 						idev->adapter.timeout);
-	if (!time_left)
+	if (!time_left) {
+		/*
+		 * The transfer is stuck, e.g. after a bus error or an SCL low
+		 * timeout. Reset the controller so that it releases the bus
+		 * and the next transfer starts from a clean state.
+		 */
+		mchp_corei2c_reset(idev);
 		return -ETIMEDOUT;
+	}
 
 	if (idev->msg_err)
 		return idev->msg_err;
-- 
2.43.0

