Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678457;
	b=GSLZkF9eYPxbNLHXl3e679zzkt2ygER1ud/1CQ0GgLwpI/jZwPfjB5zY8ochd4f2mM3r
	 F5thJFJg+x18zfjZ0elcgYWeL7zwZtcvv4NxAm0eEtIh9qiUOxu7oMYLmbeDcW9NRKuDs
	 2Mz/bOCchp1VDe15z6oiHpKkJspUYIQdclDKe9/uT8HPVg7tSvRC2m7WNlXRm/j0qWdG+
	 z35cp8h/y9cotQbriHL2/pTSY6GWOhjEaIiWXk7N8NDPHGacwXC9+BYEigOnvhAybygtP
	 zGXG7Sfhih+dVIj2fU3BaGey3Wb9uOT6xVoSuIXFewuQDOQ3cDKd+d4xde1G7i+rfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=H+I5TqBJ683YnT5q324ydwHYnCJbOZSPgKwB2fQjIKk2UJ7vqWxrPxqvlvWBnv0lNpBr
	 xH6R0q3shRun4ti/eYss5B7HWaPjAorRbzC5Qmf+x0oQtxsYJel+ng8uey1EZ4Rbw2Tdu
	 4vabDWFmat9g67lQZ//QRes8sdX24kNKkdTIiQfB5E+jY9E/eSmm+oaoORcyPV1fDPP3o
	 /y/KJwKKxR6naEntem/wd3PNjJEZ31T4AlCkQ/AeCOc9lvooLKQVeSOyp6yoXK/GdyYMw
	 9dR2OYjvMjGPAxQGzQH5w6bswCLjVrY3Bh3walKgqiHG+AncaVL8pYhChkzkPuU5oaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18E560A2612
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 00:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18E560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53dbe9b8d6eso5402882b6e.1
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 16:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678456; x=1799283256; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=QhsNFBGTOXM6l8U2ud8cTpZdhzx+jqgE8L1ZQeOx2vfeOA8BuE2IvTSb8un4bJQrNl
         irScMaYYXjgunN5jRfbJ9ch+JPIbWyjL0nQYKgzZJ90MJK6sZTfN3g1szL4cte0vA9Wt
         Uv1IfB7laf0iWIa/IK3vLYuwgw5pel40CQrqzMOVG1AqH/boIul9c+sMM6prbu1dTKOt
         4ecCuNPOkD4YpmYvY//SlRLlzuSidfBCrZspmkEeARXipHoVxSrKx33izWmWZIm74N6e
         ATCKcDnvto7xmOyFCmcnLpYwSJPpuUwkWrupfkZqnz3xDQS391Btz3/tVWTgmmawPbFl
         PaTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678456; x=1799283256;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=YPEfJcPcUZzKVROH2XEkwxwOydQnKYJGqNK631LknBd2WfGhSueyRw1m4U3Jr9l8bW
         c1FrHiJpwyYSjxR1gYUpQr9ypA8aS4qOJ+tpZrj6DEIZZGz/Y99UZf+W3AgPcCQE7WW4
         bWjo/VrKTqwwAb3FSyly1q0oAViUuJ5uAmz70dc7pVkVbGo5g2YUEdEe3RJOHptFhJ2k
         uVv5UMX1kNcC4gAdbWG74vGXbGOIeGnK+9Es6sPFUR+p80KZ3tYRghsfCet1GXDv8uY6
         hjJ1iIqMd1qQ8ZTI62AwqecU48+FjlI5jQl/orPs9LmgfW+0TjaLTXvk2NAF8y4Qxaw0
         ogFw==
X-Forwarded-Encrypted: i=1; AL+hErEARzfrGu/gRDltQ62XBSzIiPt2kL9wYoEbygXOA10lbKiuAyP8bUhahayEfbmlLNuh6e3zJChJmX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFc4v0ceFikEtFea7xAoMYI+c6k826KHtMHfV2rU7usxUsEipH
	TI2K7d5TugL2YrYkSuZQYGcw5iyapPKvKnDPDT+aNcFbdIhNw0LLcemj
X-Gm-Gg: AZFdTZdKtT+GcJyYqbfVXPoQcy0z8fP0ZyJRhT0xSYyWG6DJAn6W/N029eIqrOxwZSL
	RHbEbV0RDyCxgJTT5GAqvnXOabNSGbhdXvkkUw7RaIXWKFnCfIJttPBWUAvftfeDwtBBb7ntdi0
	KOi4FZdyQTBKtucxVRRI9TWfa+PPmQvdiQHgCXTYCPks1Vr9D4jKAqnR3OSJKqpR1GNFetypBo9
	p6MULXC/WOUSA48Nj7hEkBaPqULHxr0saYWWAa6x38bGddjalkIuwqHrYppuNWFuoobxoAZrsm9
	q4CMynGiQvfWG6Z5rwm/qhcMwiHUk9lX0h7R5sfH+J0CYj1/O5AAhC6BSlaKr20aUH/4bk9dhqO
	UwSZryriXcj00miYgbKL+Kum3xvSYNL6IUjci55c+5+MSn0x9oE6IkYeZNIGL3qP66GINn/hmjZ
	VsxXRGCpr1n/W2NX0q/HnV1QJKN/XwfHrr3utVWqyFm9/2KY+cXL2HoFMQRB0mUwT5XHSNiEGdf
	AmZ3y1qTHcJ+YnfEtV0ic3u6RKdbisF+FUSk7DxGJtAhhe0bnB8vicW4Rbegfl9KtP+apcqD8xm
	CCrr5bGZ8bzTSRSeSWb9OwQcYbaHkuC5PW3nPi2QhYUklbaR+LGtOkL1IJLXO1MtL9H2kZlcHoq
	/JccAIdr3tGcxUliIG0CnLFeanSba8AIeYK/kL3HBUUfRcrMsNYaQXAOeyjtX45ItOvJ5zFoebE
	0QIQcXY5WKoKitX7+J2NTuZzNkQnp0SW/LJpOtniHQrVgP1g66kFhjxhnfr6oAqs1L4GkEk4aul
	KE=
X-Received: by 2002:a05:6808:2203:b0:4b8:46e3:e223 with SMTP id 5614622812f47-589a2d2b1a0mr17993131b6e.15.1798678455816;
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:38 -0700
Subject: [PATCH v7 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-11-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

