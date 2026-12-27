Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374212;
	b=VUffbjSE0W0hjOQ1U8jHZ8t1Du1EvgLUtjUEFbne1JWj5mPmqAbby7lQ7WXKqjfpJy37
	 jpYdVx/oE+tazDaeK3SVS8U2/VvPzuYvtxgmOaexvgugjXbWE+stkdyhFkpagA3z3Q1o1
	 0jUcGOiXGjptionKE3gZ/7kxmUNsoX5YWtaTp4yTt299cn3yPyueKLKYbSfDAeId0lAAt
	 SOi3cEZF6ax94PXbKWtWYEPGyov0ewTrssorvuqgBHNYykBmXD+xpX4oidpzmxiuBlywQ
	 7Y4F+GN3cwBAIj8w4zt7lnerMgkKqBDbGQ5M3KmU2P3OxcT1QZeoEXOYLg2bB+2YGkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374212;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mc7GcnDjze+k+oNQZO2ptmn+nVzLylgK2GzXIMZZLMM=;
	b=LeVorF6QT+L25JABCBlxLUVLZR+D24dLgQLR7cXrdjamjq+3aXcKhS1F36jTcIp8Pnqz
	 Hn9GULOX7bSyX/77fg1GR/ql3+Y+vymrBwHpbRhxHe7Oo2LmmYrJsoOw3qMKhioQRZouN
	 9jtPZC/q0UYQZnEL8N4WFqUqpNY66SKvq3cti5BjZSCsrz+JDzKTN6AEBjxpHGx1b620j
	 QDf0dZi71fgA/Osk/1k+tRgpkxmeLWn8dA+P0wZQK1PPhWpwbHWHFO/2hDrn573irRmkW
	 ZpavMude6pnPi3S1Bd0beAomnOrvuWy/6KQHpyAa6IYhb48AGU7o8FtARo+aq7z3NeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mprXkHbX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6FE606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mprXkHbX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374212;
	b=yyOwQzfSxalEG0E1JtEzeKip6a/Uv1hkwvxUKF5YH4BjUZ7iNPUWwyXSVt/2FkkHRmqO
	 CpHe8kR3rpQ6zt85QbtaxazFCNJ2NkVBOsJ6RLlm1Cx1mWk5PTDit/LcLX6a5Aoy6RvDi
	 5iALca8UFXr9fBFMbClifdEkWAmH0TVXCF1d3vcMZZ42B31lLvGMgSKc7K1UAKAdzPuV0
	 7BvBJK0tiJclzCSWmf3g3bPjcIA9Z4vE4E0YAgVpmA3LMvL9sxjTkZeieU0LKE2zPhith
	 KvtrtpSIFPD/WuoNET7YSP0LU1/fw5MngrQ7MUkPLeCbfWp3dPggyyY1Jnl5PdlbDIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374212;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mc7GcnDjze+k+oNQZO2ptmn+nVzLylgK2GzXIMZZLMM=;
	b=FTcrOnon5wElFBhLk27cpTO+eo8YzOfeWXgs44NXiprPJKl16+uDetefWD2757Jqc4kJ
	 OCT6qsOwGHe3b4gLJzyiBeaJmGaJ/Y9SSVzinb709tetplI557W3aYoQapQLRxRZbYoV5
	 T3IMJ2qTvrttlMpmmqgLQZZvvgGAzClcndCa5trEdzPj6RFaLumISkowEsHO6+n/ZWa0e
	 LRe8M7oTgj/2yh7M1WU/+/jCueR4t1UsPwasR6MRynrr6pDKCyjMjzrXn2AHgKD4ehN4P
	 jatCYlcjT0OZPkslS9o2purQh71S0nATMXVeB38fVLEc0F63W+ANMFgexHGYJHlTSyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB7E91F000DA;
	Sun, 27 Dec 2026 12:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374212;
	bh=Mc7GcnDjze+k+oNQZO2ptmn+nVzLylgK2GzXIMZZLMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mprXkHbXVT8TuI3LeZn1Xpm7rWOqvv5W8IgZ84xrWbKS0oRnsX6DQLJuSrfFY48N0
	 aF2DNKJFIDz+gYWsXE5z5/GsLGb+knQoX4hCGroxGOSfn3S3zB1YB+/kCsH7mhbVKD
	 rC5bYhbWXWqwVVFK3v2EdzR75qNfn8gS1yAOimWS5OuKvmS6hESXyFxjCUpSh5BRmg
	 d83v/mMg9w+uz57AS+FO+e6Iz4FjG0zcvlnJiJBUInlgzCVbt2oaNeL40k7OFkX8x+
	 cLXzjt3M6YgttzWLt5GexZQY1uk39JcbfXiNzKUcbYYXHggica65pI6mhEhbTyToCE
	 Cu3F9wyLJoGhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48CDC58062;
	Sun, 27 Dec 2026 12:23:31 +0000 (UTC)
