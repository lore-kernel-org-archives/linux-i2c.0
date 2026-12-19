Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720125;
	b=KakcWfQQnr0Q1gXILvjlRYMH1+VSPE3ZXKw3Zyj+Ug9ngl9mJJLoEkRVOVFRZTPhq+hg
	 g0TWD7cP7KF9S1GlL1f2qoUL77KMaGgxoIQ22F3jKSjayutRDrmEdgUwCK4qUtHwmzfwG
	 g+LKnQ7wcpHtEi/pBiy/ixoBj3hmDXeJGo24tv++CtdqRH3OvylVqTPiZOn1DemXlROu5
	 ctyQow06hHliH3K1pcrYlNJ35C8wVRe27bbrkxV4BzeGoVgMn/XqxG6id6/cX0jLXNB9U
	 j7Gxkk3Dfj43Hwr2vvVltbeqzHJUhQBOgnpqJa9j75uqftOYZ24vz/GEQl8JddIg1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
	b=PDhWq8PXuZc/F7deGyRFoQqGvbpIP9g6V4fwlfCsXyqrl6GVUJsVRRk1/b2lVn6NWLbK
	 ef5lWSspDZVnAreadshMc0mnMyqIRDzaMf4vI+i/WmYWoklCjRBzh5BbGl28KkZ6j5haC
	 aLeYHOjYP7kbQmw1v+9qdG9sNQMn7oT0wUnSXSA9qXQIyAdMmKJu2SYlYwsOTrGYwoI7X
	 BwQZx4YY3jCIl75ojooPe7ewAFIayOBeZC9bECjsCYx/Et17eyAjbukdmHvFdsfjg6Lin
	 JfqiSAEW8+FM6FYe8MODqlTyXMhNdYD7th1JvMHqJ8EJUxYUuwX5R83FrhKQLbZzIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A047606A6B8
	for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A047606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-475920b9ca2so1034337fac.1
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720125; x=1798324925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=z7RjlbX7B95XCIxXhbOBdL/9CBXbiunGl//6kVGtNGTQRpcwuRfcQTsDGh4w5uDiup
         74zdBHkeX2PbzilFNzn16uovbwG0lacopEtFcZiE8WFTmkVfGA/ZnNZ9NdmzbnobzOL0
         /H7Jqufzb+aRzYQaRBIuyvbzOoL7guPbzWPELgNG/yjP7C3MUDNfkudyeSx5cCi5SMfL
         +MzhyowZsiLJWhlTdbiAy8l7G1jQ+y2h0Rqgy3rKEMBAN/mUN+VJkxswGen0ELgKqruD
         mcM1ZYAoRzJjpGeyviuN/Myj51TcGxFnfZ3kFYVSfcYzbYtEtuovAl85lZZ4dX8dro3N
         oxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720125; x=1798324925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=why4BZeRt0BI/KO3Lm5WkeqjSdUlPD62K9KbXBhggptMlvTRTJ6Gin8zFwgcq0XIhJ
         yoCmzsyRJaRlF1ByFGlH9Yp7cFceW8A/u9MdWTX0HiTLriEsZC+QQ6cTTmwwCbYJrZkj
         4kk+OqqJQ4SdCdy04TevSJtjiHnnkFkn/bGZOpJdEeV2/6CX32QMlZvXWSH+Fsda4eEj
         qnyIMtpozNCqZOb/n3Oan5ef4WAXlpo5H4/HA2gUOuHGSxEXzKJTuOaHavR7C3yt1rhQ
         xutQhhWdMNUqUcT+zBfPmcKm5i/EfJ3xI6bHy/4Hb8MQ+k2g/DDnAbuzz2tISOG7P8mm
         wzhQ==
X-Forwarded-Encrypted: i=1; AL+hErH0y+YukOCLOxvwFLQ8g0Wymee21L3OB1ymgSMYBBaH/l4LwSATLzt/5gxF4D+tMptyDyTq9F4HhEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqXsFtbne5kG/nMGAIBgYursWHho0BaLFtfHhuZexXmEuLu3g7
	BB0oPPXo+h2GUSE+9SGoQDbnfz5Nq2poQzIaV+q0NI1MMBI02X9DcUDW
