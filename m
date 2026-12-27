Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374212;
	b=pCwah2w8eIf1glkRWrYlW52hdxA//IpWt58oiQKwXO3hdwx/YWv+tP1bq+PNKGWbJK2+
	 3/4wqa1PbWZPQ9jnq9DaVnHBbAe3d0kWRb1odlDzTx1Szt/uBkfb8n+MfL1bwE7IA1L2V
	 4krnXXPfIs7yvsJwoMub8QwHFNtU/t5iUhdQeqw9O+lNWmoCcE6XAwWXxHSIC2tL/z5Qg
	 c84h3Qxf1u7iYA2bh8WmiIt2qKpk8njXUhd8iiT6rAGWCHRcHae2KYKSRS8ttq+OlpjEw
	 yi15iRdPSRYw87hLj04hjw6U+kKZQQNalYAqH1xlhamowLCX+I+zdwgwOYZeWHfxkRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374212;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pBxKpWJYohzEofrBRtvfYST5tXi+57ontNvskOVPWhk=;
	b=VEK5ZNKE1GYRH3Xli2hEK19XKXc3jL0vJtfeu+KckNjDeF05VM2S2GIoLPt2vu6T0dxw
	 k9ELx32/nvyvZoScikiMFI7sF5IeuXh1UETEHKkLGqtKDvrJlBpuPYMDpI3UdcpgzZAUD
	 w9Yd1BKRAGwCbc9o2slLD9jhNr+A8KrtdmltqpG3WErW7ZLU7cX4LjtRNIPq3sqC5gIQy
	 WdCTTldMTAD6XvdMPzes/KsIHnduNCn7o5wxoBbEo/27B/ff3ZrqvRnbSZGr/GLeAxz/5
	 3005PZgecECSedg9/GfYAt1khmweEswEYZ6wNAtxDmbqQtDptAdfUpEeNXJbCX9LhIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQF3kWJU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA86606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 12:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQF3kWJU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374212;
	b=fuIWQoqUJP/s7LMnYC5ZjboNByJiHx/uHpMBl46rsP3R/YgORfg040PbBmT8t6teSimW
	 /mj+8oDG1y+M2o5mqDOxvGyOlLHclKLMk9LHSgp9obINSykoB0lcEACSsB9/IArFHvtaW
	 TK1JuJTfp1Y9PbADpM1WZKSdr+Vh5vVfgm7CpStLmvOwaPRrBW4clHPCVcoXo+bKq11w8
	 VOA6BA+KN1QnhvpRpbGeRFL+0PIdSh+oxsefXBNSyLGqJ0gLi2O3HggmbsewUNfQf5+qs
	 GMgdg+dLUV8tSQB3rAm5XhLRXtE/OAdsKSKfZNgISLkbL6embuE0ZxV/PjxNeuwWBUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374212;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pBxKpWJYohzEofrBRtvfYST5tXi+57ontNvskOVPWhk=;
	b=3DSZpDKKa/RWhjKyRm+MyY22CHSrFSqQzQsIALr+57ZKAlOrk3kcyk5I+f3tMkdMGIN1
	 WTcx/zKylHjkg/+0eC//UinSM1eV3SjK4g8w7vgrCbcw3BRuk8D26yKBuoDAH3UkTjayz
	 bethwgDkuthOKtNfK1dpsZIkoCt7Fs9pKp/tj7pik+VfCtQEQkE0lKxQ9pk37iEfK8tJw
	 3LOrasJ5mlempYU6e2Vq9W9AwLX5BZBTcnYkBA2+ma90pDxu/eRQC+OV8dVhKPEkm49+L
	 T9uJqDbNz/iPfjZOMAq7jUysCUovBz6AtB51md4IWfhOpJUMa8dAiJfD3ctRRqgrbag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 828851F000D9;
	Sun, 27 Dec 2026 12:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374212;
	bh=pBxKpWJYohzEofrBRtvfYST5tXi+57ontNvskOVPWhk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FQF3kWJUpgf6uk6ZFEwXhLJw43y5Sna1FhJEqaIKScMjLyWd5v7YqvXkMJHtxHlVg
	 0W+rtKMBlLBuntQIqyAsCuljSdmAaRhfH7KMEFAiMYe3hxCGiC2hkDkrSlwO7sOqpT
	 r7RDjskBfK0Zd368TvL7Dw/J/krmjXjRHqPybh6A3s9dOHv16Nqz8RBoMtM4VUqX63
	 qQXmCntmEkaYIC2nwwcFIyge7X40ueopkyVrm6c2VC6UlTP3iYBvUFJ/g+6SDW87pd
	 xYkeLyQ4mQ6PQo7lzdauWvolhNEo2h6uxfadpEjd533455gCYsYzMK59Qys2kHj87C
	 qIKjGkrypNuVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0141A5807F;
	Sun, 27 Dec 2026 12:23:30 +0000 (UTC)
From: Zachary Stubbs via B4 Relay <devnull+zachary.sf.stubbs.gmail.com@kernel.org>
Subject: [PATCH 0/3] i2c: algo: bit: Don't report success after an SCL
 timeout
