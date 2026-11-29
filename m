Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795983763;
	b=IPPuXFYMMWjdZfUwbXB84SajtPgAI9bF3vJkdhIl398iiydh0E0apsy9YrqS2m97Mu4W
	 uVNKNEdtvsVv07BTOP+Ge5cRTfOUVkZghKrrcwz/UmU8GrVzVZ8H06c6+EnbVtUGsLafZ
	 xVgZfGHOwJP38Kyh4L+xKFjbEkn5W2rqNpaneizzQjJmvIRRQkzfM0Qzf7kHH57HtiYbG
	 4Ncx1KR+gHpApnpDHoMr3jH/gjklDfhD0pi4dRS7L+pAgIel4c+23HdGm+AnkKrg1WXff
	 /IzJELWfcKcLQ/rwn+OVf5Gq3QUJgO2YB25xGyMH173A2UW6vS1zfRu9/SLrB3iEP4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KtjlUjPRqpOdalv9If7nKB/dyNE7y887IWpa2l7pP3w=;
	b=MS6lQHqNuwgpTx3DUtwgP8wq+8RvhmJuYnuylp5ilgllmF9rtrRDq9cGYJt2ruKW1QHy
	 n/7dMBFhylsS/pMIvpkQ0vyJmd8FK2oxkN5JTgiFZqD1qwGd6JbnoWakUJ8bWCiEdHWpS
	 xjQr/4s/2hr30R0ZQLOMzUgUEIbhpnCwHw57uT8vMu/FlMsjKy4qRrDpgB9PwsE/5o5Zc
	 db5xDZYtpv7Wbhhucoqk0H/RWCWJRswYY/QcDqwL7oefEAE5XdowFtE/vLRC6nY+T5nGN
	 kMMDoUj4ri9jKw0MY53P75FA2WWOyp5izWq2mfwYpsi2L88zPj8AIWgx6FJGankpkzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=allthatwemight.be;
	spf=none smtp.mailfrom=allthatwemight.be;
	dkim=pass header.d=allthatwemight-be.20260707.gappssmtp.com header.i=@allthatwemight-be.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="d/ik4CSs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F6F606A31C
	for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 20:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F6F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=allthatwemight.be
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=allthatwemight.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=allthatwemight-be.20260707.gappssmtp.com header.i=@allthatwemight-be.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d/ik4CSs
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so11375113a12.1
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 12:22:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795983761; cv=none;
        d=google.com; s=arc-20260327;
        b=eXqYV3cZkq1PgoM8i94wMO5Tctg2k91LF8INLbajSFMe78O3qnRPVDM2RGmELfR5G9
         ZCc1jSt/FUtbA3AV4XX0nLNHonfApZ8dwopZP9v5I9xI+AuBWEBHPCGNwn3t6qR6Llvn
         ICLZKMDcxcsvQRcL5vPiKeyXFc2SeFZsMPtaCfXKWfy2hX6HlCKcSMFOUzZkANzzjGNM
         dB8IzVgezLs+4Ryv70FC2PYtrm4dplKGZnvoD1fJyS1KxXp/wwBL2rYmq9oNeltL8nOB
         DXBvg7gthYexs6IsUWBxSAqVGyE1nxl3tU5vwG7Y3zWd0j1vk0RwWTvMiEynmQCDz127
         Te2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KtjlUjPRqpOdalv9If7nKB/dyNE7y887IWpa2l7pP3w=;
        fh=vF0A0Htpj1S/4oAkGTVizwMjrrHfi0uckoZm066gmUQ=;
        b=TuXgfuHFmT8kR3In9UL+pjV2mHHmQxld8xX+g8RFzwz8oxw5KvNg2PTlWIraqcJK1a
         tggFfkoe7eo3eRg/Vq20Z/ceEqxMO39dacclrrRxVtiK9wbAh4+3C16ScTaI/4Y7aFwc
         x7qfBwrUed0t2gwrq9Zm4bN/iCfply7Y/rVrEFKIhHiX1l2twzjqOvB6fQ7geM8AggCS
         L6nX2hlwrEfFkF38ZUdt8I8hQ3fV+DUGY1XAOiyNqaezGIgJtt6eLj12Uc83xVZ5A3e7
         sPOi9nQvJihfIZ243O0HbOGTQVFpoadY0ijKwVQk0hHRQKowByPfK1hVwKnRHiod49Az
         d0qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=allthatwemight-be.20260707.gappssmtp.com; s=20260707; t=1795983761; x=1796588561; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KtjlUjPRqpOdalv9If7nKB/dyNE7y887IWpa2l7pP3w=;
        b=d/ik4CSsNK5YHRCAOaq2oWvO3GHO1aLnmzLaI1gdYKG/iTorrggAATb+0SQYK188vL
         tBTI0eQ0RUJlxnHLUNgaVKYUJe5qwM65JqyxaNruDVDyZV1X8uJuxaVkBZoaxmBhVyLY
         3Ye9cXYpKcjYvxuiFOcxPdDn77zQSF0a3XKry3Sc7STCxgbVF3AiIMUN9MA9KAa21pAi
         STt1qJ3EzVQCM57iLVYSz6OKkmKppfwz45k24BiWUXtFZi8jbswTf2iBsl6IJguxhIzp
         wAypYqEzFR8x80b8lBVlRGPB0MdwIlFR0S1CDTKGd+tSmaP5aRw8cmmm/kg/23esBPgp
         dymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983761; x=1796588561;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KtjlUjPRqpOdalv9If7nKB/dyNE7y887IWpa2l7pP3w=;
        b=hHLioQBmzzKZzwkFM4SdHj0dCVMjPmQSOyGGIP/67IvmUZP2gxP+GUIAAmsSef3Wfz
         MAESZ25cBJzekLCM+jGDQ17qsqV6SFJukegfS8QUXow5Vl+U7cg/geKrQxledPQWKiTs
         sOQlukt9bEKa7VNs3wsyHLz7ZCFseD8Cf3d/DcaJ0KTos2Sydhr4aB/d1+QDJmPL/h6q
         UYddDQpAFaRjOBX4mg5HiyXO9zva2b7zWjleVuXHupqEi9JoCUW4FmxUQOwDa9LpbkMI
         /GbW4Xg/eSU3AIq1SBdiJZMP4F6DWbGn+B7gPuVTsz2MZN90TRSUyaHWImky74Xx75Qk
         Rtog==
