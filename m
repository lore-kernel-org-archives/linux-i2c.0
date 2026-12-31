Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678458;
	b=nLtNDJUjW2mKOL8TDyruRvK9xSW16tuaJbIq+3HmpjxdcQNLc8lgR7QTTQX8ZxRbXrGo
	 hLKpjopIBcvIXyRGUiB8sJ0SRwcC8SDl6cjygHey886xNfoFqF1wrSm25Ia5IYutZplJl
	 RAG/5LrDxCZT5M0XXfKTKwg1x/OhpCdY6w2UdP/xtFFp5HY4f36Iko+wJz/g56jUaCTuK
	 mPTvihUB15UKQ7EzuRgFjbSo2mM2Trve/VnBOQtyCg+SUB9ahf+tKMZ+cX2HZ+JnOZg82
	 Pu1N1J/HFOOvwRq3IdiXj1z3JAzqNCgw9ZaHTPc4tPpMY48eJ7ahIqDEYhAK/J0R7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=WpK5rX8acgFJhX14yujR+GzPwCyPNneWfGp1Ewz5Jaxd40L4A+zkgbU7enrdVAGKslew
	 nAd7pIZHQBZjvAP3oBoNiQZbQUO8g9SYMAHVyptjQ7TUPjrAkr6/uKt6Flj5AEMZazpSf
	 i0QjlkEoWGyC7BIFc84NSHiMFVwcYWnOOekE+E9xSJjD19B3nrNo4c6/DOdRFPyDsM69Z
	 AZzZJEq4m4P8jFYCs/B3vHFtCDsw4hC2u5EkuOf6kVgqQLG1MrRzrJIvWY7FnnHqUDHlE
	 XOj8OfSjhtdkfu1btVDpk0IL178qdol/Q3rjhNTacNZ+U1yDd2rKry1EO6eUARvu3bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAC4606A69E
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 00:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAC4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4b190cdc9feso4457523b6e.0
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 16:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678457; x=1799283257; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=iF9bDhSkkUyMweiXy4jz4+SjLl0gdHhLtQHeSy3iI00dHNi/m6BULM//S42bcz9Bny
         AoAVBLUqQSAkDQM0p13Edn+cDUq6GtevqZoxFKGMJreiVbt5pWZNl7Zr64m/wsRCYfoq
         sU7o31Y4eDP2gVLnAXGJe+frPUppjrhcGhF7I8/Fwwy5imLfWYM9qOQT3+LGt3XfRa8/
         P9C8yDgckx2D+L4VQfVl/F7YuTyvrqLUgptH9FlOVnMf+zUZUa9C5IqkL2/HunoXl7aa
         ozbKua1AkNvAMpAHCSZtDVqllUp+vIMkd2co/RHP2cqTf3BoZXCMt1U9VJOMgEoBfqBg
         1Hrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678457; x=1799283257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=fkqSoKN4lwda3rhEu58bafMDGj/7j+vRtlSXJehhBWKfjq07pNzVVglcCsBE3oJk7t
         DnJslLC1bGEbf8btlIfLXt+YJ0Sa2BkzxrP61hhw0jWkwTZtDVvRfPLSSZna99cnEXo7
         GsPczK77vqYz8E7qXEXaQk7Mc3ge35QtMJR4/LbqAtp2EUfHb8dCgKgx73db+U52yDH6
         /87NsXRFBRxAcomhLN8Gp4K41O+bYp+lITuqei9CA+40XUrfrAeyVM19CJ3Vz9ugbOb3
         Pdz+lLn25BKLROlaqFNZ4uIu/NC/XeW/qvX8EoRsIcv7FkD/ejh1Ug3grr5BChckdCum
         qvwg==
X-Forwarded-Encrypted: i=1; AL+hErFZkC392veNbh4WQqllrfyeFrh5s55Bmh1q3dAWcH/mWHizyaBzguFij4YWvbVXNn9Kim/5zQhY5OU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6SlFbuHtFZm+9KneTxRs9muYthqMvfGq1oRNddQabO7qX2hKK
	4et7UJv5so6iOPw0ODWJsXDg87jEHfKTPGy1djK18+OKn8E5sVgavce5K+wJig==
X-Gm-Gg: AZFdTZf7aj5CDZLNFm0uDjW6WT2m9W1ObwbjBLr0+zTM/NiW4dafEx6lFVmQeiJMHcZ
	GL68peFjRVV0qB12C4jM1UkHRjAaqhpF07ZbTVOn01LNdycKntz1ITc1/1RjuXxk0KgXjMcRVdj
	/nnlTV/LxeGdsirvVFdQssUN8ft0UXGpWa7eeCJTyZN9ZrUadXvi7NgcpCIY6ejblRDEXXmMpbF
	EGSBlG4VzPJmFO9L+KXC8czF4HfsMWmStR3TWadEX2XhzUqzKbfvN/aq1zftfu1CY5F/XIFSe7I
	zGZ0Ya+8/EnzjzD6MVxiuHEP7Dz4paZClvwNKKluePyh2AiFj67S1ORFmNJUaMGPBOGSCyfFlq9
	cb8HQCA+BsNvGUfPmKDiLKev5cSkjDcTRCWKAdEeSpPzZVE83GTvDU+GLvVFBjd03xITkYcFCpQ
	OQ2Kw/esXagFjbwIziH8EzHTwA7IX9czEPho6wytsi2D7YRcL72kgOO7E/8kdBkbDFIiyy+mZaY
	0xuZcFFQ5RryWqfya0mAlmOzVODU3rXaaB/sU7EdBC2XvK9ziqjQ8d3dscsmmr9I6yK5qxCUwZB
	rX2CDFBZ6JBREru1vB2vF/rvakduuSBrqQUpLm9I+fkZPqvjtkS85EFQ1SRQJhxlrXqqfbcyw3u
	/eOJWyL3WFmRI3EbCiXzE62UniGSe0wd1B2qP8fir9WJKb+StoKE/hKVn/7Y8HxLDJXajKF2hNX
	2YzDvEd6ufIQhMCrmjCaqj0YVv3FcmBH1kVr8JgEtkL3DDPyJqJasf/ZT7jYzO54+DWXZUyjuAT
	h0=
X-Received: by 2002:a05:6809:34f:20b0:58d:17c6:59c4 with SMTP id 5614622812f47-58d17c65cc5mr10703317b6e.12.1798678456829;
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:39 -0700
Subject: [PATCH v7 12/25] i2c: cadence: Check atomic transfer support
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-12-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

