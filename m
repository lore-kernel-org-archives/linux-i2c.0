Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374213;
	b=hkuyCIe1B6iZeLh9atxlhH74Y6/gkuAFu2PaC/7XDFcfAJl/54448uW8ZrzFBpFfgyxC
	 5jQohcLF7nAgosPF+kfIfNX589E0w2Tw6CzqjShDp9jWrggqKS8qWeVjvqVfJ3kOEeasl
	 ONMqE1cIWMb5nNd4HbvIlbNrBNMxj9eCA7gKD1WJeufYZ295nn0EqKKq/hUDr5Xakfxfd
	 NR1cRiJCW/fY9XbpQhnWP5A7PoSbJ3sQAiqafdTGihmt7rIhPraLi1frg9iJ0je4VQrM9
	 koUAKzFIFBxnNx/kuzPOBlHX9217tbtaAWQaX99B2RkxxwtjFyKaaNZXO3YgiPA/n8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374213;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fenvi2w6weqKQXHwwE8f0SbXXJVZYDH+Lads5nIjqs4=;
	b=xFSePBGjDxiuFDZ3VB4ug7Mb0RJG3fenpBhzq9BedcZC4c2mqEhfXtkuEL7+12CcE4h9
	 hZZvkYbVWlr2JJ0YdYRGJpyOGYF3FkPQF/9xvE5lOsSFasbZCYDObSGxxPj8OJPMOdiv5
	 QbSt+GfCYnwHqY4/yNHXROU6VSflvN5rUZVxBWhRq2uu4xNEp8xRw7fsgSb5C7xyzelmo
	 1cbVzkwibiuDj9v9eceVlKg+HUhZ5G6oVW95M7y0EWO5RKtXgyBEM4MaIrmp5fi9suZT5
	 F/PYKUwu6VRTmrXGYMRxttmGZ+pOIfiUVGgDaANSl4xbmgvWjbj44plZ22qRdCgjjog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohadb8da;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0036D606A327
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohadb8da
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374212;
	b=oFoJ5/Qxw3SslotKpO89LBe17X13xae/Z5ob3z3yZa47W+InOh2SzPww3Q4ZMTkW7upg
	 U99VblHQntjx7aCaNqasULn+W8uEH5U9Kd89LtKtXSNw0rw/BKFbrMCBJ/CMSYBpLmPfh
	 550eeBl2n3l/36AB5lSGwYUqT9KoyYNnt8J6iCTz5xidix0JUttJJ6e0pp1Od4XjF1B12
	 JfGl2r2m6BzfOem3mM5LsyFhuocYbkAegzd7sTpY81yEXvxme3+gp6nFlfZKRfzRfwUi6
	 8MGc3m+/wnpLhBCdygjusPba1/G+0liQ1McBCHd52FLNxBYVcCJJxMSE2G+q1abE7JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374212;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fenvi2w6weqKQXHwwE8f0SbXXJVZYDH+Lads5nIjqs4=;
	b=F78k1x806lgySMK2e+CHnitXR72nImKqIR5TdMj4sbFL7qJwpXfdsM9tRpx7h2QGZiUv
	 lwhp4dvs2NF3eLUAD9K5k0moKqYioXlgC9guB60L7kqO3XJ9WsWjTcjH/JjNC10aviC21
	 KXs1YB/uFsbhqvBnN8rFDTHMEpYUFWCse4x6CuM32ow+ytXhp+AgcmP0KU7TxOHiHwBAW
	 yfblldt0z5N8bP1I6O6bvuZr0k4P9ueUM22qWPSEEGCamen2y1UTs6s2FviXm/09OsWIQ
	 RCkksOl2XsnNN6NH4RY62NJ2Pihh3fdujOxaQ1DcHWbxYNam38e+KZzVBuY+1PAuBvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E4051F000DD;
	Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374212;
	bh=fenvi2w6weqKQXHwwE8f0SbXXJVZYDH+Lads5nIjqs4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ohadb8dauZz6rePv4I6oOye9zRkidUEErRSyA3IK0an6eytktVrAhAmoA/3BY9H+w
	 H8lXtd742BeBlTOh+ND8ek5hwQjJ7B3Oy+2jzRcxdaO6a5b+lkQB4R4F1KQXztpXJN
	 bxntVkuNCAj2eIlZPQZmQTeBZhZE1dePaxzsPk7NF9ORH1akMYvf3TGVUw1imvuk/g
	 ov5mAQ82fmRg7vP3LxZVGBM7ndnsRX5gmWcmSgmtb4d1JAgoANW8z3XUSNICV8HK87
	 mKWoFVr6UHKARcJgIeHemwxJpSz1Z4XIL7seZJurItWXiFZFjCK9GpWta3uzBGGivI
	 TEzXtuL3meuxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE3A958087;
	Sun, 27 Dec 2026 12:23:31 +0000 (UTC)
