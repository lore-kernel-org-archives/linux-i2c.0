Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499624;
	b=EZk8rT7IdjVJrFqU0XM8JLaWWJx8RqF8Ap4S0lLIy7jslNnaA5yc4Ra9TFM///wiEUkV
	 WsqWFMgE0HVjjeEh3gexqRosveprySbFl2uXkFP4wCIe1YBvpTzP3krYyqlR7BGRfeLJ3
	 VjDwT70TjtMvRQMS3k6vuU+KU8q22ckQuW558snGHSC4mA9fM3TU5Zt7LCrN3DmcnpPvW
	 cXA0fJOfGpSeDGNVMu/m7OA/7Q/0Iluv9yuLuRh4eHLxAqUJocUy8/94ubDFNklXtR/uN
	 SZYrBPx5QMhIetcByqw79C8DaMRqliHeqx3KSMVHpJBlT3rocU38yGTzoTziUXjgVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499624;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=3RYrZ6/RQDExbhHzu17HgpLRKtA5KzBOxHlMG0J2V14=;
	b=bVIfQQTVLZWjbof8bd/mkakZY6iPA+DWs2Qu5NnzhA5Xv1keXkpOz89B95Aus9HIN+HG
	 MBMcfHL/TydoFobRTv/zvRwwsmqlyNSCNNN9aeZ3WwG79C5sFSkZQ7ibjgp/jjQ6yUG2l
	 ls3s1ii1zec0hQtLD0Gbdf7+VZn4R273KbizQ2KQy8BZMPJIY6nQqwL3G96bVGPw7sV57
	 TzJeHyfmSOicYmKznlwzwE311cDjONuWzz3Uhcr6PNAIFqIu4ync0YXvU33HHFOS42b5Y
	 Hjcr1Z7InKV4JW6rHY5alMClPy8QEp+qCAy9d3K4JNCFVSrkOr1LEah3bbeuV1huhmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=K24VmeRJ;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F21606A33E
	for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F21606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=K24VmeRJ
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261217092656ec456e2e8d000207fc
        for <linux-i2c@vger.kernel.org>;
        Thu, 17 Dec 2026 10:26:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=3RYrZ6/RQDExbhHzu17HgpLRKtA5KzBOxHlMG0J2V14=;
 b=K24VmeRJMjRhRLVul6gNnNjnjFsTBHXI3lRHP+5BoAAISVZo5YYG5jW2x9vgnOnpjfBWyi
 Jc2yB1Qilxd8c9eQ/ceDmaCYVmXwR7WcWdayd2tZZzn0ZGoRzmhFQeODlE48G5pZJFziE4v+
 oB+KRiaQXrTdvfCvD3iN6LuKHd1yVktkl+BbukKENsVOk/vqBgWSEv6opwcYEJf4dNJAT4YF
 cNmvXaXHy34TcbpMv33Rgnm7QSqjVDz/Je2+p6kPnm3BA9WFxdHi5mLR0ijBOl4XvolGT0OQ
 nftxbIPgXi6vK85Nuov8sVnbnpILTGiqZGZ12LpIL0JDvrDEpmoHYbQA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	Antoni Pokusinski <apokusinski01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/5] i2c: omap: Fail the message on too much work in one IRQ
Date: Thu, 17 Dec 2026 10:26:34 +0100
Message-ID: <20261217092643.1091500-5-alexander.sverdlin@siemens.com>
In-Reply-To: <20261217092643.1091500-1-alexander.sverdlin@siemens.com>
References: <20261217092643.1091500-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

When omap_i2c_xfer_data() gives up after 100 iterations, it returns 0 (or
whatever error bits were collected so far). The IRQ thread then completes
the message, usually without an error, so a partially transferred message
is reported as successful, and the status bits that kept the loop busy are
still pending and fire again.

This has been the case since commit 66b929887874
("i2c: omap: switch over to do {} while loop"). Despite "No functional
changes otherwise" in its message, it replaced the plain break out of the
loop with omap_i2c_complete_cmd(). Before, the ISR returned without
completing the message, which then timed out and the controller was reset,
as i2c-davinci with the same loop limit still does.

Disable the controller interrupts and fail the message, which resets the
controller and returns -EIO without waiting for the timeout.

The limit also counts the iterations which move data. With erratum i462,
i.e. on IPs up to OMAP3430/3530, each byte is only written once the TX FIFO
has run empty, so XRDY is set again whenever the loop checks, and a long
message is transmitted in one run of the IRQ thread. Such a message would
now fail, so only count the iterations which don't move any data.

Fixes: 66b929887874 ("i2c: omap: switch over to do {} while loop")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v2:
- only count no-transfer iterations towards the limit (i462)

 drivers/i2c/busses/i2c-omap.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index d23d38d909862..71574741c4528 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1372,6 +1372,7 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 	u16 bits;
 	u16 stat;
 	u16 unexpected;
+	size_t buf_len = omap->buf_len;
 	int err = 0, count = 0;
 
 	do {
@@ -1415,8 +1416,14 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 		}
 
 		dev_dbg(omap->dev, "IRQ (ISR = 0x%04x)\n", stat);
+		/* Only count the iterations which don't move any data */
+		if (omap->buf_len != buf_len) {
+			buf_len = omap->buf_len;
+			count = 0;
+		}
 		if (count++ == 100) {
 			dev_warn(omap->dev, "Too much work in one IRQ\n");
+			omap_i2c_abort(omap);
 			break;
 		}
 
-- 
2.56.1

