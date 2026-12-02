Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234686;
	b=Dd/wXTPCnbv929F/+bUgXNmVyesB45Fqkj/zvpVpdL0NWznWMFhb5ep1DJXept/P2Xvb
	 TAOmsn1cB49Rm27Yk/8sL7RGwFDu2YCygnB4UNyXe5WI8M5y1Tts25hr2kmGlAwLOgPax
	 FXwJEXp3fgmP3ZYUA7JAhzSxRYSVh1qjfH9701B7LweSYm80XR/eXJA6Y7gH7bWu6HO4X
	 bCCJyDiwK31x9ezDLOh2ovTpSPXKkIqfOJ6oUgbbChNHJLBN7SUhAzF+dPhZRKdzuF7O3
	 3ticalEouYObWEiEOSAOMI5dqYoXJCUMsO4IreOUn6sdQHlG4VkW4Ndkwzo+oRqI6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234686;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8cvY5ceUhYQMHnkCGA0CEDSXbdrKzI/E7Eqz5jRIiw=;
	b=l+0zmhlQETedLbQ7MfZ6zDsEbnMtECXT1T4orTC9JUcWtufGhVX77ht0SB27JMlO4GVT
	 q9EP7qNTPHOivNrR9NIG3N2o2H3S97dByyRlYK/yspO69/xqTetM5eBC0bKX7PiDz86aH
	 gTaqSSaPyVraIgc8o1HtxTiR29tnRGFqrYSwCBsWPhuM3erSEoYvo2jpTGz0URIifQXmq
	 6YdPVpq58UZ3FJBv0ctEgRJePFoy1BDIfKR/iGzWpL1fAQcopaWiYCJ8Uc3q5m4XXfK6F
	 lUTr1kqd/qM59S2FyKVPv3mLnRA2SiW4oy3mgXpkX8c/vu7J9/nsZjysh5aYHbFqmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECF5606A335;
	Wed,  2 Dec 2026 18:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECF5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1404:c8fc:172c:e560:a116:623] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYoh0-00BMWx-2M;
	Wed, 02 Dec 2026 19:04:34 +0100
From: John Crispin <john@phrozen.org>
To: Stefan Roese <sr@denx.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH v5 0/3] i2c: mt7621: add Airoha AN7589 support
Date: Wed,  2 Dec 2026 19:04:27 +0100
Message-Id: <20261202180430.3572052-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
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

The Airoha AN7589 carries the MT7621 I2C controller with a second
control register that holds a 16 bit clock divider. Like the AN7581,
it runs without SCL stretching.

Patch 1 resets the controller with reset_control_assert() and
reset_control_deassert() instead of device_reset(), as the EN7581 and
AN7589 reset controller has no .reset operation. Patch 2 adds the
compatible, with mediatek,mt7621-i2c as the fallback. Patch 3 adds the
AN7589 match data and uses the wider divider for bus rates down to
about 3 kHz.

The series applies to next-20261201 and has no dependencies. Sorry for
the V5, I forgot to rebase prior to sending V4. 

Changes in v5:
- Rebased on next-20261201, which has the AN7581 support of Christian:
  commit fa3fd2c10a8f ("dt-bindings: i2c: mt7621: Document an7581 compatible")
  commit 036099c2e588 ("i2c: mt7621: limit SCL_STRETCH only to Mediatek SoC")
- Patch 2: the compatible is a oneOf of the existing enum and the
  AN7589 entry.
- Patch 3: use the match data and the SCL stretch flag that came with
  the AN7581 support, add the flag for the extended divider to it.
- Patch 1 is unchanged.
- Link to v4: https://lore.kernel.org/r/20261201183145.2953089-1-john@phrozen.org

Changes in v4:
- Patch 3: read the clock rate after the declarations, fail the probe
  for a clock rate of 0 and round the AN7589 divider up (Andi).
- Patches 1 and 2 are unchanged.
- Link to v3: https://lore.kernel.org/r/20261116175343.344425-1-john@phrozen.org

Changes in v3:
- Patch 1: add the Reviewed-by of Philipp.
- Patch 2: add the Acked-by of Conor.
- Patch 3: compute the AN7589 divider with constant limits, so a clock
  rate below 1 MHz cannot wrap it (kernel test robot, sashiko).
- Link to v2: https://lore.kernel.org/r/20261112185820.1315718-1-john@phrozen.org

Changes in v2:
- Add patch 1. It replaces "clk: en7523: add a reset operation" from
  the clk series, as Philipp suggested.
- Patch 2: add mediatek,mt7621-i2c as the fallback compatible (Conor).
- Patch 3: the extended divider supports bus rates down to about 3 kHz.
  Set it up before the controller is enabled.
- Link to v1: https://lore.kernel.org/r/20261111093941.691801-1-john@phrozen.org

John Crispin (3):
  i2c: mt7621: assert and deassert the reset line
  dt-bindings: i2c: mt7621: add Airoha AN7589
  i2c: mt7621: add support for Airoha AN7589

 .../bindings/i2c/mediatek,mt7621-i2c.yaml     | 14 ++++-
 drivers/i2c/busses/i2c-mt7621.c               | 62 ++++++++++++++++---
 2 files changed, 64 insertions(+), 12 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.34.1

