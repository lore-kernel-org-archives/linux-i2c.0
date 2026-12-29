Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506109;
	b=3CPu1gNpmLLn3EzCb/VXFf9TqYooCi3dL0VA6RhB7GgHtBX181cM6dOrcg1Y1cB10d3y
	 gDCTM+PoxwbaDhMQrCx1+cO/eBnVlyJhBuqhJjkIHffh3XyDpdfOezVXNHtYo9eDHEHNj
	 N2EDC9eoLpjOgr51iT1aN5j3k6+jpnGPOh8zDzyeMKDvuQR2lVjGv5OIKguyIg2oBO8db
	 HTgW3c67guZJBstNy+VL55ukuyX68C1Sb65bCGSqBKfeUMWO90gLeFg1u//nGcz6oY6wp
	 cdoYllJgMmiruirJgvv8G24jt6CZs9adqN8V3gwD89cV677FdCNxVZsAik9LFY1DVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=aUPEdMx83JeBGau6BPYdVMU0TVa5meJ14tR+lEDeb2no2Lw/ZfcgBFIDqM8tm+aob7N+
	 0BITpPnaVVgfMFrk46sjX0OS1EHoflxMZWMgMb84BaMjciinsEnwiQAmA59k++ePesNf2
	 L/xE0bq7X1RvOznRlhSuSykx2lROuj7yV4R1AqjlkVTjgKliw+emCBW39XBXAxQMB5ha8
	 /s3yfvJRPZqxY5WgGWleyAixPLM9HzUcxGS3jYu4KD/7j/R9P2ufUJA+D/yPlnObDBYT4
	 6u+D0XjKTgIqdyooYATD5CeZi8hZCebYLJOxGsJmKnAtmjiDzR9iYav/YQBEpiW9cTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D8060A261A
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 01:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D8060A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-720bbdbdbfbso3060461eaf.3
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 17:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506108; x=1799110908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=Xk0DMI+mrkhGGPKOQtTseYSWcna8ZqYkVmtceDewRlp5NRxYMrLOXFuvmzD7OnbvnZ
         GTYBuR7D4tOca692T3fNQr5ujkhsBmgGnXinnfLoWQ/hDpoVxAjf6j6SzCoaYL9ovOGv
         QdZAjLj79H2TNxwKbVC/QSgBK0PBbljBlTQxWhvYPev8wZqgyRWzmS3eTxaL7Uh1DjqR
         dcLVBuoz3MS2/WyPImeM+PI7QoozqlKCoMNN74K1bRI13eQwSBkC1mDDGsk1usYuCnb8
         r9wHgMYzQ1FM5tePD4k3eFq/d7OLRNjKFcrqDvdAQSm+u30twVsmQmV/0B2F8dLz5d4t
         O9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506108; x=1799110908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=yRYWVGGryBdXSWgUzIIVW2KzHmS55b6Bpw3QU1EX+v+8PMtCXoJEsVSDtsHCWjX914
         M8pwzUbVAAbPLFrT9ekrAaxLhFIpOvwH7sNDkgKIXDKk+WZYG+GwjF9L81aEjNsBxxat
         3xlcY6yY6HawBQy025IuUAAuIapcumOpFe9guM+yneeCs52oqG1ulN8kcb9qDhxhZAnd
         CqEkRrrfrXzfkqqWuyl/JNY0j+xGVXzuyV7bqcHAU4+EPea970oCPTeJjA144l1o2tJo
         y9bmu/h1A+BgvhNZs3hm+IWxvCa8Q9lvM2TSFacG+zs2yXJwpYLpIcCVFz5k+Qm0O/LT
         BX0A==
X-Forwarded-Encrypted: i=1; AL+hErFLOvRFV4IZzV2Ip5Sk2skJ8ObSGk86iXfMQk432DOrVu87GKEQ8K2omdmtwC6Gibd4uUyp4a4fPQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkYaS9P/ExmuDlAGKEt4vASI9zeNTEwInwmpN1rttvAuvhgjY3
	noYg+JSMSjDsP/CazfGYHJlfOaxbTNqz+dHr0Lr9Q+UnFPj7fd0F/9QX
X-Gm-Gg: AZFdTZcGZrv5ckjn7QetVSsjWxXdYjJ9uLY83gS89pEz56XMEj9D7Wxmenb2AJYd+iF
	WUbc8yh1+16fuGV+C5C37XU5pldt/9mpj6S24VEOWqYV4CLDfxF5jJbzVwxop9eiEPO0ff90JYs
	QB3ioFpxEEpE7D491/4Li0ZW06W98MGhcgTkawXZxRdSVoYDn5SbAcEUz2t7+beBVLcGhr/XAxX
	O5hfVOtXQwZyRlv/LZeYwAcb5n1iuuyIK1xjIxDJ5wrJ6A27Vu3Mr2umSFqsZAd3hc7nTrRrtoq
	rZ/ohelTu2qqYARQUHSJO7IBz2baM30JIS0H/sjrWs2yjniCfppmBru0rYtw0SIdvXLzRC3qNU8
	fuloKAukXUruHkwYNxpx+rQ00LRJ5lqyDlE7mgCyrqWdnYGQWE1mVa+HK2J69JcJxHkCgREYNgS
	Lq009gUhB6bUfQj1ybU6hNm+ZZeigZEcY9yvvCIgnbHb8bJVuPJjzM6ovF+l0G5X9bCbAxQY64t
	/Ujus39ozsNZvPNza5u0DqcrFdeY+J5+gzGuoESnmH2d7YC0BdDTk8atMOe3rulSpbrlg+xScpp
	axYAvcclq6m/aZ5MBERoLO9uYSL7kV4mhWWC60cWkq5Ea1qCgNL72n+/KAnN33rRTktzTsgNk1B
	xIF2S3aDTkJVkNj/IE0kKKY9ZPM6AGRvv3/puWJ3m32WREbZ1nMWIHhtIjlgT7toXTKXAjiDazZ
	QcKm27Zrgf5q35VQ07BnM1V7om7LIwbLf+YPFsRMAGASrCMThzqDWO5WyTjCmbdIR01yaUb8j4Q
	aXIxw==
X-Received: by 2002:a05:6820:c746:b0:734:6432:7828 with SMTP id 006d021491bc7-73ac400296fmr14736586eaf.31.1798506107898;
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:18 -0700
Subject: [PATCH v6 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-11-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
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