From: Zachary Stubbs via B4 Relay <devnull+zachary.sf.stubbs.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 06:23:31 -0600
Subject: [PATCH 1/3] i2c: algo: bit: Stop if SCL stays low at a repeated
 START
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-b4-i2c-scl-timeout-v1-1-b5f7b2cefbbe@gmail.com>
References: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
In-Reply-To: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
 Stanley Chong <ale.sarick@gmail.com>, 
 Zachary Stubbs <zachary.sf.stubbs@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374210; l=3046;
 i=zachary.sf.stubbs@gmail.com; s=20261227; h=from:subject:message-id;
 bh=nM+1KZgcTJaWJg88/ydTqNhPcBxOgVeaulbe0uHekhU=;
 b=WbwPzPxSfzk1LBYtkigzfH4g5UVlfy6Gbwk7OY9i0yKd91BQ33ZAm+i38sZ00ScVvdWkj42Y4
 Y6ckS6+ae9bD5OMKuOtlGKgxuFqWYD6U7EsrIg7pUchZKx2dbbc0jOf
X-Developer-Key: i=zachary.sf.stubbs@gmail.com; a=ed25519;
 pk=/xSfLmlnzgmjeZV88qPsX57heg8MrsCJas40kBLKkpU=
X-Endpoint-Received: by B4 Relay for zachary.sf.stubbs@gmail.com/20261227
 with auth_id=2009
X-Original-From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
Reply-To: zachary.sf.stubbs@gmail.com
Content-Transfer-Encoding: 7bit

From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>

sclhi() returns -ETIMEDOUT if a target still holds SCL low after
adap->timeout. i2c_repstart() ignores that and pulls SDA low as if SCL
were high, so no repeated START appears on the bus.

This silently corrupts data if a target stretches the clock after it
acknowledged the register address of a read. The target never sees the
turn from writing to reading. Once it releases SCL, it takes the next
address byte for data, acknowledges it and stores it. Nobody drives SDA
afterwards, so every byte reads as 0xff. The target stores these, too,
and bit_xfer() reports success.

For example, reading 4 bytes at 0x26 from an EEPROM-like target:

  before: success, ff ff ff ff, and a1 ff ff ff ff written to 0x26..0x2a
  after:  -ETIMEDOUT, nothing written

With the default timeout of i2c-gpio, 100 ms, this took a stretch of
144 ms. The bq27546-G1 fuel gauge may stretch that long (datasheet
SLUSC53B, 8.3.5.7.3). With a timeout of 2 ms, close to the 2.2 ms that
DRM drivers set for DDC, a stretch of 10 ms was enough.

Karel Kulhavy sent the same check in 2005 [1]. The review found it
unnecessary [2]: he had a stuck SCL, which already shows up in the bytes
before a repeated START. But a target may well begin to stretch after
those, as above.

Link: https://lore.kernel.org/lm-sensors/20050611110823.GA21311@kestrel/ [1]
Link: https://lore.kernel.org/lm-sensors/20050611172058.785a88b1.khali@linux-fr.org/ [2]
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
---
 drivers/i2c/algos/i2c-algo-bit.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/algos/i2c-algo-bit.c b/drivers/i2c/algos/i2c-algo-bit.c
index 7ca565cbff..2b5706f109 100644
--- a/drivers/i2c/algos/i2c-algo-bit.c
+++ b/drivers/i2c/algos/i2c-algo-bit.c
@@ -121,14 +121,20 @@ static void i2c_start(struct i2c_algo_bit_data *adap)
 	scllo(adap);
 }
 
-static void i2c_repstart(struct i2c_algo_bit_data *adap)
+static int i2c_repstart(struct i2c_algo_bit_data *adap)
 {
+	int ret;
+
 	/* assert: scl is low */
 	sdahi(adap);
-	sclhi(adap);
+	ret = sclhi(adap);
+	if (ret < 0)
+		return ret;
 	setsda(adap, 0);
 	udelay(adap->udelay);
 	scllo(adap);
+
+	return 0;
 }
 
 
@@ -496,7 +502,9 @@ static int bit_doAddress(struct i2c_adapter *i2c_adap, struct i2c_msg *msg)
 		if (flags & I2C_M_RD) {
 			bit_dbg(3, &i2c_adap->dev,
 				"emitting repeated start condition\n");
-			i2c_repstart(adap);
+			ret = i2c_repstart(adap);
+			if (ret < 0)
+				return ret;
 			/* okay, now switch into reading mode */
 			addr |= 0x01;
 			ret = try_address(i2c_adap, addr, retries);
@@ -547,7 +555,9 @@ static int bit_xfer(struct i2c_adapter *i2c_adap,
 				} else {
 					bit_dbg(3, &i2c_adap->dev,
 						"emitting repeated start condition\n");
-					i2c_repstart(adap);
+					ret = i2c_repstart(adap);
+					if (ret < 0)
+						goto bailout;
 				}
 			}
 			ret = bit_doAddress(i2c_adap, pmsg);

-- 
2.55.0


