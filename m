Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418838;
	b=2b4P9Wf2RwK89GmKEPVxbY1mCAJ4F+7jvlIyneMLcuTAh4EBmSOygsQwmfqWoe8PeW4H
	 bfC8XpRx3Tr94+zfvUZVa7xEjjGtWjy8nW/2HbH5zxY9eixCRRIa0xM/jLbWKUKa8x1Gg
	 +0VOM76bc8pWqvNOCsAMj5/Gg1GXZ4MyymFP0wNNwiDUW8U75RhHyhjGsS27sv903fbKu
	 jmbqpY2THKoY9Dh2HRodWbkFZw0Ev8qb8wfXSqRaivGz+01fLfHzbswtuuHgzcR6l/B9B
	 0R55vVNXbQ6ziiC+vCw8OvwdoudjyGv6MVvcvde5ZAAfsgz78brTOQFTlZVUOlV+GXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
	b=10BKeie8urCRRHAlt+kpSgFhY3d9FDtzX+6EyxYDnbDIaeAnfQZupM1smB8N6jjpDF4l
	 PamR+ZSWel/Aaoh4xlxyRiZtGs5/EWtZ4XiVpujU4YgF2zzgo2Cs82+gtckFlr7fMczmH
	 dY0y2XsShOxL4bWQeav85UGr3QN62Ha8np9ySK3lHC8GwNSsHMdLuDLYXWF7sWaBmZKDQ
	 hTzMSSUd0VYdSCvnrnHIDAnfXboApSURov/nFnlocaKvlPEjNGrw04zcdInSsXt5NA+gp
	 Aeqf9ArxWWltu0epN61eh6ihd75g+nSSPQGBioN02iP1HB4dvcPudRkaC5UzRzXbIgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMH9tYnm;
	arc=none smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6B4606A327
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 11:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6B4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMH9tYnm
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c526a1ed0d2so83125266b.0
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418837; x=1798023637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=VMH9tYnm2MAdCf3fuHil/vPrjGDwz6Dl0zq9zAylhQd3flEE/QvoMfhKTK2tXeBS3P
         KClf/U0SuJTYYDi2J1lvESnt0YkyDxJHNknPJm09pd+8cRlKWpDXZR2r3zZnWakWsDPM
         VEjP6+lYtq1awdu5a+l2XNVqB0Y70eUmelLeoD1qqMgKKAEsvVRGuBstyQBLZ3jIhQiE
         yj9ThLm3WkaiDNOpufAGN4DAqANS0uJJpG0xR75soHmf9GTjbQSZIhMo7V2v40B446gx
         wnvHBmP6wW14wLeC81ejIfRXFpIGmsTRM4nuet3jaDAn3/JPcLA0HsJH53lDqUawmMEi
         Ro9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418837; x=1798023637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=eQzM45QzGXwgx+Zil4NXO1pySlYMQBizFnrjaRFJ4uwc/NY7TDV8OJU6a30nf9oS7f
         U4aKR7MffH0NjhDn5vJ50hJPrOE/lRpvyKsCMBYBYO+Byc4HA+QmdmGuW5mnNT6QII1D
         pCW4MiehT5gtj/v32Slrx8RNF4WuC/YX6CV/E58ZzqGnDrfxPdXZUhc120hb8EMDMZzH
         NPJa/FY3TPVdftX9vL2/9mJ4dyMEL3F9s4vY1U4yKvNBLlRvVhJuTJW4rLQpa7H2m4Rz
         cQKF4Y5vfytOHWZ+DMJeumZkgXQEJJaIQSleOeroyZ849Dtl5rCdGgLj4OrTN0+cg9xJ
         ze6w==
X-Forwarded-Encrypted: i=1; AL+hErHpqfgeF0sOmzykPNPaOEtc5XOgreE2p7jVDN1TSB410GGDk5pfeaq7H/YCWnoQvuV9bEj4UMr51lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX+9YYlmU6NIUpVBOlIutd5FdjkIK6YtWJWNdIEED4tQRPQ21r
	ZswFhLEKlLN9asfg1WqXtpH87H0XJ3c84IGZ1eTQ8bRb/vq5Qx3l8DsG
