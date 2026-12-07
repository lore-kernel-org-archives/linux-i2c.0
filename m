Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664228;
	b=SKbxak3sf4xaBRyXZtPnFUdSn8x3WmrnrczZkcdcmeMoAou4bce5xGEa2/5lWW5xtlqp
	 aIaCjEp/Re4bUKxhZc1iLeP5bmgW9mK9xYGWjnnpLEwaaDj2GPkiEpKmaRqUv1bV5KCA1
	 3QgaqITlMg9UHT4qiXRBGoA+pbjHLCbPuPivuYuC7nUI6RwDVhdYm8lCOK/akIB9yIafI
	 DSPlZZRlbDB4dT5IswQd/luXefN9lMFl2rIQAQJYKaQPGJZtdRCCVs7a9JvIpMJJRoAlc
	 g5trKdkJoE2N+BSK11Yl6GlQCzbwyJtjDoWHcYLtMOLYSo8Jq5BfYcy33uclTr4KvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
	b=pgWs6q63wXkRcZ+ycQOQ4F8BZ43KNYfBdlOgwtIucnUERM4KNtLsmqCYQqP9AEzj27pD
	 YipwD2YcWWcE/Lx7uq+VyAc6qX9nDxMgD6n6lBOD6AL6uKuPDQI3J8yTGUTK+ZrvOLM7O
	 vUASqWIpe4kTUnOBI5tPfkLHXQMoPE+xZRjvNg7YtOiP7btJjFQmdtj4l4IkA5Sb921px
	 BTSDNxoLKn4B7vb3JOQzkKetfVBc9bfwfZdAGqSVxcF94OH4bFWvicyuOKPyDc2K+JyJR
	 v3lNedEfZUoy9ldV+uY7h3ukEL9NUBuEUzLiWhYjSxg4nfXeHCIWvHtqb8SUugx0Qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2219606A31D
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2219606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722341f8f.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664226; x=1797269026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=m55ZPbvNh4dcezKQbkHt1kNaf0NLNjk+c4rsOZh/7255BlwGxIQQ2S2/SbT8aPcYpL
         6ZQs+I+vKfgsU7GvgWxEU0QyNnbvpRFIzm5uvshYUz8WpgnSdj2LuomVQ0dJ8nnhowC4
         U1vEQJm7Jsh7vA4Ujekk5KWsMBAj+r7Qk8Hq48I3LYkyDfF4HnoYSmS8wosYiDKD10od
         TIEkVPOO5mt6l/Wimv+WfdBoaKMjZP0rHJ6BcCAXA8zeA+33ziz2yAzDsgQt1LHHtwSR
         FRhFkR89um8UiCfoK/3u/TPYmETwK4J0ybRlXpuW9uY77z+UCe7tWiR6PiIbFrvqJTAY
         Zbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664226; x=1797269026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=Qvgtkme6RCVHTRTVxCzQGwbU5skD09UYKxx7IB5FQ2U4a6RdJKBt4KJqWjXZxg1n8S
         CiDpqhjCAV7k6qtVAsmLr1tjSJYPNMD1WP6cvdTv23Wbn+29cjpNwClmx2vgRnZ4ReSh
         vblL2dGX6C25Vhtq29pLZxnQoZ6TvdOi776oIs/TV75uOPeql/4kH+FkJauB1mhPqpeu
         B38BEStw5kUUvhXEsWdo95UyHJAf+S7rFNZRbACWRUYpWu9q+3HIg03cL7RunRIhyc3g
         i5XFUrGMqejcg81mhpwYz9MXTUGeQ8aVRVtA9j3UKRzm6O59rPtvOKrHsYSNlpIoswPg
         iNSA==
X-Forwarded-Encrypted: i=1; AL+hErHZ4xB/QP4ut3Boc9xl1md2Sq81pf0Wkq7bhuRIgdFq0oNd8BlB3EJGYzlb/JP7jSWXElENYQ40V2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYx+ZBO593M1qDwZkSE/jZM/h1QYQNZ8TycrWXOA7B5SOA0Ib
	nn3Oqi3I02usdZusHMzPD97EgRH0Hdm7Dn12jLP+jM17PHx72XM6FzJS
X-Gm-Gg: AZFdTZdZCQfGbsOFYe77G7uwdmdIc47y822wznBaTX2wY2dmfFkhXWU9rX6ysCEhqWX
	scMVNex/mUBKSZGLUYJ7Ed4YnPWtoDLaWlzxqmTjYWt9pqkYM73nvjjOn8y++C/abKrj4SPNbLd
	V7KRBmAwjW922olQZHNQDoYvgo+7eK4JWCrU5szQyJIMQ+QlHp5BdsjqJZeYO+y8N82IzzoqaUu
	3D6twfqDIn3tcfn6xDKJW7xDGKtyFgyN/3mLtCxNXyQWVsB+/SByeKbb4HgKbn1bEtwMzY817SS
	7i9rkdW3j7XHF4FKrbk7h9yx2N091AnJUg+o7Cu3cpcpO7gwcjd1o8TnSqPCjN/C9xvxJK0Z6J5
	InBtCHmf0aOa1ZKX1C7tk+AEP4hDD9rL2BkuDjSCcc0bhIMqemkQtrlDMiVS0Vhrl8M43lrVERe
	6Lg1Qq85ORYJbDPvlA5+H6C9F5qB0usAJeV27tElwHCOU2k8PV8taXaIoUwxiAGb8J7R5AWAqq1
	boiN3X3201OYVCygkV8VgxdHnouA4Xl26oA2l+/BxIwb0rYarhRi0V39Lbox2snTmys6i2o2L9w
	eCF2YEWQMTWv7Q/Csclm7+lY/5N10mR4Lx8=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4dc87ee2b03mr3684562f8f.21.1796664226220;
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:45 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Mon,  7 Dec 2026 18:23:40 +0100
Message-ID: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

A DMA write to an address that does not answer leaves the interrupt
status behind, so that the next DMA read returns 0xff for every byte
without an error (patch 1). It also leaves its DMA buffer mapped, as
every terminated DMA transfer does (patches 2 and 3), and it blocks for
DMA_TIMEOUT before it fails with -ETIMEDOUT instead of -ENXIO (patch 4).

Tested as v2 on a Colibri VF50 (i2c0 with DMA, M41T0 RTC at 0x68), each
round a 20 byte write to an unused address and a 16 byte read of the
RTC. Without the series 124 of 200 writes timed out after up to 1.08 s
and 163 reads failed; with it every write of 500 failed with -ENXIO
within 10 ms and every read was right. v3 does not change the code.

Changes in v3:
- 2/3 split into a helper (2/4) and the unmap (3/4) (Frank)
- Reviewed-by from Frank on 1/4 and 4/4, rebased on v7.4-rc6

Changes in v2:
- 2/3: new, unmap the DMA buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last byte the DMA writes (Sashiko)

v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 52 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

