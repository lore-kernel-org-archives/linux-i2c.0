Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149927;
	b=vClBJRg2bNibkQiQNztFzvq/WrU/b2Yl/eXf6oUjgAC4sU8LGxQ+IbTmaLVzGtysvQIi
	 9rSNjzVTuB2qFjhYimjpKLu1z8Re43ygURR9pfhvMBGWLu1N+SipwU6BYzPtOeRDDyJ+4
	 1lQiCt5R09kftM5FT7msPOUtiH55XsucUxilnSTYtx829u2E3gijZYRxoi4s8Py+sqBBl
	 lCX0RQ2HSAwywMWCXGSK5qCUE40i2ccqwqTREMi6rLGdbUvJvGgfCjiPdTRRMAcBsv4U5
	 ABbwaQfcK6VRREuEnu7l2Rx9U5GW/+6C6uaQqlDY19KlncNb9y0QBwvsYLhKBbitS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149927;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0DXA9duMsqt57viBD9aIVrkw5hkSqdReYyJuZ9eLowA=;
	b=s+mgoUL4pK/uc0oRpFfb72nlRTA83fQ91eRzhGZ8OSvLk4thVLeFGKWf3t2Y0w4YazRG
	 Qp/65Jdalx0pqNS9nBq9PLG52zdKfpdPvluK5g3inGLfQJ450vfDyamezRQcf1yv+eYPG
	 OZkKE0/YcfVj7a9e/m1BGZjOgt3POZu1j5PaiNiAMGRHvhDL7qfk7vWnftGuic9LrJKyl
	 qZs3U9Demxrvaj6z0K0+/fx0r8IpRJhgUvLcEae7i61lZo4Kf+HSox/wo2Lv3qMKZnXXC
	 amD1beUzsiXRTNnt57XtRk6RHNIgZOGsJzGNAmM3+tR7UtLwNI1wgGJlFdV1FL3iVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C659606A322;
	Tue,  1 Dec 2026 18:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C659606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:bd72:1c73:6cc3:2cda] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYSdr-00Aqwn-1M;
	Tue, 01 Dec 2026 19:31:51 +0100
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
Subject: [PATCH v4 0/3] i2c: mt7621: add Airoha AN7589 support
Date: Tue,  1 Dec 2026 19:31:42 +0100
Message-Id: <20261201183145.2953089-1-john@phrozen.org>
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
control register that holds a 16 bit clock divider. It runs without
SCL stretching.

Patch 1 resets the controller with reset_control_assert() and
reset_control_deassert() instead of device_reset(), as the EN7581 and
AN7589 reset controller has no .reset operation. Patch 2 adds the
compatible, with mediatek,mt7621-i2c as the fallback. Patch 3
describes the variants as match data and uses the wider divider for
bus rates down to about 3 kHz.

The series applies to next-20261123 and has no dependencies.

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

 .../bindings/i2c/mediatek,mt7621-i2c.yaml     | 10 ++-
 drivers/i2c/busses/i2c-mt7621.c               | 82 ++++++++++++++++---
 2 files changed, 80 insertions(+), 12 deletions(-)


base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
-- 
2.34.1

