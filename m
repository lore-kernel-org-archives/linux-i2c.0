Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362198;
	b=4gNdMlTXj052iSfdoy7N8TBOB28qqNOyQCi2Y422ws2uadFq3x5JNYvskEyj5MSMxxUY
	 I78CVM72QVNGR5BPrF6xIPSZ/2bt2zPV7ebPYbl25iScO7Uv4jHinRyAZuJAIHxswJW8q
	 Y6q8AcYzxF5TaZnvmid+7GHnVV3qrYyjNrK3eShOPBqvvcwiJCdzk0ObejpRSg1x6mC3x
	 +VwqPXxjJWldWiDl1hWULe/q9QcODDq49v6IhlKgtwe28mnRUSONoszHzfDVr08fondzn
	 5v1p6us3mwJoNf2wIDw67Wv+TzdVIov9pEk6Ar7reFlQzkogGfCR2ObVsBweVF/YFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=40TCHYh/IWtwyluGOdEALQIAXath1hlNzarxrBhpQ/s=;
	b=rMc8l7C9Ng5E0SwjS7cLyOey0/7nV3zxR+ahKYP5q1C1hbtu9/AfjZnMYDqBI6KyCL9T
	 VrPyJRVIsxsMXVArwJxN34h/EN7VIgV+CJfsXgu87H3O8tzXJIQv3UDRPE4cN5Tno94qo
	 D76eP50i7AYIJTHAYKNyiTumqgEEGkgKwDlU2h+US1Qfwl8IXdPwmXMb7vJabEIb7R5dW
	 GO0fKI/7E5gfFMWaz1TYRfhSR+AQrVKnHrRIvABWXQq2tpDZmIKY4viOrHVPPh2zWZYtb
	 d5rJAIGZ4YoYpzJXVz7yQCfb4P8i06a7UTogc7BTmgGS9FdfxX7f3d/6y6qEkxvGavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwHdozDX;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927A5606A32C
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 05:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwHdozDX
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05bc71e01so4038035ad.0
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 21:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362198; x=1796966998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=40TCHYh/IWtwyluGOdEALQIAXath1hlNzarxrBhpQ/s=;
        b=cwHdozDX8jsmi/x5mYyuWUidnO9rCadhByVQge2kFEJ7Cvy2vw/ZcGt/N68xqOAABk
         LGLek1MB0QymXDWZgAG3E9Pal0+X6m6HmoZcG6EvoIFW/JIfKyW16KUambecHKCaakyV
         9AmtvXvSXPYCuFE8UyQI/KVh2fjR9xrpJ0L6b9qwB2jxMqq8Ru8Of4l/hJ12SpCbEtpy
         ic6K9P8TESffSxmt0vXQ/Qz3DtN5fW4EjK0SNgVQJPtQTT0OUios72R5I3WKplM6UP+U
         5QRtoxVDfrdEuBKdn6eW56DtxjfSzz4m4uxDOlMwb1LtASVByqJa30B3QjtHODDRoiPi
         MHIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362198; x=1796966998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40TCHYh/IWtwyluGOdEALQIAXath1hlNzarxrBhpQ/s=;
        b=XBufnymxxK96PCfdv4v9KdDPnOf+ADHQQDxM42qW573CCbh9nlPnYw2EvYJ5oVeMkV
         Lejm4Vqidx8Z0zViLo83T3GhFos0F1z5bcgYTOlEKb4lOYYXqK61W6r/2tyDGpte1HC6
         movFzqnhMDdvK09axxZzQAbA73sYjeT4vNwfbEM3i1S0GxWy4xygOl3LxViw00AEadlM
         pJ93mY0wNQXgjO2qcyVuuxTS8taohxyQ5DsbEnM1rT3d3O1lJZNWTDl3yy5pjJuVw91x
         PLQoZCtLSsi5BDCVIjNvwf0DOuOCBS8peCsTwC5TYPKd0Bptxx+2Ej180t7AZBv1RZ6o
         yFBQ==
X-Gm-Message-State: APuU4Z9amebxXAvBRGW71hLXMgxw5akL/Ylwaz0bobH0/385CBo/z45q
	4sR+1UHbOrkr0TNJCukZFtCLS+xUlG7VsVHsWwBTkWrR8S1Um49HXcRM/1u0oOiR
X-Gm-Gg: AZFdTZfIHAKTiKN1nbOvt9X+40C87XjalQmt+wKtTFe1bLDTDdF5GzxBQuIcat4VOLK
	NBlVVOsbtDd54yT/wBpXe76vgO8kgkJ0nK3WYQY0t6Jzr6PMc1IaDTUKsqbRbqNFZk/TYq0j/eg
	T0l6vrdQohfj1dWmr0pPuY7XRIvY7if9e6lbjz74gC+sBfH6uXJ8lZ9D6d3GGqI+tc7GE2WXQXU
	7R5BGxHAvfYUQ8xuoANvVwMm+Jx/66DKbfcFJdxpeEWTee+ZvTmqieKqhNF78FoSMuXzZrVdjfl
	re3886CfhtT1f2cF+ggfO53x8ZSyPuM9V0WfBHLuRvJbFBPC44immsrCPdamR/d8cVzRvRD40mA
	97ELAtXDTz0DbRv3bqmrpVpqOVFKXH7AfYvvedncXfyIOIVn4d0NuLs+gxgzgSUuSE/jL1A6x0y
	uQmXlN+9cLPkCo4cRLSyDbb4z4+Pf+hqG4cA5ko46dUZlNz+G+dKmutKD6fHcfRfVlqGlWeqevy
	ywnEUja0l06v/SG+u9mlCjOe+UMVVcQrbrwhlZu4HhjUN1Ihw0s4XmCyZmp/nJC2gw20Fx3VlXL
	EIlem5aRnWcboEBYh9LAP/iOYTn8ucxKIZJpB89grYPW4+Ae6xHk2D1zVPrXcthN4dIYcg==
