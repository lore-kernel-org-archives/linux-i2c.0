Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182023;
	b=ThX0YGk+G0G/i3i/TgHRDVB2XTuMSWWOAF5HmEFIeT3mcKgT7gbex3C1Krk6nSnfPQ4w
	 /Oi1XLr3aE6kxP1OaHlta96ePwewgV2GFy7IaiVcnVtisgrvgABhX2CUpl/GyZU2l6k0q
	 vDYKjxA+wkLc/DnCTJcwztIbALoU4dw3nNDukq1459SaKGxTwzHv4uGRcnQx3K1tUy1Lj
	 LH/9OlWINezVJErCOHjZOPLnZZh+J+cTCWzJdCnat8sMwq0Q3jVh0Ua5y8hbINvn4iahG
	 hCRi5ROdudaYJ0tTXp/W0w+vS8cR/CW+35zPls1PQPaTFhpbn34oOPv9NDkp42kW/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
	b=iTVm/eMax1jOQoZbEBLYY/zPYgi3lB/DdfYuchLjF3xsqnaU7LkPteRBNTfo9Kc4DgY8
	 dqbSCxGm7jRbgDYdlAm+/cfgPCzUSeomMGVWau2JK9I1vW66XK7N5k/JTemTdaR8ti+Yz
	 FcsMVtoJno6NXb/dgU7SIDqT4onh1caMHZfEuUZOF1bIp6DpqUo87wc9Mg6kG+HO0PnRV
	 SADQ54SsnI1rwtDzNsu2QEYwmrhPZtePT/V7Gv8bWVxGxRDUX7Ip89qOCD8f6kNzqtGV4
	 PW/LJkFHXELK5lXUWJ4RD3njltoO8KYhhDF81D19SZU3yAN2vnoEui03Hr59n4yDnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obrhgYsj;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3956E606A320
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 07:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3956E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obrhgYsj
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6621860eec.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 23:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182022; x=1798786822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
        b=obrhgYsjWvXHdHZrZsDcJtGBnOVehuT6jh8BETSI7aaYPb0KWhoprHAbEToQY58Ps8
         hCDqkAwGFqytRBiDVrCEj8Mx9dCbXfdHGIkOp2gpCbzr4qYDdU8H6csoAxGC02k6dk3J
         iK/XcugZ3lRvb+sOTaIIoheGEgFxvpUtgO3J10zHTn4QkMWwBPx/lkBNPbI1DKSF/kqI
         hUeQs2G2X8VnHG9QnQTO2yA8ng+OxEPShS9nStW/l2Ci0DPHQdd8owT61lJT+C2rCBRJ
         CQx8ZhhsrYdtrDs9PNh++Qbug7Rt6RTcLsQVX5BX+NG8xd2vgUIEItdcK3FXaR/EXZw6
         38Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182022; x=1798786822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
        b=NH+iA7Fa47622nmD2ktoIkgDEn6xb9aCeynnCh2e11rQ37rFXwxmgBFCe0VOjg1Mfa
         wY8J5bGI5umf01uV+rKtDRpdNS073e8ECTqcwu1rCE4upFtEAepw+RZpgThBkms3y2bI
         diZZlfVQw3ZbzG+wOSenvUlBOjU6DvmAAWHfQjD8bqG7elQVup5V20Gzj4OXRXgTdkkf
         T2aZacC8Xg+SmgqSlGrw2ZPw7BwwFz3sfcaJ/vC43yG4nD3NVIx6sSnpxY0F1oO47Epj
         hYRSedl9tl2N6Mozqiordc1ozkacEejRfghD66uS2X1hg9xoWVhf0znnXr9KhgYp+n1F
         QgjA==
