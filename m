Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506113;
	b=xEdvcGPq7/pSDqMyYGAJUcaR5Qm57Tzf0ejwX+XYyCyiloz5QefmPd6BX+LTid8cpwxl
	 YhWbHeNlbmXvZUoiB6yyH5+3+9VnfbDQxP4mVve8IGClk1a5OeVf08xqajN5b05DihVAA
	 bSMf+BDB26xuNWd82/1EDRMo2ZlQzVr36htzvNLm2pL17v6iIAwrqSHXmUp/5pM4+GtQ3
	 nvFHFst5EQJ1jn+Hag0K+qwbSQEKFzDrxlqPt6U6zDqH4G/vfYgolMqFHrHiE5HRUA2Nf
	 qmufZb/LPoMfSghkb7uMR0v95PjMB8ic1dzcZuXd1cYjo3gjJXQb/qXfEgPkYj09RfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
	b=4yfbJ/W4MyZsww9xn4JFuJTG0UiJSgkZf0kzPFc5cr/9qIxLa8Xc5h5Bb9YAbTxNZIIq
	 cqh9ZubguNsHy9BqSJgo+68AUgMJEB8RmoeOeVQMoI3ym1eEuHld8v4BOEFr534MTQ8sV
	 njlOCpN+pkI0jAXAkgY+c998yFE7W4AstaMoLRr7fCSPvG78qA0rQVLL+52jwbI73zPEC
	 l18fN0iH1CbX1Zkx412vfNU2e9lWzih0PEFKHy/9OXd7Pkz3otpl9W41WT1nD5fukpKb3
	 cDwJ1dPckM4J8nouZ9AWd/hdsHvaQLEvLkhwLhAgZVwjF7drf1rSqImwii2l8w32c4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1OJvJBt;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5D7606A6B9
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 01:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5D7606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1OJvJBt
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71dfc4c7511so4955028eaf.0
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506112; x=1799110912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=a1OJvJBtTNmhLImIU/i/ZDU3CQ39xQIJHd57K7maNlxViY5C6rsg4vO3MgJcMLGnBS
         rQ6BgU2BurnoQLXKV6ZKl2tEvtgr02BMq078C3H/PbjR1kZMHQJ9Wr1dRnEut10Snh5S
         +gP40Cd+uYn1971idFUoDDDbjDj3y5rRr0odVH/E0B20OS8GByGEFQfJ5Q7539yYvuCm
         j0N2tQZugNikGp2oTYBmXF9kkveuEryriSU8MfMx59QjhcefjDZDEyvyp+W5A04iR7hx
         j7ujcogbIQ8rEUk4yDjoy6lZMJMXHVggw4dpJKuFS2DVe/ClXOCoGVJnz4BUjun0ttZx
         kR2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506112; x=1799110912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=Cae1wOevzo7rPIGpyf9viHrY1t7Fad1WydQ0F4xe3Q1UGrEBWz7mMa9BuI/z012CDz
         G51tUNEnh5aIwG2Q04F2118qzUvTTPHhm42+v1GAlNLrp6XHY8Z0wXtZ2kHxKfrb5whT
         md5sKtozLSuaEEhw/nQ4LwMUEov1rpeWMkT93EK7AdC1ipXeVD6OxKoNgtVKLZIVe3NX
         AVxLhTGHNHIx//VJR2FWym2z596m4aP4Llfq6wR2NZKG90EJZZYRZUn+vKrHTNKNwWB6
         jP1xeu7K7msQyXlCJ4iyiiCSCPR7ggEsBNURt5kNd6LAGUnMsQMc7btO/LUaHMew7vfr
         vKvg==
X-Forwarded-Encrypted: i=1; AL+hErHxFpFpcbYOdHAiJFxDwukuk7UVDmVUXo6dtVdSQFQ+UjYk1UwB+kpsFR4qyhhBLs/obE0IbLnnWSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ/cL5gp+XYONiEb7cFjtVigUDuTEYBJtbRqZ9eAewh8Lhil7j
	J5q0jlnYGWsUklk/+p038yrClLVhsA79mgOis5XGDsplf3TACznGe4Vj
X-Gm-Gg: AZFdTZe3XI52Qi8qbCbtH21fKwLE5w1NErjaS/aOYST7ybh5RGWVlavYH7AldVLee0P
	rv9H0OJa5nDToQj4K+oW2oruEp8aeO70P3DY+dqHmkO1nXiemg1tPlLAHPazgTMWxLUS+UgKT9h
	ED/5evJ4J2iDXt/4yZXWvvLvcAV/cmvKNaicNIPs0j9qtQ6RakbXWvOWGQu1EsbZrD2G0GRZkqD
	pBezMqCHcO82m04/YbWfoQlowQmyhsCXATQIR0TJwIO7DVtwNEh9V6StbIeeMErM0WjQ7vOOA0o
	rBgNhwTzHrex/BESyerTvZYMF4wDhyJ7SIYHRgTP5wsfA3AM4sa6Vpanpax4byLorkqZ7WSn1LZ
	FZ8FlKkNZwtqsbU/wYepYn+0VENR325PSHkEDMM26LZlJyT87LLVNejJsR931nNf8kb1uO1puLn
	IflQRQSGdG5SmwG8HwuEb6Gjsns9KLvw+/webe7mdDU+F5tswR18DMjNI572ptAe72o7ZeMkrXV
	ZpElWVBoqBY5J1tdF7NNKoFF3L7/fKNYLrxQpZLA8e7yXR1L+i7LYmEynh/XrkTNtmwL8AUyrYV
	bA5QAtEWGx5Gg3EPzUbAnjfi9Z1cW/4HeTz/nvtAhXMxLJD7dVqJpJXu1SsSfM62hJcGakbixw0
	JeF/CXCpWEW7GP4nVa/LfwPldGXnprwofr8Tj4ZtdvReR6O+Y7XR/4ECkYAd90JRjGmjrL4MwqU
	T/GQ/us3xbI7uOi5/BCmdOtKVv1hnRsSL7/p2ckhF11QcKsZ3qgMe8gEwTpLvuY06DFM69FDq8d
	inlkxWZ537zQ1rXYXrlInpv8vA=
X-Received: by 2002:a05:6820:f012:b0:71e:6d0d:f9a3 with SMTP id 006d021491bc7-73ac319589dmr12554297eaf.12.1798506112117;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:22 -0700
Subject: [PATCH v6 15/25] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-15-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

