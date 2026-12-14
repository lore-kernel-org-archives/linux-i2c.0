Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214662;
	b=ZRSuGs3VeI7hNG4puBN/ZjKWuL7wxtZ7JcBuV/KGqIOe32NjtGeGSEz8YjybCUDZ3Mw+
	 x0Vq4aHqSqiEg0T4rNOx4Wbq41m0al0L7glzFr+dG5EPHQw8fcN7EuMgEiRQ2owsTeR4n
	 jJwgYLG3aWLCPtMoLEF9fiKbKZ9YUHiUOSXnStO+IZDr7kGTwlIOx5VflHJag66zYZKax
	 R5lnB8r+8IGuyNsXTz5hMC5RpY2OJTkLGxIh+t1uVojT6JnxCVCT8HCy0rTgPXX30Crn2
	 HHSiRHGaf+rieEG/k8s7OCLKAFfylDOX2krSRGiUUV9Or9LF1gvUaUwZZj+WvnQlhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=;
	b=anaBLTMFfKxeWEtsp07A3GgBD675tzpSQjqVHpSAYR+7INt2qXBaC95ARXgwnf4mXJ6E
	 nxb4MoI8tJwdH/VAS8m62l2CGOug8AU+GWwew4JZD2RxAVJgopRySnH9V2K/Hrfz3UZLX
	 c0JJ2JGP0lNssJ79h2Jd8DXhFa6m94uT7MGvsxDGyBkRsGq1RyDLxE5xz0fOfYiPHzhnR
	 ubtI4HaR8vCF6o7WiLMPP/Z7pC2qyxcspiWPB3hxMz22jt4glc9+sQ2Wk4Osbss9R8CKc
	 KXzawuDV36oHOcwffW079555my6rh9OysSTM2EXDVg/s2+2UYyIYAob3yuSbZX5gAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1lFuMG7;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1136D606A6B2
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 02:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1136D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1lFuMG7
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso1098117fac.2
        for <linux-i2c@vger.kernel.org>; Sun, 13 Dec 2026 18:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214661; x=1797819461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=;
        b=I1lFuMG7WHQKpTCqv5xdq4S0fWFZ94WYTGIKHCrxDiH5uEd++XiFMXL8aN0W0IdhX4
         M7QHve/8MQujcTy9+Pur73aONvsKzspZhC3f1c8ErI2kBOXBI6RTHf6wG3s3yK6v6kf8
         i5Pr0gOX0K+qVD9PwHiXajqQXIrPRUD7bCuFH1AU3X1uZHZn0oMyU6m22N5a4Egbwhl8
         G2HAmFT3oCqMF5QgcsGr1ia1ERTtpaw5O9N1RnNX0fpF842PCs6ejGDXNkT72hAYWnTm
         eSxqcj70aXIGZmI+8AWzqiw9f4r99/xV8gJFaY69t/2pG8BDdV3BnBZ8mIvsnQ7YVIic
         VUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214661; x=1797819461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=;
        b=q7JJL1+zh2GXX3mVgIDwjxKnu9XdXZBbqMpK6n4zFC6Cp3RPRX1wLsUAFYyEG456rr
         6cFum/4d07/lcGA4KDzfSZmyn0b32i//STtKQgE+47NFvZKVNMyhHMiUd1rKoi7Lwbw2
         FUFDkbGZ223P+yF0AGIQl3SdmIjidqpSxVAhc8dPXhg1vwoqeA3/2GTd+S0QHABh2lEI
         HxBfx6068PJKfdNxzhO7Y3HNQcXSQBMGmIdjEIoYfRwMw1DsgF2RFyG6I16bLbkBYP8b
         3eqxkW5HposoMro4MWDNq9c9sKOSqUAiO8pAV164qiIRX0GPkiHDAyJN9npC7H/gSfrd
         TU+g==
X-Forwarded-Encrypted: i=1; AL+hErHfXk2gx11KO2+q0owpC2fYbeVrJ3nFe5Vz5iHg64OBsfZXNraCu7XZIpW6ziLMOsRMm8KQkcvKnGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b1DZShNPKtsHnnjVThTpJT68m7XTyhF/wyCgGRJPvxBbQEXIY
	Y6S3sWsdh24t1KloGFnSnoRaDFMzo+Tf2TIxAVYH4KzwKxVu+3XzdgNY
