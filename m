Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302156;
	b=cxkQKNZhRxoVAwZtTzsbQFFaX7cNgX4gmhIRm7AIl+DrUcvKWc9G/oayDnHomVnF/Iy0
	 q5i8lvjbuq3u9Ey8zw/VaUK+QS35WuQ5/m7STepdwQEK/p9HvuNLe7Rz5VEWqGO9wLI13
	 f5wReZb54xQBSrLNhcckqmAdvZNeMxb6PDw0BMnJp1Kyzmwtuo2Pr/LuxFQwoplc2i9IY
	 2tzwzKJl10qwggfSXtjsEFAAxNPkuEFCdbMkafGxGo5Sx3jq+8DYtHiWZmEUWteuPYq16
	 BRNK6C3XuutZbJkLzcen3HkKr0JMS8Qj2hCKC/EIDkNzjrY8r3u/sRvBZpAsT+c+wKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
	b=Qc1ry6ywMgdT7+fR8ILP038JqP4AV18TUSZLvaAKSi7nw3hbCqM8uzSNxcpqXDzH2g8T
	 sS5eSJducbJ9c+YlX5nWjNkM81F32w1Ois6KPpzkx4eQnJ4Z3K7jMjBbaWJ4Yef57c/r+
	 YdzbAzTuN6D67YxGlM5yEypa0KnC5LbCyc4VKiRDBgOHmSJpigRrXeD8n8oAfmcGrhZCP
	 ZHJ4zFNume29zZV+O+yl2UBMp/6evIUiOOHxh14BoY4TsBMjTA/iZI8zZ94XZG3xfjBk5
	 BfDLBg9wKLrGmaTZ2r+sJLos54woWGfdkrhbnKMhfEPzx5J9eNq+xbOuAQMERok1zSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D46606A320
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 16:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D46606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so37611245e9.3
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302154; x=1798906954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=MZd5ZNnjSnghZkIHIQsgqwoqsXWK/bFjd9pznDuJnAeHOug7pGshyA6MFealYBzNZI
         RaxOpbf8Sr9EJKkdPEFiUfIb8PBEM1KgrCB+hkdmRhbEb4FbF7J1IMVateHvT35MTSOT
         gHF4CcDSzWNd4QqY6n+cbs4JBHsZYhmrGfBiJo3cxIB1rIRtSt8kPwlMKXkxhVW4TSTV
         C53/nP0PpwDe4bcHotkg7uJYqEhKqn+GFe6+NulsdauHiAPkgf7QxV2fkbCI6KbymUip
         A2ZPp/OcPBKp4IigsyZSL2Pgk6DqL35flJ3kwMP5ei5ue0yIpLSqLZVl8afEaEPS2Xpg
         XSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302154; x=1798906954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=MCfApUOlTEZtwtubkmSf1uwh1LxVyKiixW709tssywBKqcrUS7KuF8izLzcqG6u8mi
         CZAE1yWJVTT2VotYxXtpTWvzjLqE/CRVfTnzFDQC7BLqq/6g/ptOoPBrQCx/BILcUPWI
         4bWk+eRq6U9Dk3bLf0gENc+VsXcOW/KHBnq/tlAOkGUuWC7EOWAJSU08B54kZwntplBt
         8vo84fzJsfS5grH46i1qF1Arv+Bk2R3ZVxZUqzHx4+8RONTVVao6PdUekxspQG4fqIzI
         kYwrYhvDv2CgfYLAlYy5M18pupYjwbnxoE3GdsDMKtrBSfc1xtaANTUO33WzO73OUyhR
         PJvw==
X-Forwarded-Encrypted: i=1; AL+hErH+AbZ1CrSC/cIdDyoIvpb2lfPOCtdVrefd0QrNAyookGS0rlxVRYM8WXcAUVF6oYxi7rP9SvpTLKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/JVj9fJAzAS57l4G79t0fiCXoLchGaqR9UoLCod3sQjoFmuD/
	VUZmP91B4FYxEMEZjPV1MwcbI8ZDN7GKf1/YxDlk1vmPgCe4cjTgzkCg
X-Gm-Gg: AZFdTZcJMNrXoL17TecYiIEULyCL9bhDe2fO5AA+k3OMTRHdI0Pfs1PFqp9+yArPTi1
	E8QGLR0xxAX3ImcJirlpGgDikCHsT0bnpvnel2T6mcXx6mwkp2rCgOkAibEkMbg+65yxr5aiIHN
	YboNXj2oyB+mf192bXOwzTGheN0VShPCT75NGJ+ejmt8vNqOGezaVCQE+pzssiwpjiblWsgja3b
	pRZamaJW41eeferLmI99H7Ct5jZf1wNUPDp1lCHB8qBEhjDvAiZjredlD70rEf1LftU0OYa5LAc
	zdEhGnW9ZcOV5WpXKF9LngZAIAcFMqN2bJZAUcnPIDZ3FzrftZnalqYxGZMGIjy7DjPfoSPdZMm
	UlIsRgcdYbF6F/5Od1Drt+KzEjSGtDsyKoHYKw9d/av9a9iSg2L2p1o3k3/BP0nsWbTKwFFOO5y
	XMzcmGtINfFxrOIr1vEcjBuBT5nuo/FjSeU9B4RLJZZV3QsBMj3jgYo93E8v1OpC7k2GTSw91sU
	Ja9yh9vYsfK5gC+Y/Rud9OgjaK+IhwuusBAS5KWWiyHCQAcJ2JID5QRf/W/X+AH956P+3qV1vX8
	7PEiPMMbi9Ylay61fVcMALNBC3jifSPflWSlJLRyUksR2SAhH52/6h9F
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr180913675e9.7.1798302154281;
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:32 -0800 (PST)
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
Subject: [PATCH v8 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat, 26 Dec 2026 17:22:29 +0100
Message-ID: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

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

v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

