Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678461;
	b=run+qSwBxtJMayQQlmSyFzVshwYmRzfoS3VwCMzYaoJQt5weXu7KvnTfha0hqT38N4m8
	 dtMfO951XpXtXK43pg+ZlHoCTBFFaFyM5xrw30XDXk7at1cTyPtUn9C3wQRuRnYqEGlk3
	 jYxTXP34oWebaXzZqaJAj3U/gwzQWnUj9mROyVQxhkQRMfMu9yaoNnHta9iWiE2u2Gy2V
	 wij5nqKGylG623Gwg0g911V77gn8CXEaQZ7eBt4PAwkRHg0i3r0yw2wiv7jGb9cGGyq/p
	 0USTEyIW3X2Z5fyE/QtNEYsLS1s5u6zh2nphPB/twL4UlpEbATELz1+lzy8+HSKGIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
	b=lHEnWfZrFirFYZAuknVzZUf2KiPEiHZGlYkXRSxQp9XxTLL5hKIFkZf0bc794zHWb5f+
	 53YVg4W7APJoqTCm/M241KI5sc4mIPifMt/j/ZBZ4S2sXOCy3dAbCVB/aievOZxdlxNq1
	 pR3BAPkihiXdY+uco9jJa2kxc6K+RjkgodgVmJawzRR/GPtUDALoqkmho6Q55HhFuWAh0
	 DYP7bAgHjOoy6tZr5tuzYeMBiE7mg09YKs2cqKdVvh+o1p03SUe5t75r6nu+eki7a0+WO
	 EcRFBdzIAYLyo4+cvudJ7T3IO7EAA2QiQeoE5UTi87XXikbLFUsqZsslYr8oe8sT9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZPPjkOa;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDFE606A689
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 00:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDFE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZPPjkOa
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4611558b6e.0
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 16:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678460; x=1799283260; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=PZPPjkOa5tpilI2AxSz1Q1waNnKi9RUeisFDwi/SWs8L+eFS0o+WW9wD0ilJqlqbkI
         Kdycsk4Tyh0cd0bo+J6iZu8i0m+T2fzBPZp4RF7BN/0qfFubLosVpU0i4hgRWYPnabXW
         lNnyyhc98+jCbpwVOUwRLUfHNU39zLF1FBqvimbQe6wwoU6d8jjglyteru7M/9qrz5Nr
         OlSPTCiCwabJ8KRgjpLugxz6UpAWjSfAKTf+oNnWGVS/BQjr6qBvNJ8KKyMxmftXkgao
         bteN9qx/FwecabhHMSa9IK79e9ag3BtTeZu+xnsfQ+y50pjbXbVxysrrgh/m3aY8ekzL
         6fXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678460; x=1799283260;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=J/d7goCez93d9XHfEtk37t3KV2ZggQRg/gcdJ1LQr1hX91BuznzUgAZTff6zZ4p/s9
         u55AE7THW2GmEdUhmIedtd+Ep/SpTMt5VEgezj2Al7wwwphA8U6GNzP0GkXib0T84194
         Fr7gY3cbjhnv4QXp8qskAMFngG6vfUUvz2c9QJq/A/2j/480z3+ULz8sRNsuLa+6W5zv
         s03dlzQFOasIMWuolV6M1ORMXY4PzkLajcOUoX4QzZR7rDn2GjLZ9+NQOHStCA2eunJS
         woIlbu1qkz6WSMrhxC4HB3AEmZBTg/Tkx5L8rYLrHZRkisfYER4oqmUm4jsJurs0/38+
         0n7Q==
X-Forwarded-Encrypted: i=1; AL+hErF7FpRCveYnRD1GG8tw79btlvryIAxfIl14bIaVnguqljo+wpJU79NOfyZ5GMHIAAwHMSM5LeeO1tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8W7aqhsz/xO7MAn0x/DFfS9DqPoHzzyoAEgA2PiykkcPE2zxH
	3QZ0R7tAYm1nQV4XRYIbVhwUlhPlsO/3izQIRM6HCjYf2Z1KZZcJtgRV
X-Gm-Gg: AZFdTZcCEOfperX0uooBCHcvoKqgJaHmCkHq8/i6smu7pGPBHQT/D7ISd8TG2u670/d
	I/zEJlE0lTP2rdc47b4G2yjBi0qCrrZoUs6UxGuZhvS0HIsGP25ECIXbFrUJ8tyqLXsk0Seo3gj
	Kr0K/iBUk4M7RiutWS9ZKG7scxdi1Xd2OL0K4KPmNy13X11256kWL3J3GGZl2pR14VtXQS6ZwOa
	HqITNw1Ti/BZIodLZC3JgdHfk/uNZHncDi6cxnNXC5YXPFB8O5TAHcePWRScKv+vGARhFFL8k6a
	FBVIafyodIlTqUtnGKpw1FiRdzOJOXz5KBw/b0XpUv/uc+HlDFm9N1SGmANpk9+e5loWdEKN1tF
	GGY+JPdbwcqBXD2PS7O02dWmEpGke3tuwpas3fG/zTODMrXO1lBKlKfZfp+2l94qTjZIDGKzlYl
	eooQM9VSrvo5th5ASvtlS1NIwaAObGQd0H9zuZFNp6xkgqRs0WxRLawBsywV+LxF6vA12S8k0+Z
	KqBTEYDyYnpe7BTJhrD7SJ07fBXcfLZqiGD7wc2iApNPqWcMxKCG6/l7i0EytkLAybYQyCqjz7d
	GHPQlyuG4KTFSPTTlfu4+pK6RDDiG1qFK80H0N2jkPqhVKxtFeSP7AkJTLqQ7xGTS48Nut7BJkW
	DFZib2FhqtELaZpwj+tiCldsJxo9W/AVkEPdxy7VGgtB2GS4vXVk85j9iwRfsuP7v1Ce+Bb1ay1
	86metbaknFFktZqneSAvRviCh1pi+47G3apZlWKKpDzxh7pkR6IJktnRlIqrArYwxm6aHesa3PD
	sg=
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr12461324b6e.66.1798678460277;
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:42 -0700
Subject: [PATCH v7 15/25] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-15-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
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

