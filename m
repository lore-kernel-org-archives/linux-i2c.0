Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838946;
	b=Cvo3o+wgsuDYKV6dif3JFmxl4CLzm88TQwlLXSHqmX4lhwtyLvMSlOBBdXbZ/L/weGyz
	 J2VLmIc9PCA39rF6QnYctB/JeA0B3+RJf00UPdgCfGAW8rF7eO0vLmp2oiww1Oe4sw36v
	 kN4BLj3Aduk/p1wV6CIQlVDIR12URpxDML15gUPjC6Scp7r0tErpUJENkNV1/DeXpNlY3
	 /0DYVzjFFsjOptPcVTa9kk3BVgfQnkvLDIXRarZjIhx0+jFqQVSKv0k0m1hxNeFaLOf9T
	 oFixT7BdN0IwYculoJ6XPHrwm03O86KXEEx2Q9XD9pqkR5JzoKTFBNY2EPWRZLtow8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
	b=VFWCY69Ac1WuomDyiYO2Lqr5qrd9KH7WbbrNatAGauSGPmpzALH3qBuOBkxvNSwWGeWI
	 YoZRdg5wboOhXA2fogZpppr0B/IeqvUx2+M4ckEKSxQVd7xRo9mOqcY2FLgcqxFpqabYh
	 ApiGA3sEAQiWzyxmcZw1kmdud0dJ8o9cqWmt7Egkp8FgrKAHXwLEagHVZ0Xnc+h/RUWFE
	 Q1x4006nYHxYIBrd3ZWfJgSUIuG7xdL824kwHomodgLz0AP8Ghy6X97/hA+WXkQlhwdru
	 l6ioiP3KsjgyEUZEUm2EQB4x+VRd7VlQwzAB0gzHG4etjKiPuOeCrp6jP/aUwYN4ylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0C5606A329
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 17:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so1704843eec.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 09:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838945; x=1797443745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=TOPnZLNwjjYL6P06gpdpAC4K0SVYBxhs1VVvCwMo+fnS2gr+QqLmG65TZWdVI7BsKq
         eZsHi1SheGQ9wIC4Kk85gSbPU1rl+8k/X4hBnhhH5xBNZOgIl3hyN7HH0qicF8K3vwFh
         pWFWUFx5t4vPq19uHF3RpckCXvUP04Zi9qRkcQxglVbwpGYQQsYnqK4GuE7PXxvXlOb8
         G1r7KOaUAtK3AmEbNWsVsU9HGU9UFXK/5NKJjuJli7B9G9jhh4JzxwhhnO9qST6IOGFL
         Z/OWnH/Hpo+pUbCpsFJUNoyV0PiVkDqDVbTTEljRGC0KSjxYSAPaV4KCOtX1irxim0ww
         NupQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838945; x=1797443745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=JaVpnU7jLQ1cjXBgmamHhQD7GQhEo7Qw7jMMivwCDu66dq8wE4ZkiI6wny6/yacaCL
         X4+ZI7C4jJYkULBaBLb4HFHhdquCn8bpAH8r3WfdPHzLHCCZfNJDwsltdqmeJYu70j3E
         tctUnShSDcR6nuqMqlxyQ4zQP3wI7yJQ+u3OHuPeZAPFCKFCE97//ARby4BKzIqjO+kG
         UH0E/bGbXBC39na597YTUsUIV9xOTFsLm4XGtcqjXEzf1saQVGw79rIwqBBm3az7gN2R
         vAVBeEydBXdjXvVqWwNblKx6iRqb2XFxCzDTmOnaqVrb+4FAqFKy620L276Rpp81AGhc
         XcIQ==
X-Forwarded-Encrypted: i=1; AL+hErHToRk3dPIXw23BJg/I5tKbEtPCulTkkY1RDSU9FidumlNIcr75uNORNxVSipMn9b9lt0YMpXD/Vd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFbvs2Y606UtyH71rafBpS3LquEc5kQ6T+Eu3dw01mZ1MsIbzM
	4PDrwyDlm6WtLtKNJLGibYYNw8qVnjR9ujd6OD3yJQb58u9cCev8L48=
X-Gm-Gg: AZFdTZf79S1a6JbwlvZopAQmMWCbfj/mAJC24iJ1n0n5xJljr4ImrjjrX9Yr/4PW9Su
	MAmIJaHqH6kIt86he0j4U8PgokBecq7JJiE0S+IELGblqTM+XLOSvUB4+ZLkUJE//USIKiGJIit
	cUpynRGOESZuHcZFV+aFVCiEZZWwaSdQU7SL1Uv4h21EwLUxIZeHT/FLF9x5crgC51gsnZ0O8mM
	ASMSUUhVx1LNQvPhxpxB+Yulvp/yEXTY8WXSqvKRoO8XmID92+e5WLh3i1Njpc+REyY3pyH5syv
	AQ4gQJhkRCggfhl0tdJiTM1l4iWCnH/xGRjWDDAU4TcGakLo/dYh4tRYWsrcZ4R/utJTWvcWduo
	XP21ML+84aZ2U1nUhQRuEjcVdQqTj5jg6zENPdZRnzcoE/D9D3MYg+lFy0IyWGvn6/xLU+/39ux
	PlVQ5zDnQWDuLJR7K2jRdt7qw0U499n2SRGsm2DSxR3PhC8Zd9Y74+NoR/duTQc2UhvKefg1eFL
	l9kMHspjLmyStSWQ5BgK9hrme4UjUJ9gMrc2wORi4aPI42tl3WcK+STPAp1q9xCnPJY5E7MWMfE
	PxKBSyAS+pXZhSkcuijOmqdqiXFEBh3qUoHHE3yaaDbBSr5Z9c8PIMuDcUEqprXcRP5+FUUSR7Z
	ZpA3/g091DiKhcA==
X-Received: by 2002:a05:693c:6399:20b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389bc372704mr3232968eec.22.1796838944681;
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm10493186eec.6.2026.12.09.09.55.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Date: Thu, 10 Dec 2026 01:55:38 +0800
Message-ID: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
today. Only a Host Notify setup failure reaches that label. The driver
disables Host Notify on Gen3 and later controllers, and earlier
controllers do not support DMA.

As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
the adapter. The call does nothing on the current path. If a future
caller reaches out_del_device with DMA channels allocated, the same
cleanup will release them.

Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
v2: Clarify the rationale; no code changes.
v1: https://lore.kernel.org/all/rc-b1-20261110-vc-182-eee62ef398fd@gmail.com/

Based on linux-next next-20261109 (630059a5a632).
The code is unchanged from v1, which was compile-tested on arm64 with
GCC 14.2.0, W=1, CONFIG_I2C_RCAR=m and CONFIG_COMPILE_TEST=y (object only;
no new warnings). No new build or runtime test was performed for this
description-only revision.

 drivers/i2c/busses/i2c-rcar.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rcar.c b/drivers/i2c/busses/i2c-rcar.c
index fcb15be59cb5..b5c964c367e7 100644
--- a/drivers/i2c/busses/i2c-rcar.c
+++ b/drivers/i2c/busses/i2c-rcar.c
@@ -1241,6 +1241,7 @@ static int rcar_i2c_probe(struct platform_device *pdev)
 
  out_del_device:
 	i2c_del_adapter(&priv->adap);
+	rcar_i2c_release_dma(priv);
  out_pm_put:
 	if (priv->flags & ID_P_PM_BLOCKED)
 		pm_runtime_put(dev);

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