X-Forwarded-Encrypted: i=1; AL+hErEuSu7wiDtqGiHtZMPpI2H+jB/xfpCqHWWYjFIsj9RIwQlhhg4aHsv5FlhjDSMP61x24mdsdq+dLYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHok4orWfXqFP/aEZ7oEp6i/IN2Z64fIF3rVpqJSm8TBgc4XFSx
	lw94BMlVVjrDFhp09D5cOJX0KcsOCyo8ik2dDH72d+K+IYexuLhU0WGLVnd8jg==
X-Gm-Gg: AZFdTZe42VtJukQcq58fjcP/1+pznVdkwwHmoWtQwAeRT4FiE61ix0XKSCfIm0+YQSd
	uf5bNm3okq6dX5KBV3mjraJVROJBzxi+n6+XgrbXPUSxCSvN/eaUxrDCHYEjbmJeIwyGV/Wf+DZ
	sHOLT2dupiVSUMta9BVgta/VYIWBeA0xiZ4brbwad8LT9Br44ro9PUrnAlo/avyCXUUgT4Q6ZX3
	hGUEoHKLT/kstWhzhaEmG4dSae0/NHbwNcYpO+Vp4RID2iB27/QuCGkRmc6EPaRuzhe9xdhxCaf
	xnMWW0xzPnkXxGjPS2ThAl66UYDa5ja715B6ZLVn1dsgWZS1mxLFTrrix23BqbfDdj2bckn+d6i
	8g7GjcgckmblA8tCpmdw4gJfQCl0U2ICws7Xe5LznNGl0J/rQyOX6/maWrqG+d2cOVCKfYIJRaj
	fHY3XwCOV4n48uAUaTNrh4zu6TwQVb6t0RX9+rHX76cUwt/FjH1QgEWZZyGBsQef9oIH0YD4iog
	BqO8x5LyQDXk0IuZIjZYdq3k/aYgs7/Lhjmz3TzxAh86qbQdBo6QM4N3WB+qx6SZc0U/g3ASCI9
	wZ8OPL0X37Fhsx0YrHT+9JUHotJzqXJA0OXgYPLkVMNGZw==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr16439246eec.15.1798182022301;
        Thu, 24 Dec 2026 23:00:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm21158074eec.28.2026.12.24.23.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:00:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: at91: fix clock disable underflow in remove()
Date: Fri, 25 Dec 2026 14:00:16 +0700
Message-Id: <20261225070016.191141-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

at91_twi_probe() enables dev->clk with devm_clk_get_enabled(), while
at91_twi_runtime_suspend() disables and unprepares the same clock.
at91_twi_remove() does not hold a runtime PM reference across adapter
removal and pm_runtime_disable(). If the device runtime-suspends before
pm_runtime_disable() (for example with a zero autosuspend delay), the
devm cleanup disables an already-disabled clock.

Resume the device in remove(), disable autosuspend, delete the adapter,
then disable runtime PM and drop the usage count with
pm_runtime_put_noidle() so the devm cleanup runs with the clock enabled.

Fixes: d64a818859af ("i2c: at91: add support for runtime PM")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/i2c/busses/i2c-at91-core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-at91-core.c b/drivers/i2c/busses/i2c-at91-core.c
index b64adef778d4..2961967ec15e 100644
--- a/drivers/i2c/busses/i2c-at91-core.c
+++ b/drivers/i2c/busses/i2c-at91-core.c
@@ -267,10 +267,18 @@ static int at91_twi_probe(struct platform_device *pdev)
 static void at91_twi_remove(struct platform_device *pdev)
 {
 	struct at91_twi_dev *dev = platform_get_drvdata(pdev);
+	int ret;
+
+	ret = pm_runtime_get_sync(dev->dev);
+	if (ret < 0)
+		dev_err(dev->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_dont_use_autosuspend(dev->dev);
 
 	i2c_del_adapter(&dev->adapter);
 
 	pm_runtime_disable(dev->dev);
+	pm_runtime_put_noidle(dev->dev);
 	pm_runtime_set_suspended(dev->dev);
 }
 
-- 
2.25.1

