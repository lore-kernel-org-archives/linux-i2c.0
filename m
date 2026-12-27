Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351530;
	b=X1OaIn9D0gkPIfY8Fzvof0RnUzVYTzftRBkHLNfPTxAi1SrNkhhbDLE7OAIv40Rf5zX9
	 rTd/XzmgkdlcYznaokx7d0HRxkXSP87T1TcFMCdWZniNFMoup5lQ0wmZ2081XaVyr0qci
	 Q7dRF0pHOWbRSaGPjo6k9Xpz3oO4FIoS7uz80aiyllezBdbkHyCdxQZnMziYzZCIO5I28
	 xDzqm7jc4Fei85cQhiz9YSh4yKibA+bW8t82KDUT5PqxkkYcK/XYxHFZ4Z0f5gh71Pkhx
	 ptSdCz0YePPPHyJsMZ36R6jYWI4Q272iY/oxUolGA/lMqfjRrpRkEaTQqlDuXl8/6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
	b=rIltOxOeZb4ByRZXEmoh8baQ/0fjuCfGD2KNPI+Whugczcl9ZVCGoKKe3mpb0hACe5iI
	 W+c90m9zfaL6UiQjeIcutWNmbJ8QSuXY8nFyZ2tArRxbQn3Hj4YQb4GN3HDYXaHzF3Fzz
	 7K5BuondnqpNQ9QxiExX3hTCHJL+VN7Op94T3sgfieArWOiV8cLGS6AcXynNF1yYgdPaZ
	 aNAnWrdFXobBF1mEMMOBCHJThomdwT/4a+EcmwjYrogfn49zrqwIZS39umaQ20/N4p8jo
	 7IX7z0ZUb2KMJe+YXTrv/cLIeGVrSfpT3qrxJSU+5wtAdJrlhElyr6dPp73gIzzglfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQQCAvt2;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380F3606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 06:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQQCAvt2
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso30432015ad.1
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 22:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351530; x=1798956330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
        b=MQQCAvt2dYxiGZ/WVPWFuSjmJp8tSgCIDBpHq86b4gJvRw9Z/lLM0z4TTZfP7C3+fV
         rPL4MW6zki14NyxGpzeD5GHAVHOHxyEePPcPLYWzuQUxLb+SuI/2tWU8G1GCywsarUMv
         hvPQsh7xpM8x13/G3d6Jnd83sGW1SjHtqva3WwKSPJP297g1cdDKIMHg77yWDothbLID
         XD2stYISHj+x3qE/aRY5oMXslvXmXPL/Ob5FU98+GVPYDE4YZOnLliG6ZcUeF2Oet+jV
         8WzF4SrgHCvAgeVabnURYLAHo1RRn4FMyM5X8xSiTm9EqN2F1ToxpXWpPPyCJ/53h3MO
         Q/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351530; x=1798956330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
        b=oxS3wKtpSO7fjcsOa5YG8+68rjXu8HyvtYoXyAT3WN9uY0JD0BcLv5ocS6FyX3pz/2
         syWGEAxl+xANpabELBTj4/2/6g7rzlYcLCmB8RRYhHPCBo7TyNJKgfVUnmfMAA3Oc4Xy
         JrG11PygSUbghSYh2cjsxW0mnEQOtVrOr4AFFb8c4KnnVd3gtfVH7coXnN4hfWlHbcac
         P2EF6Ewsq1uY0tFprAv75BZVf7U32hABfu0uLrkPVO4xVdiyPC5JN3QIgb75w3jPSZC+
         Px0fjnZhdOpI0WTd1zOnQ1BuAP4jQnBh0DRVZx6CJysdpIml24NhPTcTWdgfhVTmDoOj
         NCYQ==
X-Gm-Message-State: AB4q+uESgRQfJQOCd7s7vQnqiUc/dY6HdndfkscK2L4JVCC7jRekArfU
	55AKyobsGR8R9BtMAnLQHJYmpplv+mje1nZABD573cvUAwopzqUsWerP