Date: Sun, 27 Dec 2026 06:23:30 -0600
Message-Id: <20261227-b4-i2c-scl-timeout-v1-0-b5f7b2cefbbe@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCQAxA4auUrA2YOGjxKuKinUk10j8mUxHK3
 N1pu/wW761gElUM7tUKUb5qOo0FdKrAv5vxJaihGPjMV2K+YetQ2aP5HpMOMi0JL4Ed1R2FmgR
 KOEfp9LdPH8/DtrQf8Wk7Qc5/dWGX7HYAAAA=
X-Change-ID: 20261227-b4-i2c-scl-timeout-3d2418f1d81e
To: Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
 Stanley Chong <ale.sarick@gmail.com>, 
 Zachary Stubbs <zachary.sf.stubbs@gmail.com>, 
 Karel Kulhavy <clock@twibright.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374210; l=3869;
 i=zachary.sf.stubbs@gmail.com; s=20261227; h=from:subject:message-id;
 bh=uVRSU947icZWTyVp+QKwFOV/oo7zebX5gmFTVfjWldU=;
 b=b74/M0sxtoDkZ0vfovqPJ2XE4JgWN80DLOj6amWOJFGj/OiQda7Uv+vFf7G8hY6LFOf5Uzib0
 vCiPvylyQdiB9Jww/7DDRze9pvs3pxqrmjuYA2bnTz1u4ln4/JegEkM
X-Developer-Key: i=zachary.sf.stubbs@gmail.com; a=ed25519;
 pk=/xSfLmlnzgmjeZV88qPsX57heg8MrsCJas40kBLKkpU=
X-Endpoint-Received: by B4 Relay for zachary.sf.stubbs@gmail.com/20261227
 with auth_id=2009
X-Original-From: Zachary Stubbs <zachary.sf.stubbs@gmail.com>
Reply-To: zachary.sf.stubbs@gmail.com

i2c-algo-bit gives up waiting for SCL after adap->timeout, but in two
places it carries on as if SCL had gone high. A target that stretches the
clock for longer then loses step with the driver. The transfer can end in
success although the data is wrong, and the target can store bytes that
nobody asked it to write.

Patch 1 fixes this for the repeated START, patch 2 for the retry of an
address. Patch 3 returns -ETIMEDOUT for a timeout in the address phase
instead of -ENXIO; the first two work without it.

Parts of this were seen before. Kyösti Mälkki noted in 2002 that the
return code of sclhi() is ignored in several places [1]. Karel Kulhavy
sent a patch for both places in 2005, because the retries delayed his
boot [2]. It was never merged. I found no report of wrong data, though.

Tested on a Raspberry Pi 5 with i2c-gpio, a timeout of 100 ms and Linux
6.12.119. The target is an FPGA that acts as a small EEPROM and can stretch
the clock after any bit, for any time. Every kernel got the same 3000
random reads of 4 bytes, each with one stretch, and an ordinary read after
each of them. The test compares what the driver returned with what the
EEPROM holds, and counts the reads that ended in success although data was
wrong or a byte in the EEPROM had changed:

                                     the read    the ordinary read
                                                 after it
  6.12.119                              19              23
  + this series                          0              29
  + check for a free bus                19               0
  + this series and that check           0               0

In 2000 random sequences of up to three transfers, there were 44 such
transfers with 6.12.119, 23 with this series, and none with the check on
top.

The check is one of SCL and SDA before the first START of a transfer, like
the one Stanley Chong is working on [3]. So neither replaces the other. The
series alone makes the second column a bit worse, because it reports an
error in cases where the target still holds SDA.

The price of patch 2: 54 of the 3000 reads worked before and now fail with
-ETIMEDOUT. In all of them the target stretched for more than 200 ms within
an address byte, which the old code survived because it kept retrying for
up to 800 ms.

One result may matter for the check. After an error the target can still
hold SDA, in the middle of a byte. Today the clocks of the next transfers
free it. With the check alone nobody clocks SCL any more: in a simulation
of this driver, 110 of the 3000 reads left the bus in a state where each of
the next six transfers failed with -EAGAIN. With this series and up to nine
clocks before the check gives up, no read ended in success with wrong data,
and the next read always worked, after all 3000 reads and 2000 sequences on
the hardware. I have a patch for that if it is of interest.

Mainline is only compiled so far (x86, allmodconfig, W=1). For 6.12.119 the
patches apply with an offset of one line.

[1] https://lore.kernel.org/lm-sensors/Pine.OSF.4.50.0211280002430.20734-100000@kosh.hut.fi/
[2] https://lore.kernel.org/lm-sensors/20050611110823.GA21311@kestrel/
[3] https://lore.kernel.org/linux-i2c/20261027130315.390-1-ale.sarick@gmail.com/

---
Zachary Stubbs (3):
      i2c: algo: bit: Stop if SCL stays low at a repeated START
      i2c: algo: bit: Don't retry an address while a target holds the bus
      i2c: algo: bit: Report an SCL timeout of the address phase as such

 drivers/i2c/algos/i2c-algo-bit.c | 45 +++++++++++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 7 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-i2c-scl-timeout-3d2418f1d81e

Best regards,
--  
Zachary Stubbs <zachary.sf.stubbs@gmail.com>