X-Gm-Gg: AZFdTZfrllFKdP+WPDgh1M434kgx0fC6B4bN3x4wr/6738V198sosWvWTmo0TpFrBpq
	I7yA2ECcvaFmxD1RpLauHfAYULp1gCjubqSgLISkzeAZfvzdFtiEB2O6DBjaUMqMZP/T/6vfWCO
	cd+KT4XoL/rEXJ2UlmrhRBTWMYPVbjrINBhkP7p51bSRjJ1KCbBEBDob/sVTwZYAEgA3mUVUiTT
	7ePzCbPUiLF+A13CVcMTZJ9xHahGYGErxcfJ4XSboVuZJOYZDTHfXegCd3rfrdcyhSmzU47Ar8z
	WNrEJkxRcUxoVr4/MCzHwZRgZWE8vXeDsBc9LdKhcMPQQCFJLnhDhNVzDi6JmhI3bb7fRWIV9Ke
	vxxYXwrXyYLKo0CNgeiwp2Bwf9aqkjKypS5qQOSwLFD5I1Zw0H4X5fB5xERcQb16dOov/8lDEZg
	oI6CN6AvQSVNv4xAv7zSWyO1mHnmJhgEw0nhsUzZr47sYTtmSBDVPywKL4fVLwsyvhb++6vTpbU
	sC0VGFR10ZOdT8v2bVyDVaas6MDh+VLqvNvsItbocHL0b3QT7X6/CeAlEw6OISDlD5uJmNgF9bG
	LUmcBT6BxgQfKrdjm1XGObYsHbKeruvwK3/vxROLZ8pWKvOFRyi0DAKWsmNTJDfVobNXZDo0dg1
	5PwOedTPSEqVtlk5ljxNDd/13WyUOHTkdg3fuu03XKBFqpX/lAhkWA+y6jcLmRBU9c/j7mAHMd3
	yv
X-Received: by 2002:a17:906:478d:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c567516dccfmr129834866b.10.1797418836359;
        Wed, 16 Dec 2026 03:00:36 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:35 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>
Subject: [RESEND PATCH v5 0/2] i2c: i2c-xiic: fix clearing of bnb irq and waiting/ clearing while atomic
Date: Wed, 16 Dec 2026 12:00:30 +0100
Message-ID: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Dear all,

Resend due to inactivity since Nov 24. 
Is it ready or is something missing ? 

This patch-series fixes the clearing routine for the bus not busy (bnb) irq
plus the waiting and clearing routines while in atomic context.

The bnb is used to indicate that the current transfer is done.
A high level view of the software flow for tx:

* init i2c controller
* prepare all registers ( fill fifo, enable irqs, ... )
* start i2c txfer
* clear and enable bnb
* wait for completion
* ( serve interrupts )
* ( bnb interrupt ): complete completion

The datasheet ( pg090-axi-iic, Interrupt-Status-Register ISR)
states that the bnb bit can only be cleared if
the bus busy bit in the status register is set.
So the iic controller must have recognized that their is some activity
on the bus. ( Start condition )

Currently the bnb bit is cleared without checking or waiting for this
condition. This can lead to spurious bnb interrupts.

Andi suggested to use an atomic-save function to wait for bnb.
This was applied for other waiting/ clearing functions, too.

Kind regards,

Thilo Zirnstein
---

RESEND v4
- Add Reviewed-by and Acked-by Tag

Changes in v5
- Fix timeout for polling bnb bit, set to 4us
- Link to RESEND v4: https://lore.kernel.org/all/20261118101147.3350796-1-thi.zirnstein@gmail.com/

RESEND v4
- Add Reviewed-by Tag

Changes in v4
- Fix timeout argument of polling in atomic context

Changes in v3
- Use atomic-save functions for waiting and clearing.
- Fix intendation
- Unintentional changes removed

Changes in v2:
- Unintentional changes removed.
---

Thilo Zirnstein (2):
  i2c: i2c-xiic: fix clearing of bnb irq
  i2c: i2c-xiic: fix waiting/clearing while atomic

 drivers/i2c/busses/i2c-xiic.c | 70 ++++++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 13 deletions(-)

-- 
2.43.0