X-Gm-Gg: AZFdTZfzEMSvBtC44gPqDdEkYo4gWEMBzzaBKnAHSJ/yGjH5tecJIX/hn2JapILDwxh
	XpaJa9VTwYFDYD7Bg+kXEKPqnRzoGdlZSqHq0AHZKF0jpJ6ne50B1I0GZ4XG+534p6gvUSNNcpi
	JrAycjFPyCKaaZJi9MVrPz+t3+bQW39PpnOy5ReNbrI+vY1lYFadscK697P+sJ/B2XBbfug/l3t
	grViLj+Wb8mK/AGMQ0XQp+3ZfBRo9kEGGHcqf/7JKIpk/6SM8RkhspyI88vaAkz8FKLTMy5mQ2j
	ekRGduK/rHvmlwpsc1dC35tMcDs6Cj3BbfhkykaemP8jYyHju9u3XHLmAkHpRNARHG7cPKF2plY
	6rJF+RRSvy+bqYIsGR/BFibWjONRZV1eZiEdUx4GmK/wYufEribi/n5x5KSACSL5QLsiIoWKCSX
	djfNc1y2tbMCDPIZKOSPqo0w1dOlIu0Z2AkfN/41TuwBH56DV2syYtQOFHzBXb9K5XjPUyKhYgI
	zMSBisE/3GmIUqwF+RNwK3oFe8KeecuojsM4fylrEDMjzoQHhjuqIfUt0VHT6QnWkKFYOI5JLFf
	DDI3Sd7U2h8UrAMXtY2+UqtmihPDY1teOrKL053gqt7k15FTNez/hwOXJI5b2B6JET2B7XaEmm9
	5PEoH+OHUfy851PwGNcEg8L0eGWu7aPGkN/uybixbVj8KUNKoNsF43dCauctptR+MiXHccsX0NN
	/ajLzGS3h6TWVkZPuR7G4oLOoFO+gvpBlSSZC6dl7J65eskoV/3NPBMWcm6nsQKjpC4a/L9YItt
	AHLv++A6idW/08Xn936QdBD
X-Received: by 2002:a05:6870:9e07:b0:4ad:5cf0:aad8 with SMTP id 586e51a60fabf-4fe248c12aemr6221195fac.3.1797214660985;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:10 -0700
Subject: [PATCH v3 11/19] i2c: cadence: Restore dividers only for a
 prepared clock increase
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-11-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If the controller rejects a faster input clock or an earlier notifier
vetoes the change, the abort handler can still rewrite the control
register. Writing the cached value can clear HOLD during a repeated
start or replace the live slave configuration with master settings.

Reserve the change before installing the faster clock's dividers and
release the reservation if the calculation fails. Restore the old
dividers only on the matching abort. If the controller has suspended
in the meantime, restore the cached dividers for runtime resume.

Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 38 +++++++++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..36735b55c5ff 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -180,6 +180,7 @@ enum cdns_i2c_slave_state {
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that installed temporary dividers
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +211,7 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -1330,7 +1332,9 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 	ctrl_reg |= ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
 			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
 	id->ctrl_reg = ctrl_reg;
-	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
+	/* A suspend between PRE and ABORT leaves the write to runtime resume. */
+	if (!pm_runtime_suspended(id->dev))
+		cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1360,9 +1364,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1371,28 +1372,43 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (pm_runtime_suspended(id->dev))
+			return NOTIFY_OK;
+
+		if (input_clk > ndata->old_rate) {
+			if (!clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
+			ret = cdns_i2c_setclk(input_clk, id);
+			if (ret)
+				clk_notifier_complete(&id->clk_guard, ndata);
+		} else {
+			if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
+			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		}
 		if (ret) {
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
 		}
 
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->new_rate, id);
-
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&id->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata) ||
+		    pm_runtime_suspended(id->dev))
+			return NOTIFY_OK;
+
 		id->input_clk = ndata->new_rate;
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

