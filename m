Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374212;
	b=1VzbFSosEp90egqKRvV1UXHeFyqDPdR05Ajl04BLxGA+LeRAOfK/fecW9k+m3CHSNO11
	 YmGd86RDKlYe2jfsPlSSZDe4y2ZaLJ5CV/pAkX19cZD4naNj43fPNhM5T6JT5Rci7Nl/l
	 QXyWyIB5zksVxSO1cR1EXBErBj06gbsl6oyRvWKDa2mIVqVOaKnNnglQJqVhZ0UcI3uoA
	 QNp70B2Npxj4S75VrCoACO77Qulm3/X+4JbVfd9DH1w7MogwjvC+caVGk/qHvYJwQ2xnk
	 1UN+3F6v8ObPF8L/wSwB3J61iMi0ye+VXxIbtF0f7+0Z8POqF1rXIJkZOu0oCbRME6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374212;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mPKmpKYkSEI89KE2VViJaZsjXPbfkwANnrsFscAJ1+U=;
	b=X9AeAnMvTfAEImPHNK7DXnrBfl9e2ZjN2egY7A4B1DzqW5ed/2urnNMFGl2aJ+XvBy7S
	 qTvGZTjgqPXKF9SR8qrFwZfA47TV7BXZt8qEoBG6/Pu3IJY7fsyh3iHGfNuQtj93yDJIO
	 wIP8/YmHfkXg4O78U2Ugk5//g/FMm5Lb1cR4LaxpbQ0mJQ3iI5ExG0llgaQAQ0yPtAIiU
	 JOkuESsvC8P4g9Q8iOtnpevLBY5AKhbO4QB7cRfQtqfNezxFsQXK2WKuQXf5cP2NjL19F
	 Ruvpg2DwSH4+OZu21i2aoJx8po2Ew4kQYmjtIGdNHEJBitKneqxhJzyFmfDOwnrLVrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHeioZtD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFFA606A320
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHeioZtD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374212;
	b=jnZqbbSYEGXaRI9RCgb2NIc8EmKqzTr/PbVSQ5VNaUVUqje3UslEnVHDqswphPtHD9cG
	 K7hvpeIaCVrQIQwvv/fCavYP+DLjOf9Y8CDY8CPhvT1JAzB5ZCRU9yGhJoucYJjoFuUjH
	 hVQYkVjG+m3XZxNs4WMp2aJS+niZR8PPIfeReh576NBPEZTas64lk2fmg3Ish73mc+Kqq
	 uVOspJt1NkuXLkvwy82zq/vtFoOZZ1wqI9JGm3YUlMv7VpC7e3DKDnkTo6coZcfw12gfj
	 evIBXLeLK8+600n0NqWbaN1uco46zY67H/AjO/MOjuGngTQlSn6/6Mtxmv5+nQvplfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374212;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mPKmpKYkSEI89KE2VViJaZsjXPbfkwANnrsFscAJ1+U=;
	b=zcE8rTi4CguGPh6uNuPl8yZzZFaDxJGuyHngWR6jfnfAuhWfzdCFt44slcgd3+x0wUhY
	 QuRcwWaTCZaO25GdET/rqtd44MoMpL3EgKXr//boS7tt2tdYvyC5hkHvH2+B5QRz4wJFX
	 6OoRgU8kjZldYNITh6u77ix6kTcz612CqfnSYqGlguD/TkPlu82PLUz5/z0Ib+zPHXKmf
	 9jcn5d48HzszLj42zEdLPN1Ieywxws7gE82lcjRW2twAZZp6wr03EvU9wKn3rmHG4d/GM
	 ikQDHku2+Zbi45oiYDmYnD3fWkQn0z6V5uqqWgAo0foOTyCyEU6sIQ+Z5qP8Ate/uUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 08FC01F000DB;
	Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374212;
	bh=mPKmpKYkSEI89KE2VViJaZsjXPbfkwANnrsFscAJ1+U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CHeioZtDkjru2QlwmkwqjWTne6EGfvo4v6UDcZfBE979OdU7w7MioUOVU/3IV2fFw
	 PH4uzpEryfHCG2IOh3yjphNL7Fc8M8SP9QKarPkp0N1OMhCmnxNBkKxGugng+ZUnx7
	 Cg0x+AdiJzvgshW0+3tC8tXiNHrpk5SBOZABpq5+NlRmUPDOnsoZcpmMA6yKfIPSIa
	 tIU+Em1AueEUDV/B0ZLIR8DPDizEs4E1zCAm4YGQyv23Z/0HD456TQPMx501DJjYiS
	 zAGgOOIxCSSMKmYIs5oM2cpo3IDTa6CQsDEIzADUouFCvxFtS2jTcbjOQqsTFiYA7y
	 Talsv9LKWlxtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88B4058083;
	Sun, 27 Dec 2026 12:23:31 +0000 (UTC)
