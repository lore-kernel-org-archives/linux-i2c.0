Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214665;
	b=ybc1k2RjYmNgzxYsMbpP/Ix+uTcJdj+gnC58q9rBV2OA3LH3o15B5LGHfkHMZ6wZB8Hb
	 vT7Z3eTgIVBIfNcntUvTrJ0LjiiLhpDt6hzNRRVm574YfJDUMIkCr2u6vtTKR69axV2jv
	 3BnKXxL8NCKj/SbxX/tWMa8txLZqR57pgmf9DuFNpbYqkw8Q8PJnDrmQyB+2yMKInYk5V
	 RP6BySyQ9FrV5g6+pPpqz787KXTmyW3r5Ttbb4Q3rDWuyij6VKcXAOXHj6L7/nOnKi1Ev
	 3VYSgF/MxE5sKiMtmgXA2zzcBMmhqu5gTH5OjPzPSGfGRIMTgSKyx4BG4cnmVUofVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=3aSF5jMDOYYdPJSH4MOcXWlJScIpsbMvcVmj/nJq/DpO3QMkpqwrKBfEn8fQS+oD1eAC
	 gFczWSQxzg/tKJZC7UQ0Rg3BuaO0Z1dQkkOHj02Y6LgOcyfzq+NiLU65o/hXrehWC5xyj
	 t+wUnKEC0RLxmjf5jgwH/FaJaeHqxTzbvyIDaIvFKUyFjCmh0xvuTyBthe30881ocmPkQ
	 /cd/nuuprjSv+UsIA0du2B/sp4VU23v+1AwAlAHp6BnQz87RKGfsCzGS0BbwvIVbyNfcT
	 coTWVHnm6aiEkruVxieFIFxRPn27p/oJcix3wJFrgQnyeHAXDOOnU5h83xsnAPQ3eSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59DC60A6F47
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 02:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59DC60A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71aea92f666so1767463eaf.2
        for <linux-i2c@vger.kernel.org>; Sun, 13 Dec 2026 18:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214664; x=1797819464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=KSwNO9THr2HdBwXdyCPyR2JxsowyAGlA2OUx4jDBTE48aPbGhUbxDwXXzMvUvraxyz
         OtPP0ulKkCx6nbsLeyZJCRakU+P0dRJm9WFG1WDIYaUsREkBmXkOqDKvqqlhVOhRj67K
         jp2lD8URp9wdtGuRnkTiXlULKfY2N6PLkBMulHi7pvwBQZBxMEMSn2yUNO4U9sr7wNxH
         TPxC4wn+ue3WP/zdNStBRH9D3Ben4Ii632Ty2k2w1GnmAUVGrllH4cauYsreS5cKlf+c
         8DCQTfUrk8x6Y4UmT9NUNwPFTijJP4V75dYik2NNrFyn2opEH6frdtWOh5FaqKmocNbZ
         zUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214664; x=1797819464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=1/kDkjtbUC81ie9PFC/TGLsgixGAg6nh2onAFVB455rTO2nJWWDEXYAiT7os5m88q0
         cU0e1X0wz1dpwA7omSeGpFgR0y+Y7Fu4U7Nhe5NibuowzNRzGQb/bZ0zZW6kZ158SUdK
         xLgmoiwvh3lnu6PE3cdZb26fS7puGmv0Do5RJXM68yTbFBzjs7rWktbhCTaHyTg2nPNz
         B770B/R7Q5/FW4fRMH3E5EimsZ7jFCcfpZKYZConw378AQcKB75qG7Q+J2RUxhEit3dw
         FCImvyGTlWv4oDzuaPyxZ8zzjGBecXRqxSQGUoNFBzUa4glI01Dym4OT0OCpxvacXIk2
         m52g==
X-Forwarded-Encrypted: i=1; AL+hErFPT3bs5mmeImDJVAP10NHz8R+tGt1RhrZHF4MlZgOHJvadsipD3jUVM8LXie+G8jCV50H01zqQvUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CfB02/lC0rslRLXu35lAG/xsxDc8q2Pu8pOBTe26NyV9efjgL
	lMF7BL9pPhd+GdadhJEzeu57lr67rYwGMvFmKHHHNYvX6s+2qk4TkjRD
X-Gm-Gg: AZFdTZcNrrg3MGCME6TYmI9BCmBW9XpCEGJh41FE8H4zQhrBbQ/UTS2meEh6PARw2H7
	k3ngcJ6N4fyNryFUFRrULOmjzzaOKOpd2b0Y9DVXomiZDuwmSeF8WMSsHAt/QNaq4Yz/wpeelWc
	g7y9II8gUVkY7EyitXw3CNr+mRSYsTkWQvs7qQPkJkB0wX9YzqgEmOGSPD6d/EBONXp0Ch5yuIE
	RRA67znhYf8euRb/x8eyO3mUl2lc/VkSpniIGFjMLOijcTC8o8L8fsNWlt2KidVMSnBktcE6uLv
	xOLI/27XpbEt2D+YHoWMNLck6oPiOacqCHLSvXJgQIpzd28BpQuCSgpXopf+oiqiCXBgKbtFJQs
	KRW8zSCvHuWS/0uT4um19/byleKzT3I9VwNGi6r44sXIR59ekYKevjo0v+TRPwJfBV1JK55Mq9n
	uv5DKD1bTCbQbINPo5VYJF8LKE4V/CiUjH/ZQhiEkSG+qSzIR1cK2nRyeQvpU3yWiVMqPmNV6i/
	oRNC0fl2yseH9nV7URlMQ+tLcD1DKwndQD+d9nnRmtFXKnbjfsNElr+nGhjZQAw6jveRnyzE2Bn
	bALe4LJs/peZk1q+CI4U3LfldjGaJhnRBYRB3JSbLUl1BH+Io686/CM8cDVDHgSgX8NRW+LA0Vj
	TBQmoBMiDPLUYGCfQaa1g2wyhXhiJjo7mjAnA2UG7q6/BHaqiDY2uYKGN6eC9KuiGp22oVvcnQr
	NJ3b6T5uFZf+ebPGLwTflJp0VOdZeZW6h7uqfHb1sRuam4mCS+/scu8FiRgPer2pIpacgT03CHE
	38=
X-Received: by 2002:a05:6820:2016:b0:71b:7deb:6531 with SMTP id 006d021491bc7-71c623939famr5296834eaf.22.1797214663706;
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:12 -0700
Subject: [PATCH v3 13/19] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-13-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