X-Received: by 2002:a17:902:e847:b0:2ef:e0f6:b8f2 with SMTP id d9443c01a7336-2f1ba2323c5mr9013625ad.51.1796362197310;
        Thu, 03 Dec 2026 21:29:57 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm4965845ad.3.2026.12.03.21.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:29:56 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] i2c: core: default read events to 0xff in i2c_slave_event()
Date: Fri,  4 Dec 2026 13:29:16 +0800
Message-ID: <20261204052916.2712613-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

After I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED the bus
driver sends whatever *val holds. If the backend does not set it, that
is whatever the bus driver had there: for i2c-aspeed and i2c-npcm7xx an
uninitialised stack byte.

Backends have missed this more than once. 2a14e91b6d76 ("mctp i2c:
initialise event handler read bytes") fixed it for mctp-i2c, but an
early return in the same callback still skips it, and ipmb_dev_int has
no read case at all. Each needs its own fix, and the next backend can
make the same mistake.

Set *val to 0xff, the idle level of the bus, before the callback for
the two read events, so a backend that leaves it unchanged sends 0xff.
A backend that sets a value is unaffected, and write events are not
touched. Update slave-interface.rst to say so.

Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Sending this as RFC because I am not sure the core is the right place:
it hides the mistake rather than flagging it, and some may prefer to
keep fixing backends one by one. The two backend fixes are on the list
and are useful for stable either way:
https://lore.kernel.org/all/20261203063440.3753378-1-ericyunlinchiang@gmail.com/
https://lore.kernel.org/all/20261204024210.3013397-1-ericyunlinchiang@gmail.com/

Tested: a local KUnit test (UML, KASAN) on i2c_slave_event() with a
backend that ignores read events: *val preset to 0xa5 stays 0xa5
without this patch and becomes 0xff with it; a backend that sets 0x5a
still gets 0x5a sent, and WRITE_RECEIVED data reaches the backend
unchanged. Also built for ARM (aspeed_g5_defconfig with I2C_SLAVE and
MCTP_TRANSPORT_I2C) and booted on QEMU ast2600-evb with an mctp-i2c
target bound, with no new warnings. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 Documentation/i2c/slave-interface.rst |  7 +++++--
 drivers/i2c/i2c-core-slave.c          | 12 +++++++++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/Documentation/i2c/slave-interface.rst b/Documentation/i2c/slave-interface.rst
index 3f0d320bc..0d38f82e4 100644
--- a/Documentation/i2c/slave-interface.rst
+++ b/Documentation/i2c/slave-interface.rst
@@ -84,7 +84,9 @@ a retry of the transmission.
 
 * I2C_SLAVE_READ_REQUESTED (mandatory)
 
-  'val': backend returns first byte to be sent
+  'val': backend returns first byte to be sent. The core sets it to 0xff
+  before calling the backend, so 0xff is sent if the backend leaves it
+  unchanged.
 
   'ret': always 0
 
@@ -104,7 +106,8 @@ should be nacked.
 
 * I2C_SLAVE_READ_PROCESSED (mandatory)
 
-  'val': backend returns next byte to be sent
+  'val': backend returns next byte to be sent. As for
+  I2C_SLAVE_READ_REQUESTED, the core sets it to 0xff first.
 
   'ret': always 0
 
diff --git a/drivers/i2c/i2c-core-slave.c b/drivers/i2c/i2c-core-slave.c
index bebb7ba67..6fb34e388 100644
--- a/drivers/i2c/i2c-core-slave.c
+++ b/drivers/i2c/i2c-core-slave.c
@@ -86,7 +86,17 @@ EXPORT_SYMBOL_GPL(i2c_slave_unregister);
 int i2c_slave_event(struct i2c_client *client,
 		    enum i2c_slave_event event, u8 *val)
 {
-	int ret = client->slave_cb(client, event, val);
+	int ret;
+
+	/*
+	 * The bus driver sends whatever *val holds after a read event. Give it a
+	 * defined value, the idle level of the bus, in case the backend does not
+	 * set one.
+	 */
+	if (event == I2C_SLAVE_READ_REQUESTED || event == I2C_SLAVE_READ_PROCESSED)
+		*val = 0xff;
+
+	ret = client->slave_cb(client, event, val);
 
 	if (trace_i2c_slave_enabled())
 		trace_call__i2c_slave(client, event, val, ret);
-- 
2.53.0