X-Gm-Gg: AZFdTZdxWizrd6gjPMzB5CTQVi4NpOqTd3ozAhe9oIcNTK7GaA+APcEtyW5IxwauKA1
	/cH6Nl8kJHN//Ewnlw6POxeyl0dlE/GyN6PIhcSXXHHbrMxB2ugsZcgLKI1VPxE5xN0DY0/a2MT
	J01CRkXJyHr1FQ1h2YHPnK0RomLCiHY6YOSlL4nnCdC3T7nrUkRkF/1sDWqGDrpyiOtD/UGZ9Yx
	/cyWeNxFQbSdlrObAoTRPWA8+poyQh2qK90jJBFdObjUFkvOBUnvRS8184bV/mehFwUto5of9Si
	Q2uwbbzu4rh+77Gq32Kj9pL/uLdBYo0WL/IiA9v0SFwTID7xL/8EvOv/sR6n/p6XQWG/xoZH9K6
	ZJ/oqx7CVBmVGkqw5eW4fkfTObUU1lR39lBgzEaN+u/yHmeyAzCAAwOC069bFm0yJPytPGGzYpw
	LbdbZzasdfn9yhHVnAe2DCR1C4SoJ0i0pfvFpiB1seifajCMpwBTD2d5gBPQeRuunGoCqqoM4RV
	D/UyWoAiZc4PtWg1BnVsH8OlqRcZc1YsKTrtVBHZLDHc790fq0zWRoNJ7vtqC8NuXfBGorUHwmS
	ovnB99i/3Ktz87PdTEzI/YER/u3qjcx93iNWX26V6KMk38moFkq9h6WKGRblBFDaO6r1umDpzgg
	JJAPQSMWe+OVXmVPgu3G/STAK5q9QQ/YLIMAfE89jLRq7Y1FU6AvkWXUrZmX9LYY8FrkO22CV0b
	jKCnw3XCy0bKn/mFPpz9zAmYSaGRNFDzHce1OU6TZ37EZ82Bz+WoC/kszosXDE/4SmjX3VDcbET
	BMC
X-Received: by 2002:a05:6871:c017:b0:4ad:5c5e:5e78 with SMTP id 586e51a60fabf-5126e437ef6mr1780659fac.36.1797720124694;
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:46 -0700
Subject: [PATCH v5 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-15-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-arm-kernel@lists.infradead.org, 
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.17-dev

When a clock rate increase is vetoed before the controller programs
its dividers, ABORT still enables the peripheral clock and rewrites
the tuning and divider registers. An earlier notifier may have vetoed
the change, or this driver may have rejected the proposed timings.

Reject a zero input rate before calculating timings. Reserve each
validated change and track the input rate covered by the dividers.
Only a matching ABORT can undo an increase programmed in PRE.

If another notifier compensates for a faster parent, POST can report
the original input rate. Recalculate the dividers if the result differs
from the rate covered by PRE. Keep an enclosing change's dividers in
place across nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-rk3x.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..972378aa4ab1 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,8 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that reserved the divider settings
+ * @divider_rate: input rate covered by the dividers after PRE
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +204,8 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long divider_rate;
 	int irq;
 
 	/* Settings */
@@ -932,6 +936,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (!ndata->new_rate || clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -941,19 +948,28 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 						&calc) != 0)
 			return NOTIFY_STOP;
 
-		/* scale up */
+		if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		i2c->divider_rate = max(ndata->old_rate, ndata->new_rate);
 		if (ndata->new_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata)) {
+			if (ndata->new_rate == i2c->divider_rate)
+				return NOTIFY_OK;
+		} else if (clk_notifier_is_prepared(&i2c->clk_guard, ndata) ||
+			   ndata->new_rate >= ndata->old_rate) {
+			return NOTIFY_OK;
+		}
+		if (ndata->new_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata) &&
+		    ndata->old_rate && i2c->divider_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