From: Zachary Stubbs via B4 Relay <devnull+zachary.sf.stubbs.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 06:23:32 -0600
Subject: [PATCH 2/3] i2c: algo: bit: Don't retry an address while a target
 holds the bus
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
Message-Id: <20261227-b4-i2c-scl-timeout-v1-2-b5f7b2cefbbe@gmail.com>
References: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
In-Reply-To: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
 Stanley Chong <ale.sarick@gmail.com>, Karel Kulhavy <clock@twibright.com>, 
 Zachary Stubbs <zachary.sf.stubbs@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374210; l=2674;
 i=zachary.sf.stubbs@gmail.com; s=20261227; h=from:subject:message-id;
 bh=2IIqnHtL8zaSPT6JARsaSj9hfhtm9dywBN6Z0V6CsUc=;
 b=6oGwblkNio5myrdtWXRJ3/bWsk1E9g1mtPXDIq3/KjQ4xx76FkdvUbx40SF31rrQGIPaJrCNn
 AOMwVaARQ9gAHUs1FOEFzhxWfldYIkoq8EP0+93S+OteX3Umq4Dev79
X-Developer-Key: i=zachary.sf.stubbs@gmail.com; a=ed25519;
 pk=/xSfLmlnzgmjeZV88qPsX57heg8MrsCJas40kBLKkpU=
X-Endpoint-Received: by B4 Relay for zachary.sf.stubbs@gmail.com/20261227
 with auth_id=2009
X-Original-From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
Reply-To: zachary.sf.stubbs@gmail.com
Content-Transfer-Encoding: 7bit

From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>

If a target does not acknowledge its address, try_address() sends STOP,
START and the address again. It does the same after an SCL timeout. But
a target that still holds SCL or SDA then sees neither the STOP nor the
START, and takes the second copy of the address for something else.

This happens if a target stretched the clock before its ACK. When SCL
finally rises during the STOP, the target is still sending that ACK. It
takes the second copy of the address for the register address or, after
a read address, sends its first data byte meanwhile. Either way, the
transfer ends in success with wrong data. For example, reading 4 bytes
at 0x6e from an EEPROM-like target with i2c-gpio (timeout 100 ms) and a
stretch of 139 ms before the first ACK:

  before: success, wrong data, and 6e written to 0xa0
  after:  error, nothing written

After a timeout, retry only if both lines are high. The target has seen
the STOP then, and it will see the START.

This also gives up on a stuck SCL after three timeouts instead of eight.
Karel Kulhavy reported in 2005 that they added up to 90 seconds at boot
when his adapter was unplugged.

Reported-by: Karel Kulhavy <clock@twibright.com>
Closes: https://lore.kernel.org/lm-sensors/20050611110823.GA21311@kestrel/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
---
 drivers/i2c/algos/i2c-algo-bit.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/i2c/algos/i2c-algo-bit.c b/drivers/i2c/algos/i2c-algo-bit.c
index 2b5706f109..a282099bbd 100644
--- a/drivers/i2c/algos/i2c-algo-bit.c
+++ b/drivers/i2c/algos/i2c-algo-bit.c
@@ -113,6 +113,14 @@ static int sclhi(struct i2c_algo_bit_data *adap)
 
 
 /* --- other auxiliary functions --------------------------------------	*/
+
+/* Are both lines high, as far as this adapter can tell? */
+static bool bus_free(struct i2c_algo_bit_data *adap)
+{
+	return (!adap->getscl || getscl(adap)) &&
+	       (!adap->getsda || getsda(adap));
+}
+
 static void i2c_start(struct i2c_algo_bit_data *adap)
 {
 	/* assert: scl, sda are high */
@@ -336,6 +344,13 @@ static int try_address(struct i2c_adapter *i2c_adap,
 		bit_dbg(3, &i2c_adap->dev, "emitting stop condition\n");
 		i2c_stop(adap);
 		udelay(adap->udelay);
+		/*
+		 * A target that still holds a line after a timeout did not see
+		 * the STOP. It would not see the START either, and take the
+		 * address for something else.
+		 */
+		if (ret < 0 && !bus_free(adap))
+			break;
 		yield();
 		bit_dbg(3, &i2c_adap->dev, "emitting start condition\n");
 		i2c_start(adap);

-- 
2.55.0


