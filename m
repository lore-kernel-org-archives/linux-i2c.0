Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383572;
	b=WekWitsyaKJqsg/HaxAUePBmQK+V4qO6mmlX33aY2uMPWCGwoNtlmAlpEMx/1HEPUFYi
	 DsDgofgUjEbdc56gcR6QFTNHY8oy6OFJNX7dKpeHlyr//3+liw8e1F2F6IWFOAvaxw4v+
	 lTJ6M++WGAviNr1BJ9IkpCFdDZwd1vdQaGp1Ar83ivBMdXVWkCbw0of6DJU+ey249HXea
	 EY0w95Eu2spEZcxRYwc8thYBr6FJzFqvJDPKLOss6G+tJ++eV39bvH1MYQ1Ph9NRxWFvq
	 LjTGOsR1qLa0kYCq8G7U1M7nzCDcgiMmTNzCAYTgL2Z9xijbJMuCuyOqiTV5WX9hiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=qNN+Ee957Vn5EiLbIHB8NnJr7nFeKen7ooQsg01o8M5jStwTjXVSk8naC5YbLzIx3Kuf
	 tr62XJKpkxZ6bmQjFY4sukDvN04YZ2U+f/U3kbpGcLW3RSD21+ZihwU29wkNZCBAeH8J/
	 kgqHdYa+JEQlZrZQXt23NtlYbb5Dbjid3HLq3rLB+opExjb4MLvXIo3UHAWYkcStOJwXq
	 ZcInaogfXqkjFITi4tyNGPS1Hhor7osqzcSc0sQjvrkFOMx+DTs7Jr4TuFDok1btFdUe2
	 dW8iWa5rwtBRP8QOr5rmY8kG2j8bR5jDqgwvuy/yrBu9pLzqvBx7ChsXt8X5fC8aGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D9606A68E
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 01:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66D9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4a451915d8aso825991b6e.2
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 17:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383571; x=1797988371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=AF0wgXEtqpjLeRwkij31g9zuODHFzyYXmgDspxQXq1xpOsm6Fn67Pw/NnMx1VrRSmH
         QaFxzK8LEVpiR7arRS/QqyzJAyOiZsbibMyyop7xYr0DqiAhHHlHVpy7qGbxqKbgBUZs
         80drp+f5oQtF6F5FHwlo2UuJLoqTSeb8xip0sjAYumcqu9aMARd0gT6oQ2zb91df3oN6
         BeWvP4adfFcGAgP7BAOYz9l2C28P3MJfudhM/Gkmy3UXO9L0g50sbHPo+Mctv6NPFjeI
         ScB8Hr+19jy+b5WnWy2qqMk/51yfiV5/dTXRSWreSp+8YD9ubaPiuexqnTo16Jd2ociK
         IcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383571; x=1797988371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=YwqnIp636V0W5G+nT7NM9N0RFMf0Z9DruLLUEUaNut66Gwl6uwr1QKwtIL7V9t1cGf
         k1C3z9LlyV9uGXCQjCM6E8SjNsakLiP2vsxEQDxm/5Vkiwr5If3iihZJPMbL52tm8EaH
         xRKqbgyl2qgjQ8ZbbBzMdysAcCJrGybrSZlv9xWgdpNK41AVc+8LRwj8taAbdHiPzkeM
         LkbKAl5eh+c/+f9NwQAbar1cBT6LrwnnyIMRTS4e73vmZzYnK7wkZG8uJJj21qsZ21U+
         ohqZq2/fLOcgYcuFwPskRyugrEAt2yYdGXK21bEdaF1OS5r2ouu3rBOdpGsaEgm6MYet
         tBvQ==
X-Forwarded-Encrypted: i=1; AL+hErGPAHqZ3txwGa3+Hz9T7Zd3dvqfGCv9ATmgWPk7TBRSGZfv/nBBxJa3JK70O+tLCXQVwKKXFNvMHJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZZkTSHch6+v2fwyW2yoahRs9JQaIJXjPI1UjA7b6ap8a8PKv
	pDCtJh8WBigYC/lO+7+0msv0rqni9jIaPtE65d9GdAa22aonZqW1nFUF
X-Gm-Gg: AZFdTZfHHthnHZEBM7Enw3C53Ei9feP/841zCZ80TTXsvPTxhX69Stzt44FWKetthIK
	P44VSLVvMeDYcZ2kk0mgf+0WfQEWVpNIE2z0ol3fIQaaaDliv20JpNGWThbBexYbhns1J3X3Qg5
	1FKtnFKzKcuBwMwfnYX8JIi/j2Lgnum+GTsGcM63nhB84vGIl8JoJJnxSSvThE/bpRoCXLdshj5
	sKWAGtYw31QeNy9xvV0pWXxhKZnx00Xgp+vw66evDz7l7zKMbqaAoDtLCqVuB5BKRdOvlv/XOOV
	dielS9dWR7IeU9JrP8Xo3RpThbkaJZVfoEjHVuIt+SzH3rQh7Y73bKX5qUfVqJGpnSrb/HvtOUj
	XYeUF4je9V0wrioSV+WskxK7BUIC59Qsw3f6oIxEdK8uPb1lLPKEdudMe+BqVsdObB/W845wp9H
	WP40f+QVtM7/ZPgHkH6hO1O96dr5k0seY7lOBdzYyEysLHsUEzRAmqMaKbYDxPqOVeAB08NChmO
	8kni9m9NBvPFpm+7ASCdTb7eOKfe7FlsCcJxG2Z32s1mI77V9wWaWaBz5Z8nZYrneP3mDV00dDv
	XuLzC+lK9qmI5aC+N4luXPBOW4A7zSSafe2AosngD3/8UMhCDMPnXXfkNz86LUDLsEsqqLrUJtz
	9C7lq3OX/Cn178rSi0Jy+GyejuXJktkG7mapK6qrN8FVm8r7UU8vW6FNWbPMYUXLzlxmReqB8Xj
	/0ebYxtr14fQ9V6UZSy0SmZElCCXEPReRIUcDSA7w2XcraTwf544JeMQS5Nll5k19yVvh4JZGiS
	Aqf
X-Received: by 2002:a05:6808:518a:b0:580:5039:81da with SMTP id 5614622812f47-5824260c053mr553249b6e.13.1797383570912;
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:24 -0700
Subject: [PATCH v4 13/20] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-13-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

Record the change only after validating the timings and before
programming the new dividers. Restore the old settings only for its
matching ABORT. Keep an enclosing change's dividers in place across
nested notifications.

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
 drivers/i2c/busses/i2c-rk3x.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..7adeba691168 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,7 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that installed temporary dividers
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +203,7 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
 	int irq;
 
 	/* Settings */
@@ -932,6 +934,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -942,18 +947,24 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			return NOTIFY_STOP;
 
 		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (ndata->new_rate > ndata->old_rate) {
+			if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+				return NOTIFY_STOP;
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
+		}
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&i2c->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_OK;
+
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata))
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

