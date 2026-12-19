Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720120;
	b=i2qL4TNLaopMpQwRsGpGWr61z77Lr59CTV3aviGR5cn13B1vZrt9+VqzOBKefcMRC7s5
	 +alV9rUJ6V2CwRePqGYIESzdXGW3m7GLib7aztXbvxKzQeBBLHtzRPZ7Mqro6jGRAH/dJ
	 rzPYP0t4C9XPxvYLIr+kabEaysa5kb81ilx9zC162/z9Bq54y6kD5Xk0dbKCT+wUQotci
	 9hY+NBuEMpkNA7htkyY1INC8v2ILhVeVA+PsGvp2wFT94/W7o+cQkdQUn3FfUqBE4xttw
	 jSyGR6BCuROdOQYOdh0OP1ljHcAiSq6a7S0huOZs/77wMMycQFZjn2DsKiwvcYC3XqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
	b=Reb+/zx1pYAlB7jlOIAOa1fh+wevpAHuDaHZNR5oO/Ycx1fsLhKaD9b7PnJAGbM6hpUf
	 h3wDMi/lLgE4B7nd7N0XOiBUFHdmjbDQPzw8s5bgeif/bEpcvW0OXsDdqtc8UnpP4Aj22
	 cJRqe2EEBonJFtZA4vAF2ZXCDq8gAfYECLR8uDnmUr+x4trpHCQi/oC3NNn23Vu/j7Ri6
	 E+Pe81Irjr54nrpJYI4WfpZZRJ479VXB5lxAp96jvTrUV2SouJPSMgyq6h5h0o3cF4Mc4
	 wuXwS8lKdmdbwGgvG3JQ/iDemVTBSuHZW3+JMjh58AvhEpqm+T53+gEq5qx7D0kLpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FC4606A336
	for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 22:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50e67eba848so1422819fac.3
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 14:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720119; x=1798324919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=tnR7FwxBma98PXSMOhyWjQBnYjFEUix5iNvdKINnlT0VKj5/CpgFUZ5U4iUqRy+OQQ
         OPrIHbqtels8L6iv0sl4ggaUdFM7gh0FWrjAP9DrxBPlPDOVMkAes6AcGRysvH2HzOA9
         b0z7qUX9LS4pyvyUr39HhmHTSYmZk2rk3/BRkiJSiHSkOYtoGX8X8N8s3i7C2JBzS5r8
         P5XIh9EHQ2JpRribnzCBBquYKSBjWsEQbiP9ZWWUajKOmT4RIvst+Y3E+I4LzCP/neRE
         qb6KpuFm1SKEvdkW8qLnBiN4McU5DEE1smKUVfnSgHtJNfYtdkbYJDe4BICcc5l+Ztrp
         o5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720119; x=1798324919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=GI7OsWu7P+y893Eren94dQA6PFg891YqQAh53E9imLhv7bIKdm+/R4PgtGmBnMYGWt
         8royW1YnWKbzPwbw52Oaud0Lj2bimu3MB07vkaEfLFOybezPUUOzLzZnjRYEWPrhrGsw
         9mtTLLT+ZNfRAvNRVywr6VvY0HHanb9IDMNHv9Jd+OvCZ0VXrzeBJGxPSAryse4Dsh+m
         McZ2cCKhWmoejcm5ohncJuq8DhjarC/8YTX4GHdSIT6MOYSvN5I9DbDnxlvNVBALbkAk
         7giVicPjx/6idnlyojV8Hd179dErqK5AW/SMbuRsrdJcsG9VIYhC7dSGydw4JjSGiY+m
         bQQg==
X-Forwarded-Encrypted: i=1; AL+hErE+jJNrrb4kJOraxmJxPJ4OOyGzRev6YcCekEb+0+LAA1cYq9BfGdXFXIJ+gAGhCy2TdblgNMocIGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOEQ5lTLWdgnbYCT7YWDx/wNx++/qYqkroSvZSbqgAbqaOblve
	rBneeY08uKFIqO6/kf2hEiF1n+xL5n74mtTSjo6QEwfnYftd2rQ8f3VK
