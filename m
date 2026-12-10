Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921660;
	b=DvozyCe8nf5VkOZPjT/mEGrptPgR+40HRSu5mLuuY6V/CzoKMCsPABv94+8MvbpwFQGO
	 cgSxcajTTC6hyXc2Vvq2o2VfgIfxu7aYVvhw5NxCYrUO9SCX2ID5PPfmdYR+3dqoY5cLM
	 9D7Z1SWZMWxW4rC65rmsoMnd622KZUYOwnp+eK2ztI63SapovtZqfuyP4jU/PhSvgMYLR
	 t088tg8wAUojpNMKupTPCUzmlnkxegn9E2G2N8k8y5QTLvdjDHITyjhkFIxv8bLPgIfuy
	 DgYSd/Hj5hnH5Jbb50LWkXOMtLN+TfcJCd3teSr2LIpOTgNgNTXBtNJFwFal80Uip6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921660;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=yZnyGHBAE903jFlYHQX6Bm0RgVHWhqvi8S+I0v/nFPs=;
	b=ryVah+LcJ94DisTbIm7jfbPz1qHSvxALwsuukraXiDC7ycje7517Pl/vVhVZbBruXA8R
	 FSSiyw3BTxzOo0IHxKG74gA5DqWNFWotleDhAIF9cjUGcMHFkbkRM3tGWAJNc1AFH1u4N
	 gHCRT5FvmXeWyVhJ5HNQerQEysAYW8/nPHR1BG6/n20/T9jl9ZBubQu0Z9iGcXy5r6sTJ
	 elDMKGrNdeMDuZVz4fZ1hOwMqk67xpygIURKiiawUcpT6r5TIK5D2GuW3MlqOBwEOlmY+
	 MskR5qrrEgdF6ljWc7n4QtRdLvxRvA4uzsWdBmZ5H5kWTesPiTQ827+QzJ9zyPI/SRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cTiQlL7z;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B18606A32E
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 16:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B18606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cTiQlL7z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4143E4E41946;
	Thu, 10 Dec 2026 16:54:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ED53C60861;
	Thu, 10 Dec 2026 16:54:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5DB2A11ED12E9;
	Thu, 10 Dec 2026 17:54:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921657; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=yZnyGHBAE903jFlYHQX6Bm0RgVHWhqvi8S+I0v/nFPs=;
	b=cTiQlL7z1fvlknH5vw7ib+xyiDg2qRVERLjXqcGjSSnRx3v+2+aRzQteqJCSwtJHT9aPy1
	qspOhdpkV69dqT7Yy775gi5i9iJSZ3JN+uD84nzV0uzGH6Lowz/ORAqrm+d0p18fCPX7kB
	gFBTSn3ZDgOZ3t3gMb4Lc5uhsiddydz/WQ0/NzkEkd28lIcb6MASOamGmv5Nw1Z3h0Wrk4
	2VvvnGBYZX8Hp8vdk0CHVpyvz+z2rDbFWeDi8iZ4sTrH/m21uzi26prrOxxDJefix7x0pQ
	GofXwUesGDUPlzJ3j0k7QV9UhWielRHPSPCZF4XS0wnVK5lZb1BCXIOY9JHwGw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Robert Richter <rric@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v3 1/3] i2c: octeon: Add error state recovery
Date: Thu, 10 Dec 2026 17:53:54 +0100
Message-ID: <20261210165356.178563-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

Whenever a Bus Error state occurs, trigger a software recovery to
attempt to return to a working state.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

---

v3: Unconditionally return -EIO after the bus recovery

v2: No change
---
 drivers/i2c/busses/i2c-octeon-core.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index 85e18ca2410e..ff824a2cadf6 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -205,6 +205,17 @@ static int octeon_i2c_hlc_wait(struct octeon_i2c *i2c)
 	return 0;
 }
 
+static int octeon_i2c_recovery(struct octeon_i2c *i2c)
+{
+	int ret;
+
+	ret = i2c_recover_bus(&i2c->adap);
+	if (ret)
+		/* recover failed, try hardware re-init */
+		ret = octeon_i2c_init_lowlevel(i2c);
+	return ret;
+}
+
 static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
 {
 	u8 stat;
@@ -265,7 +276,9 @@ static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
 		return -EOPNOTSUPP;
 
 	case STAT_TXDATA_NAK:
+		return -EIO;
 	case STAT_BUS_ERROR:
+		octeon_i2c_recovery(i2c);
 		return -EIO;
 	case STAT_TXADDR_NAK:
 	case STAT_RXADDR_NAK:
@@ -277,6 +290,7 @@ static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
 		/* Set BUS_MON_RST to reset bus monitor */
 		mode |= BUS_MON_RST_MASK;
 		octeon_i2c_writeq_flush(mode, i2c->twsi_base + OCTEON_REG_MODE(i2c));
+		octeon_i2c_recovery(i2c);
 		return -EIO;
 	default:
 		dev_err(i2c->dev, "unhandled state: %d\n", stat);
@@ -284,17 +298,6 @@ static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
 	}
 }
 
-static int octeon_i2c_recovery(struct octeon_i2c *i2c)
-{
-	int ret;
-
-	ret = i2c_recover_bus(&i2c->adap);
-	if (ret)
-		/* recover failed, try hardware re-init */
-		ret = octeon_i2c_init_lowlevel(i2c);
-	return ret;
-}
-
 /**
  * octeon_i2c_start - send START to the bus
  * @i2c: The struct octeon_i2c
-- 
2.47.3