X-Gm-Message-State: APuU4Z8CZeBbBg56Vck/kLFnLsPkmBZsU5Aagh+Takj8u0RCKoL0qqm4
	oUgLrydD6W9CM9wS6LoowdCvqzKIA2R7lQE/5cBoWv323r7772+tZJZZSLvtGvL8FwKGCXtUWeA
	ypnW3aDtwkjc2leF3YTTrJhmFq5CD5rULvhgOGQYLoL0ogJEDbYcDc84=
X-Gm-Gg: AZFdTZcO/CGe+myUxJdTTZllgCgVv41r1y+ahavU3K5psVuomfz7dw1D2FWbIcHhgLe
	yG60j2yloj932nwZeiCBh2Gh16J64T2noGmsE2XRUG7xSZuHBdHkAcltduZdbGfS0hFaA93dycr
	AhniqZNUimEJhJyR8eqCR5vH/LDhvk6DZMzYooxejs44PQpDjnHcbS60BWKHZ7wHrCM5IcSVhph
	9K22qjISRSeYJGrtMA62SgOhqnC7Poo0j2ysiSfz8IdL7mnYVmDLA9hbPwkC8DkdSyviAO/oIPR
	79HV7z1onRwOSlZg9osNT1y3MGhdRGMj6GHl9e4frW5UfA81t0NMthldYgQYdFzXmbyJk+kihiT
	iLkSObU06Un8EP+za28exSbbM5gE8LCP9ujhnkjSOr2DeArOmYdOkScvhkrwNJQ==
X-Received: by 2002:aa7:d587:0:b0:6b7:a647:c28d with SMTP id
 4fb4d7f45d1cf-6ba37eb44b0mr15253292a12.32.1795983760292; Sun, 29 Nov 2026
 12:22:40 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stephen Howell <howels@allthatwemight.be>
Date: Sun, 29 Nov 2026 20:22:29 +0000
X-Gm-Features: Aa3M54pDERc6lv_ZTKQ2VZl2lbtWzppjunloRgzdcuLG2EAYqNRRSikNOzM667Q
Message-ID: <CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com>
Subject: [PATCH] i2c: rtl9300: set sda_num before registering adapters
To: linux-i2c@vger.kernel.org
Cc: andi.shyti@kernel.org, chris.packham@alliedtelesis.co.nz
Content-Type: text/plain; charset="UTF-8"

From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: Stephen Howell <howels@allthatwemight.be>
Date: Sun, 29 Nov 2026 20:00:00 +0000
Subject: [PATCH] i2c: rtl9300: set sda_num before registering adapters

rtl9300_i2c_probe() sets i2c->sda_num to 0xff after
devm_i2c_add_adapter(). Registering an adapter probes the client drivers
that are already registered, so their first transfers run before the
assignment. sda_num is still 0 from the zeroed allocation at that point.

For a client on SDA 0, rtl9300_i2c_config_chan() sees
i2c->sda_num == chan->sda_num and returns before it programs the clock,
the SDA and SCL selection and the SDA output selection. The controller
stays unconfigured and the transfer fails with -EIO.

Observed on an RTL9311 board with a built-in pca953x expander on SDA 0.
Its first transfer failed with -EIO, and the expander stayed unbound
until it was bound again from userspace.

Set sda_num to 0xff at allocation and drop the later assignment. No
other code relies on the value before the adapters are registered.

Fixes: c366be720235 ("i2c: Add driver for the RTL9300 I2C controller")
Signed-off-by: Stephen Howell <howels@allthatwemight.be>
---
 drivers/i2c/busses/i2c-rtl9300.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -478,6 +478,12 @@
  if (!i2c)
  return -ENOMEM;

+ /*
+ * No channel is configured yet. Adapter registration probes the client
+ * drivers, and their first transfers must configure the controller.
+ */
+ i2c->sda_num = 0xff;
+
  i2c->regmap = syscon_node_to_regmap(dev->parent->of_node);
  if (IS_ERR(i2c->regmap))
  return PTR_ERR(i2c->regmap);
@@ -549,7 +555,6 @@
  if (ret)
  return ret;
  }
- i2c->sda_num = 0xff;

  ret = drv_data->misc_init(i2c);
  if (ret)
-- 
2.43.0
