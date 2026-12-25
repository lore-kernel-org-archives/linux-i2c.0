Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195297;
	b=v6e7QXyMjXUs/GvLo67/48zt5any2SBeUE3+S4/tb3XWjU0JMpMz8+DpSsBWx9Etuj3t
	 e5sShWvKJtuR2/le+SnG1clUz+dH82z5h+Jnfkm/6MXtndw5MLA/oW2ZNjTnX2DAw7dyQ
	 Y6aJltZFgOOLSaFGQWceuufsC1wbgaqMVg7+vJPJ41yobVi3mx3viBWgqWkYujK2hAojO
	 uyxS+gYDe7QViAZ/q5Yqh56kNpC+5T43J40lfp9sQFFXA+CpYbRZHtG43U/RknnEC6mHL
	 OAJHGt1LmPkTZ/e2FFICCvE4AD0otPYi98FNXSFu4BlHl4dHtPfLuveVgS7pHLfUB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
	b=EgikFSaAuJT7JlR2PQ6CkHkyk2GdEg4gdTtAgpajkOJ168k02ORKdL92v10DafejBJoC
	 B3QfOVnXDvFjVOH//F+WeC7iUzKeAfr+AhvVwiQEdMK96iYhYLmF2YqjwN3SsA6e0z1dc
	 OuGa32xuBb3gD/cmWAAIoOA9UERp2ser/FUGN42l813DCmfYU7d2ESEIUM2eRM5NPawBK
	 XYec3oCCr6eHV/7B8TJ/DmyE9lQtScN7qaxOX4pplioO69U1E5cBiZKhtcWhcfVGu5FOi
	 EEE2PieWom3lU4+1kzBtMvdRKwjsCaC1owIwLq+m5Lu/iUKr19NCxXSz3xE65TaRLUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8D0606A31A
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so25882875e9.2
        for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195295; x=1798800095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=jZ7VsK4uO6qxLe6bTqnKuHFQld5ZbMckfqtLDZ3lYfQgUNOEI+F+nE93koYICh9xNC
         yxpoYeqrZzNZkhZ1fJTRCLn5zQSrd3/Yp+t/KKwQ4b6ioa8tapSwjw4u0S0LTICQpBgp
         nZqz+Y0cCfVJkYJhJpUw+ZZRWt/lrpYLudZfiFOhClnoDGfTz8dSnxEWp0VNU75gFEFv
         yU/SoLU9bQiMPNq9EyvQ0LLLKABjsV9uvcoK0iLY27FVELDi98aAXPbU8wgjMbkriFus
         I338u5Zzujy5PesHrzKCKRfQRRSEmEBd+i1Z6J6Nz7pjyiUuYrTbc1liUhsgslCSvm5/
         2GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195295; x=1798800095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=ZlxX25Ger5MkO5GYHizvxGJ51FhSmDZJkm7nE6PBPWczUBDBhDC4p+RVDm2HBtjBgT
         K8Ycbc86pIuZ2GZLifUPRYIkHe8yqmgDbbStI81DliUwGSsNxGQY097ZuFIOTgGswkLw
         AprQc5QU/WnzTdFGR4COLvBvW62hysjINeGVoscdea/6xKL4mJZQSG/mOhDkm3JHOfgk
         TJ9dMhp54B4lNPyXYuQpSU+ZgZyyTuuEFCD7ovCadP/YYRRPT44tWwMw3ntup59oCl1p
         S3P1/2XvDNN6GACE6Y7yPEDucpkY4AII2mjQnptfV8aawbA9g+OWlTsbb/ANd8LihIJW
         GlCg==
X-Forwarded-Encrypted: i=1; AL+hErH1vn/wFJIDNQaARsV88/tkJTiQmuVDAif2bhY0tYpIlZkPgs/l5WmRq9QqOiIggPGjJjzXFVeVFUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR6LhaOrQLiGynJXMIJJaApzYEHNLdEdzl604i7X5CJurEYw22
	izD+VZVrJinAmWA8T2RP8rc7vTXJ8uXlZpjsYzelyALuB+ZvbLDLlsBG
X-Gm-Gg: AZFdTZdB5OPTLzHwOAoeCHIRhAcYKx8SufdLfrP3yXJclUvtsqaXUFwHZS4egRQcwVS
	68rcJAPwSB8rx63OHAPEtWJl2CHB1sqy65zC/mRd5xLMl19UgiDl49bzDAnXreRdJdjIU0pSXw3
	qipzt68ybZUJ97plUwOAanZrnjXj81oE1TLwYoAerWAUUOZn6kXiZu7ievHS4xssE/mOamluQFn
	nI9ix+bv4bIbo9+htkqErXCOZ9s9SrCDJj3bIqzplwPrzQdPsaHae4YgQ3Goi/8/mwg4v+7xpbx
	q0TmrZ6HFOCmXZFr/yk8ROua1S3GRVTHrxxNJU7mKfrpaXp9K2xf6lop/soGvAcUIlAi3Y4sdRj
	gO29vWoVpbDSGk8v04nJx9JkiwW9RJC/44J9bV4wQDsUrRA4WhDYUu0WzFveKMPtNlMkZaOItUP
	sEMm93uVOdGkpAr2SCy9nTj7BMr7RZE7wL/B4RZrA6caZioaLuhc6k5GneQqzFnTBW5A2iGmvDw
	g9MJSam5YFZgWMyCD766Yb7h2T+w7iiPiRhT54gcM6alQRfnc+sXl5MLLBdGwgLqUGguvSqV7sN
	c85lWhQTWkwvhiz5IOBnDMH+diQNW1/8fLeH40NnuGmHK5GRusL41nU14jgIqOVe+QXmy5zl75q
	3eA==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr200767375e9.24.1798195295167;
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v7 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Fri, 25 Dec 2026 11:41:31 +0100
Message-ID: <20261225104133.1249134-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 75 +++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 18 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