From: Zachary Stubbs via B4 Relay <devnull+zachary.sf.stubbs.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 06:23:33 -0600
Subject: [PATCH 3/3] i2c: algo: bit: Report an SCL timeout of the address
 phase as such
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
Message-Id: <20261227-b4-i2c-scl-timeout-v1-3-b5f7b2cefbbe@gmail.com>
References: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
In-Reply-To: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
 Stanley Chong <ale.sarick@gmail.com>, 
 Zachary Stubbs <zachary.sf.stubbs@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374210; l=3275;
 i=zachary.sf.stubbs@gmail.com; s=20261227; h=from:subject:message-id;
 bh=nIIbOcjzv/pVv6S+2kBQMn2OEbiru4NWzwEBVlr7FxE=;
 b=FAH04yjsyL7NKar+LPbeRn5phKYghSQBfjojUfSt1hWKsS9aEcP2vZPt78RgFmj1p2FynHtuG
 yyzM3EPG8MyBZDiG26DiMUBF0VYOo4N1I+v8J5lN2Ia0vVG9gUEHxhp
X-Developer-Key: i=zachary.sf.stubbs@gmail.com; a=ed25519;
 pk=/xSfLmlnzgmjeZV88qPsX57heg8MrsCJas40kBLKkpU=
X-Endpoint-Received: by B4 Relay for zachary.sf.stubbs@gmail.com/20261227
 with auth_id=2009
X-Original-From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
Reply-To: zachary.sf.stubbs@gmail.com
Content-Transfer-Encoding: 7bit

From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>

If SCL stays low while an address is sent, bit_doAddress() returns
-ENXIO, as if no device had answered. The comment above it and
Documentation/i2c/fault-codes.rst ask for -ETIMEDOUT. For messages with
I2C_M_IGNORE_NAK the timeout gets lost entirely, although
Documentation/i2c/i2c-protocol.rst says that they "may still fail to SCL
lo->hi timeout".

Pass the error on.

drm_do_probe_ddc_edid() gives up on -ENXIO but retries other errors, so
it now tries a DDC bus with a stuck SCL five times. That is about twice
as long as before the previous patch, because each try takes three
timeouts instead of eight.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
---
 drivers/i2c/algos/i2c-algo-bit.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/algos/i2c-algo-bit.c b/drivers/i2c/algos/i2c-algo-bit.c
index a282099bbd..c14a93cbcb 100644
--- a/drivers/i2c/algos/i2c-algo-bit.c
+++ b/drivers/i2c/algos/i2c-algo-bit.c
@@ -502,6 +502,8 @@ static int bit_doAddress(struct i2c_adapter *i2c_adap, struct i2c_msg *msg)
 		bit_dbg(2, &i2c_adap->dev, "addr0: %d\n", addr);
 		/* try extended address code...*/
 		ret = try_address(i2c_adap, addr, retries);
+		if (ret < 0)
+			return ret;
 		if ((ret != 1) && !nak_ok)  {
 			dev_err(&i2c_adap->dev,
 				"died at extended address code\n");
@@ -509,6 +511,8 @@ static int bit_doAddress(struct i2c_adapter *i2c_adap, struct i2c_msg *msg)
 		}
 		/* the remaining 8 bit address */
 		ret = i2c_outb(i2c_adap, msg->addr & 0xff);
+		if (ret < 0)
+			return ret;
 		if ((ret != 1) && !nak_ok) {
 			/* the chip did not ack / xmission error occurred */
 			dev_err(&i2c_adap->dev, "died at 2nd address code\n");
@@ -523,6 +527,8 @@ static int bit_doAddress(struct i2c_adapter *i2c_adap, struct i2c_msg *msg)
 			/* okay, now switch into reading mode */
 			addr |= 0x01;
 			ret = try_address(i2c_adap, addr, retries);
+			if (ret < 0)
+				return ret;
 			if ((ret != 1) && !nak_ok) {
 				dev_err(&i2c_adap->dev,
 					"died at repeated address code\n");
@@ -534,6 +540,8 @@ static int bit_doAddress(struct i2c_adapter *i2c_adap, struct i2c_msg *msg)
 		if (flags & I2C_M_REV_DIR_ADDR)
 			addr ^= 1;
 		ret = try_address(i2c_adap, addr, retries);
+		if (ret < 0)
+			return ret;
 		if ((ret != 1) && !nak_ok)
 			return -ENXIO;
 	}
@@ -547,7 +555,6 @@ static int bit_xfer(struct i2c_adapter *i2c_adap,
 	struct i2c_msg *pmsg;
 	struct i2c_algo_bit_data *adap = i2c_adap->algo_data;
 	int i, ret;
-	unsigned short nak_ok;
 
 	if (adap->pre_xfer) {
 		ret = adap->pre_xfer(i2c_adap);
@@ -559,7 +566,6 @@ static int bit_xfer(struct i2c_adapter *i2c_adap,
 	i2c_start(adap);
 	for (i = 0; i < num; i++) {
 		pmsg = &msgs[i];
-		nak_ok = pmsg->flags & I2C_M_IGNORE_NAK;
 		if (!(pmsg->flags & I2C_M_NOSTART)) {
 			if (i) {
 				if (msgs[i - 1].flags & I2C_M_STOP) {
@@ -576,7 +582,7 @@ static int bit_xfer(struct i2c_adapter *i2c_adap,
 				}
 			}
 			ret = bit_doAddress(i2c_adap, pmsg);
-			if ((ret != 0) && !nak_ok) {
+			if (ret < 0) {
 				bit_dbg(1, &i2c_adap->dev,
 					"NAK from device addr 0x%02x msg #%d\n",
 					msgs[i].addr, i);

-- 
2.55.0


