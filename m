Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796272540;
	b=lbCtcLIebsEDJ5g88BKTUB6p5NW8arpFk/r2sJ2Ct4Pt45GOIzM7MT4SIEuBhMmCCzTT
	 V1toH3DihL1a5Fs42uEbmKVGO5orWMYXUe+M2yqBdIWrkp3k/0KgOCwHB9vybpTakrlgd
	 kcTyP/5OwQhQoCs9p9yt3eiaIxoHs4OX73/Ms22vZzxmFxCRLJ0UjRFFDJpf/AsJsV1ju
	 3C2oORCj2vA8O7r+qmXbud903qhsSRidfi8e3unUetXW05WLochGbJVqx+6HSvP1EaM6+
	 8FV8uDc6y3z55HibOkIKBgNIdUguDJBDwG/zWBOfp+N18Cvhne4lfVtzRCVvbBE5xJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272540;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bl1bAi3iad7wPXqyOs3lpbaWhTUhT/zBo4bXre1uspk=;
	b=KBOiAVa09PYhZOOSf49rYoXsVvqmAIUpaD5kDzphZmOm/Q/f/oQxVxTxttCmzdcULT05
	 JoyM0hIEKminff9pH01ZPdn55KlGmG02/J5VUt3MNG4WvYTdIiUy2OoybqEUhUl3Sb6p1
	 gDlG9bEelTKaxcfzrVokwGXI4Kk+dj/lnO+iFDC+k8mfPgjiTkwy6PjmOpu7d196Rugj3
	 Szq9howgTqpEdj9sVEK1wJfGXvLkswYSoOA4pqu2l1EwdjnGpvrhk0QI8mBMss4dotWmV
	 b/tmxlvhNi3RJ4/rUlZGcDLe7ZUaCrz61wQSInVN3XEXzyJyhpzyXe6ncWz1JMHPO+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TCIa/He9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58742606A322;
	Thu,  3 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCIa/He9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796272540;
	b=dSC30N8TDW+Lv2toVVtp6VQJW1TDRd6SMVoOGaCcWBWbpcwWHNzU+nbNM4s0Zk/5AlGi
	 n1ljh6ILQgWtoqD05xZZtxF4ijrrF954FqsffgmlE6BqWQq7YnyR9CSCJIZCjqOOJviDS
	 Prno6QgZ9RYu20u+odYd8SyiW9TSzMdzB9bp4+ebY1xqlUMtFzw96RBEdSBpHWJQ+1bPF
	 dDqhfuE378Fwax4v6gvA7wq2yoVnEUJE78jF+mqUaKEiBMoH/x2v9RQAL2bgHlX7tMdCx
	 npAOnBJdZ63UkUxCnwulXH8qzpMTuCaB2YZf1uNwoTMD4S7r3iA5dUL3RmlgCklMh6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796272540;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bl1bAi3iad7wPXqyOs3lpbaWhTUhT/zBo4bXre1uspk=;
	b=eS6dDoEOpycAAU9/x8i9xVpec+1pZxvjIu/4gX6KwD/2gEqeVWUIQGfF1CqydQ3ZnA5y
	 oHIfg/96MOjBDiJin6md0ndJpUhprjSYruj83YpfQ7fq5B1Z1oagsdISWIiVmRhFrl78g
	 N4vkVGwLKTtnao15ow3V+RJ/7Ro1rGIQNXZY3vX70xBrTxI8mQXfOJHMuggGxH4VmIySM
	 5fsdVVjpIPDKqN+8vb9++JeSIo2OEZbbyFvEQ8SLeYZyKPGExLF7+fu2FyhnpMW4bapqn
	 DQIJv1XeJetEeHbDBu1n6Zn9JeRboPtFkZNGcePTNHm8RdWjOclov6KP1gFDxI+DtNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 459281F008A0;
	Thu,  3 Dec 2026 04:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272539;
	bh=bl1bAi3iad7wPXqyOs3lpbaWhTUhT/zBo4bXre1uspk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TCIa/He9cVT+jNGzLDEeanPjAs90dzMfIGZBTp5tubfJYgbHYAHWFlyXLpBTFOzWe
	 /vvEV3Tv853xH42U05i49RF5ufMt5LpR45B5Znk2MwFjm4CZELXvLpNf/jU5IJzKlj
	 DAeKUv0aTadxYIwz/nZVbIFpM90vu4NUqcxOTs5S4iYjfSYLL4Egj4RhmylgDxP1F9
	 5fGhkLsb2PjiBylY7L7zAiPgJbUAWCIHZbQ3qRacaiI5Oi1nj9CkNfFP1VVXZSjJM2
	 YiVMwmku+t4mfEdzFypykx+TH/JD71OKI+Uuw77FTcjRgwLpKSjDl7nRGL+kqGtSju
	 ZP/z07q9KtfyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99CB14F7C5;
	Thu,  3 Dec 2026 04:35:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH v2 0/3] i2c: add Ambarella IDC master for CV75
Date: Thu, 03 Dec 2026 12:35:14 +0800
Message-Id: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAILxEGsC/0XMyw6CMBCF4Vchs7amM0BRV76HYVHKIJNwMa1pN
 KTvbsWFy//k5NsgsBcOcCk28BwlyLrkoEMBbrTLnZX0uYE0GUSqlItNrYScstiRK/uK68FAvj8
 8D/LaqVube5TwXP17lyN+1x9CGv9IRKVVQ2dszGDwVJqrnTvreZrs0a0ztCmlDzqaNJOkAAAA
X-Change-ID: 20261124-cv75-i2c-a1b2c3d4e5f6
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796272537; l=1644;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=yF93q91Mip3c2gxz/jCDoaXiK4fYTf/8nnlrMbGnSBM=;
 b=XTS9AF2WH32+rcJsCG5LkeGPGPjFoJkYcl2D0xrFAIPpcr/rcRKg1/XRckHkJilu09tPojAkZ
 6ZNWTT/IWt6CeB/uhIPekZTOu2vi2sPDGa/AMQf18lL1M/EbJPgaLnm
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

Add the Ambarella I2C master binding and driver used on the CV75.
The driver supports standard, fast and fast-plus modes, 7-bit and
10-bit addressing, and repeated start.

Please take this series through the I2C tree. The CV75 SoC and DT
are already in linux-next; this series is the I2C binding and
driver only.

Tested on the CV75 EVK via the local cv75-mix branch with
CONFIG_I2C_AMBARELLA=y: controllers probe and bus transfers work.

Changes in v2:
- binding: drop ambarella,cv75-rct.h from the example and use
  clocks = <&rct 3>. (Krzysztof)
- binding: list clocks before interrupts in properties, required,
  and the example. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261201-cv75-i2c-v1-0-729176f61836@ambarella.com

To: Andi Shyti <andi.shyti@kernel.org>
To: linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (3):
      dt-bindings: i2c: add Ambarella IDC controller
      i2c: ambarella: add IDC master for CV75
      MAINTAINERS: add Ambarella I2C controller

 .../bindings/i2c/ambarella,cv75-i2c.yaml           |  62 +++
 MAINTAINERS                                        |   7 +
 drivers/i2c/busses/Kconfig                         |  11 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-ambarella.c                 | 469 +++++++++++++++++++++
 5 files changed, 550 insertions(+)
---
base-commit: 34cf6dafc47441dfb6b356a095b89c3585a93714
change-id: 20261124-cv75-i2c-a1b2c3d4e5f6

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