X-Gm-Gg: AZFdTZenSgpqHCTnUA6v1b7BEQBfkVlonteMKNYQNrYeOOS2golGH1J3Qbg2RLLiUJw
	6AlTfUAL8XCIyq3Am+ewxZjvM0MGNC+oI0aWk0OEcIQ/MWbJ2OOEs3sU3OOt29ouA75HTrzHVnj
	5qb4DX1jyFwd5pns0/ojDf/BwApLJyQzYCb4qzAc3npI2DMaLfv69kbwULNaosbR93Y8fQWFJEm
	GKLw5tPOGsQLTqsvOzyQEl/EXo3T8sMcdT10ZJrI6/hkhW6C3OXzQzU5baHvjaHrHnCgqBZ69y0
	AsTXkALVXJUwC1W8aD7iSr17pplUZIlOvkvqCdEhdxRKDlntaqqenbDY2DnHQP5VL9ZO6W6hjlo
	/Bd6izRncdLrQXML6/5ifFfvCJScdRxf2unbR9d2Lcaii9+WX4DIVwE8ZFGaptc992M5lBLYDoE
	lsIabNAVNgHhwkNJXbzhMm3/LwqSuiNazvN8LdTwZ06zDppncdPRA7JybSz5evUkj/iBdrDOrLg
	nMJRzDUbaBxkSvEFouBD9r+Grk//JtxXGix1eh7kBAWd+nQTKhrq3pEzGDCluSE1GZSTN1CPez8
	Q7cjflX1pkNOZ24rKNb+8SpM3hS8eERDfxqNjl73O3uBWlyc/w8p3Ts76RsQyRuJ4woCAbhbqfq
	ZWj4+z2s=
X-Received: by 2002:a17:903:228e:b0:2f0:3d6d:a089 with SMTP id d9443c01a7336-2f7720fd508mr131883355ad.1.1798351529549;
        Sat, 26 Dec 2026 22:05:29 -0800 (PST)
Received: from l3g0land.localdomain ([49.47.195.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm127211375ad.56.2026.12.26.22.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:28 -0800 (PST)
From: Saikishen PV <saiikishen@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Saikishen PV <saiikishen@gmail.com>,
	linux-kernel@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH 1/2] i2c: core: Propagate SCL read errors during bus recovery
Date: Sun, 27 Dec 2026 06:05:13 +0000
Message-ID: <20261227060514.2259-2-saiikishen@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227060514.2259-1-saiikishen@gmail.com>
References: <20261227060514.2259-1-saiikishen@gmail.com>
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

The GPIO-backed get_scl() callback returns a negative errno when
gpiod_get_value_cansleep() fails. i2c_generic_scl_recovery() treats
any nonzero return as a high clock, so it continues pulsing SCL. If
SDA subsequently reads high, recovery reports success to the caller.

Check the SCL read result before issuing the next pulse. On error,
jump to the common cleanup so the adapter can unprepare recovery and
restore its pinctrl state. This also preserves -EOPNOTSUPP from an SCL
read across the fallback for adapters without bus-status readback.
Document the return values for get_scl().

OpenAI Codex helped draft the change.

Fixes: 5f9296ba21b3 ("i2c: Add bus recovery infrastructure")
Signed-off-by: Saikishen PV <saiikishen@gmail.com>
---
 drivers/i2c/i2c-core-base.c | 7 ++++++-
 include/linux/i2c.h         | 5 +++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/i2c-core-base.c b/drivers/i2c/i2c-core-base.c
index 3f411a7ff592..f2dc611d71be 100644
--- a/drivers/i2c/i2c-core-base.c
+++ b/drivers/i2c/i2c-core-base.c
@@ -250,8 +250,12 @@ int i2c_generic_scl_recovery(struct i2c_adapter *adap)
 	 */
 	while (i++ < RECOVERY_CLK_CNT * 2) {
 		if (scl) {
+			ret = bri->get_scl(adap);
+			if (ret < 0)
+				goto out_unprepare;
+
 			/* SCL shouldn't be low here */
-			if (!bri->get_scl(adap)) {
+			if (!ret) {
 				dev_err(&adap->dev,
 					"SCL is stuck low, exit recovery\n");
 				ret = -EBUSY;
@@ -284,6 +288,7 @@ int i2c_generic_scl_recovery(struct i2c_adapter *adap)
 	if (ret == -EOPNOTSUPP)
 		ret = 0;
 
+out_unprepare:
 	if (bri->unprepare_recovery)
 		bri->unprepare_recovery(adap);
 	if (bri->pinctrl)
diff --git a/include/linux/i2c.h b/include/linux/i2c.h
index 6a847fc88d25..3307d129b098 100644
--- a/include/linux/i2c.h
+++ b/include/linux/i2c.h
@@ -639,8 +639,9 @@ struct i2c_timings {
  * struct i2c_bus_recovery_info - I2C bus recovery information
  * @recover_bus: Recover routine. Either pass driver's recover_bus() routine, or
  *	i2c_generic_scl_recovery().
- * @get_scl: This gets current value of SCL line. Mandatory for generic SCL
- *      recovery. Populated internally for generic GPIO recovery.
+ * @get_scl: Return a positive value if SCL is high, zero if low, or a negative
+ *	errno if the read fails. Mandatory for generic SCL recovery. Populated
+ *	internally for generic GPIO recovery.
  * @set_scl: This sets/clears the SCL line. Mandatory for generic SCL recovery.
  *      Populated internally for generic GPIO recovery.
  * @get_sda: This gets current value of SDA line. This or set_sda() is mandatory
