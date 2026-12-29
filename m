Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506111;
	b=xde899EZnhbXDPavB15a8uYj1SffQ2o0Orl2FH96Kp2guNj9vBVfaqwyINsFmDFl8nXf
	 biraSj4q7N32rJawbZEhktpI4F0ld4nvHT+DIjTW9rLmIa3hu/e9VrO5lPV2rGKVEFjyH
	 Oo++AYlvvViZnhvOig17QV5FQmfBINVlgwvktJ7gk9ChvOColrypNs4E/9a+YNbIFwM92
	 h/qL3RjWzOktuJJc58L78EQ+56GaGQIeaICJf+hG15YPTOClkWpxz6HSpu/JnF01O1PBO
	 EEt6LKpqUdhpq4Awpv5Q1HiCDZa6AZ8/zLeRK0RXjzOumnZIfrHDu5gy+FJjjGNeYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=W6xuoWx7pQ8dl6xG7TD72pjPTNto3fYUUS+anXeskcrNlBMwxDUc77cPogKVCfBCIBl2
	 KKIkxPyqYNo+Oy3ipanNDH/eDjXCmLxj2Jk+ZOIyC06DcJOFGAYnQMIxDEvLLPMkr1xfu
	 X/751ElXSdFmZurFmoQ6i6NN+a4u7pDH5w9S3RUW0Zpx22xiUou3/7JyZk49N+qZcs5XC
	 cMY9A3/ujHQwgISGC+WUBdG07txKqILCN6bjTvu2nshc17i52EMFs8DJe/Pnbf384ydT3
	 GB567ap1vYNUWj4qBeDlxl8kGbrzriUyQW0kPdqbDdAynh36Fd2EdD5ZKruCt9Y9T4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D403260A2620
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 01:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D403260A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-732d3364b75so3238539eaf.3
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506109; x=1799110909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=EY8ToApLEY3hIc5Hl6b2tI5H11uxHYLgrTKcKCEJw3K52I9V3stbMhA5H2njLiac5D
         2KWGJdILZ04CqSsSHuU+3n9krEmDWMg0Q3mS8t59dzuM3TQ0mtV0rRNcS+NuaNd1zp0v
         FRCz13P1aAdDnpxXuYii7qCU9Q6fSIzmqUlt5NVU04+FTUwynQYTvwnh6+ouIBR2NoyZ
         lbw2GWrN0XC/WdQfz/2smQ/6U9d1Q1katQXyipRIqKjT7Astbf5VmCYfyKCNU53DoADh
         6VHdkSDm28h0YOVUBtDxIRVvM4Ex3nbwsTSnRN+Sj/c2ll+WnZppX/Iuq90Im2Oxulvk
         0gMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506109; x=1799110909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=2Uwe9DK+tPtrutTYAgZci8VE6AZRv7NLAufP5aFRnskAFFSajEkCRQ/AIvj6R03gtl
         omKGatzVQwzaJ+P6XecZwHF7flECk/Lff3mct4LvPOVB0CL44z8ByJcEzAakWa+1n7tZ
         gAfxkiQOZm0JE2eREw1sln524Ji1Vg0Mme8G48+yEPNQTftAvPZl3OmJq9rhytjh1zmZ
         nh/JGnolirWTATwufvRMlvCtF3Rg3Oqd/iwG0g8DRoaroPsBeIBj2srnsTvLekvW0ABy
         TGhZj2ZW6j6+mEEv8yECcnZ9XrblEqqsLbuVVxYm3tEOk8u3UfritzghpoFX4e8uVmE+
         5uMg==
X-Forwarded-Encrypted: i=1; AL+hErEnea+QoFmV8+aL0A2UtZU73RzRmvImo782+SaDZucfJj+esgCMuyCFffJQ/1LpCSsa5Ke7Z+il2L4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfGnOCaWGfcr9NOaHBSvq45e7xPPE7da+V7WQOfacwjovbMZD8
	u93/g/XzUeg/KheiQU3A8mM3juyviwRGNVHW4VMtiNRfHpnPSnzDJ9Je+MGDdQ==
X-Gm-Gg: AZFdTZd27KC6oSy1Crl26LUpE2k/OVo6uimrvtO/u4E6fDJC8A/vvngLPR9HbSbJyd+
	griGlh6uMowhX9SQPKMWhqHciO+Sl8VFemUYza4XvOU0v76DkQT+Stb1BDXTHHFx6lUCxVDPxiQ
	A1DADYB7aJdlu5uZxHxVC/CaYVV6j+QqlDdj+HnId7U6SSjVe3SYCNUh0GQvhdIq+jJ4soFDHhn
	5DbtxFJlJPuk27sM9eBhGbnh7sZ6EIt9fDnECIqg5MBkvryVnx4k1NQSMlqY8Sz49qne6MDu3HA
	biqWKrinDtSQhwhrqPfeJQjKy7hggN0gCxiDGSSTq1F3fd5rfwNU+pXx5nsAYaj9mJ0esZcZ2QI
	qkEWcaoEmXdVEXrOXeHuaBh0xelldncywj6V71uGHCkgllgseHIp2EfWdLmXGl1A/vtvIQG+4C0
	Kp1Ugv8gdt+r/2X8ETqEVfvEVqvz53zTymyMzu6cLl8ltc8IuXxlNohC7wdMYjASXT+uh6x44Kb
	7sY7TjBNFrCKxf0CKwSxDMld0aX2N9nJ7WANkzT8gZkJ9E3WtpLzb3DqZt+kWAd+dt0KLY2Cny7
	kkdnhz9+ShsIXBXsle87Frb0lrNHlrdQIznXBbt+eWaanSDavcP8MUKCPtcNcR4ItV40zxnJe78
	+CbZC0P7NknOmn7uj/AK2bSJDgDe+koopqhNF4Me6wpBRwot3DM9W0bdADgwifCNyIvwabtK35C
	yu1rBkPAuuv6Vrvz1HdoYpaO9KzK+TMDvJFjJloKDhagPlxz1/9bKuCCR3FZSivdE3GkPZZu+Cd
	bQFRJ9L+WpaHjHFQqauHMMeGA==
X-Received: by 2002:a05:6820:2205:b0:71b:c1a8:c924 with SMTP id 006d021491bc7-73ac45c5c6emr17074855eaf.19.1798506108716;
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:19 -0700
Subject: [PATCH v6 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-12-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0