X-Gm-Gg: AZFdTZdAFUZhsCEDKY79zUSVQmJD9CwH0DE4M+lVACRx+R4GboPI2jTNFYoFwe/OqiF
	h0yv3VD1RkNeKXDF0wOT+62hbAqHrbbowOkp3PBzye72gEfbyjN8688n819dBpfJisobXuPPdbX
	RbdiJWrKb/Yic+CUVcDoPHaN4XsV5pjOkDbOqsmHOogSRgGujz11V3kQu3hcKSjb6KsWTC0Jz6P
	u8HPwQC+0q/4W71My7msubyTfuG52c++IQPxw55bpDrnql+s5IHJ34MjeQ3AFYCzgA+vLfkscoO
	JdphLIbYr5ghVKJGTVB8nUzWQMB+h+/xoLAUHYGjEpV6skI+g/q8/ZmOWYd0MZmXPialwpwZS6Z
	bWCp2mwGoSk0u93K4ouzvP9eWjw6+lHcTSTzB64CVxOfOPEZ1x+K5OMBw89fRHqYIQxCC0C9ETQ
	rSHH1CKReE4Hb3njOTRaetXqKyNVV9apg7Nwd4NGKuzePKPryZYCAs/1CkYEj5lRsm+YEAVdwuH
	cxSpQdEl0xmjRrPCqe3Jk56JtKrtBleyPY+xR0yWrbLmrEKteaGCC7Fh3oceBW80q5QZo7biWqy
	oU+YyCYedkwhrk1jq9298Xfv6zgwwrzA6GFsFCRABFbOEdKUrTYt2OR7jQmcFkdEFX1F81SdajT
	f8l1zy9RRQzvqjIU4cqnbcavh5PU7Yx251V8MouhnEtJomvtoJCDoykB7d6B7q8MT3hgbGaF3wf
	vgAdAeS9X5fH11rJBXeqtBGYJ6Alarx+E+Gx6nSxM8K+b0kTW1ZId+bu9lH5eYdQ1DXWM71R3Hq
	Drp
X-Received: by 2002:a05:6870:3276:b0:47b:df9f:6c0 with SMTP id 586e51a60fabf-51219ed0778mr2280014fac.4.1797720119474;
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:42 -0700
Subject: [PATCH v5 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-11-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

With a 56.4 MHz input clock and a 10 kHz SCL target, the controller
can run the bus at 2.56 MHz. The largest divisor would require an
input clock of at most 56.32 MHz to keep SCL at or below 10 kHz.

The range check rounds the required divider product down to 256,
but the search rounds up and finds no valid pair. It then returns
success with both divider fields set to zero, selecting the fastest
bus speed.

Compare the input clock directly against the limits before searching
for dividers. Reject a zero target before dividing by it as well.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..336e25ad2fed 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1254,18 +1254,13 @@ static const struct i2c_algorithm cdns_i2c_algo = {
 static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 		unsigned int *a, unsigned int *b)
 {
-	unsigned long fscl = *f, best_fscl = *f, actual_fscl, temp;
+	unsigned long fscl = *f, best_fscl = *f, actual_fscl;
 	unsigned int div_a, div_b, calc_div_a = 0, calc_div_b = 0;
 	unsigned int last_error, current_error;
 
-	/* calculate (divisor_a+1) x (divisor_b+1) */
-	temp = input_clk / (22 * fscl);
-
-	/*
-	 * If the calculated value is negative or 0, the fscl input is out of
-	 * range. Return error.
-	 */
-	if (!temp || (temp > (CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)))
+	/* Check the input clock range before rounding the divisor. */
+	if (!fscl || input_clk < 22 * fscl ||
+	    input_clk > 22 * fscl * CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)
 		return -EINVAL;
 
 	last_error = -1;

-- 
2.53.0

