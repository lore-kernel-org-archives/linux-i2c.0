Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921671;
	b=fGZZUPHxumvBfaRNCSJqIM442waXS7D4fbQUbcrjXzGTma7ZRZ371mNjj4VMaoyQJ7i0
	 e9vYju3RM4Q19IqYZ7KhOjPBOHNj2+xhJxZggjiafcOpdF2tmNin9CIjAxSSP+CJxYBQX
	 VWYf4vutbWD8vopSdLf6oVjNBzvpPmxUEWSsWMgL5NJUNF1wpleECCUJYpJMGZ3nJ/Brf
	 ujLB2ncvDcxhbY+ivMuKrHcvbCUZH4+GV81u9CjGo9dYJaFxbFredNnkqlJyzDfzw6qKw
	 xwFF7B4+oIeEFPjtoDW9TRPwU19amizbjgjFEX/TTWznMk6iXtoeUsP3yKk5YjvXOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921671;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=KmavSBA4HLnI5HQqIeXCVd6FQmlXeHh5Jp8oPZzumoc=;
	b=nHwAF7WlROgC+DVhdSTd7meK1OALbVWx6ocJN49TJkKBh5Vsu6WgBbpDFSbNkkAusBWP
	 cncpfy1gHhnWXRdPxD9LqFfAx1crVDlCSpiuSrH0ozemGL9GRkUv5BBGUAT27gVXBY6Mm
	 3/sIEUMjrqUQlkR9ksYxjh0ToZAPtPRSyYTlbQ/gPky7s9Yazkl31WXTrSWR1vEHjyXH/
	 dRO35YD+HoXY49rHHbVmxfPqLDraB5F0ag9pug4xTzaYTB3b9VRjV53g5nun9UmuVNJwL
	 aETdpJrB4zdrV6RkHcfDAKh39Zg9R+IdYojtSpFYzJj58dH8BI8sZsmz3KUksu0y55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qtss1Zhs;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FFF606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 16:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qtss1Zhs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D36FBC026E9;
	Thu, 10 Dec 2026 16:54:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 459E760861;
	Thu, 10 Dec 2026 16:54:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 559F311ED1312;
	Thu, 10 Dec 2026 17:54:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921664; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=KmavSBA4HLnI5HQqIeXCVd6FQmlXeHh5Jp8oPZzumoc=;
	b=qtss1ZhsKDexVqVKo776V8fJ52/NKVKapuTtZE4HxkjbRQrXgfk/vpFt/o4skVlpIPeTky
	RlGwLblyT85ft/frirZ6Arhdd6E+AXPBx5WDhV0HM8IoA8dzH4XbiuXvG3E4dvbvVWq1wG
	NUfbSgHyFlZs7cRdbbz675OhNpI/idHh2SND9uEZKQ7u3z8UE7NtCloUW00wzh9qpc9B3o
	Vr/KkGewfv9gw4ec9pa4CR/y2BBPtUpkXV28+XhiccutE7gDlJdn/lAPXI5NcLCo+2H8P1
	Zsp5zhNwI9Hm5Ymw28sXKmOw7e96kDbn089ODp7IXkJYa4W+GS4QTuD7CSq9rw==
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
Subject: [PATCH v3 3/3] i2c: thunderx: Use polling with delay in HS mode
Date: Thu, 10 Dec 2026 17:53:56 +0100
Message-ID: <20261210165356.178563-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210165356.178563-1-paul.cercueil@bootlin.com>
References: <20261210165356.178563-1-paul.cercueil@bootlin.com>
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

High I2C transaction latencies exceeding 1 second were intermittently
observed while operating in HS mode. These delays caused DTLS handshakes
between the main processor and firmware processors to time out,
resulting in increased startup time.

Replace the existing wait mechanism with delayed polling in HS mode to
improve transfer responsiveness and avoid prolonged latency spikes.

Poll for a maximum period of one millisecond, after which we fall back
to the regular wait mechanism to respect the configured timeout value.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

---

v3: Fall back to the regular wait mechanism after one millisecond

v2: No change
---
 drivers/i2c/busses/i2c-octeon-core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index ff824a2cadf6..9f5e36a00e1b 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -15,6 +15,7 @@
 #include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -49,14 +50,14 @@ static bool octeon_i2c_test_iflg(struct octeon_i2c *i2c)
  */
 static int octeon_i2c_wait(struct octeon_i2c *i2c)
 {
-	long time_left;
+	long time_left, timeout = i2c->adap.timeout;
 
 	/*
 	 * Some chip revisions don't assert the irq in the interrupt
 	 * controller. So we must poll for the IFLG change.
 	 */
 	if (i2c->broken_irq_mode) {
-		u64 end = get_jiffies_64() + i2c->adap.timeout;
+		u64 end = get_jiffies_64() + timeout;
 
 		while (!octeon_i2c_test_iflg(i2c) &&
 		       time_before64(get_jiffies_64(), end))
@@ -65,9 +66,16 @@ static int octeon_i2c_wait(struct octeon_i2c *i2c)
 		return octeon_i2c_test_iflg(i2c) ? 0 : -ETIMEDOUT;
 	}
 
+	if (!IS_LS_FREQ(i2c->twsi_freq)) {
+		if (!poll_timeout_us_atomic(, octeon_i2c_test_iflg(i2c), 1, 1000, false))
+			return 0;
+
+		timeout -= usecs_to_jiffies(1000);
+	}
+
 	i2c->int_enable(i2c);
 	time_left = wait_event_timeout(i2c->queue, octeon_i2c_test_iflg(i2c),
-				       i2c->adap.timeout);
+				       timeout);
 	i2c->int_disable(i2c);
 
 	if (i2c->broken_irq_check && !time_left &&
-- 
2.47.3

