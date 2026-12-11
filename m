Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959426;
	b=gXAAIRwkgmwcJ22dPMU2srtQvlobN+arxia/BOEGCtkyp/YBPH2H+59xMgtiS3BQDYV6
	 95A8p+NBDs9BbdxYik84C+GHxwDBfBbaW/JIX9v/cuHOPsjIrzXK1+NdsFLbCnFyiLar0
	 EcOIZAvPcspUN1jdxhmHuZzZeE0FWU5HwwrFgHyb5Js95pM+KhAAKGBBknTOk9KOyU6Pd
	 4f7pcvHhkIztWiHcJFxx0UJE7cyuHeC4oR3cWyyIkWE9vfmIKpQ2yXjQQn3JIv5JV/pjM
	 jZi5FPd53ko4s8o2hC8N98rn92XwaO6Clc3y1ans1FUCSUo6Wmw2H7HO75Ji7InH7eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959426;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pSQAJ6da7YVFe59rZXMf40k+Oal5YqjMvl7D9yAROfU=;
	b=zrWvRybZ2eVj01G7DiQu156c2686whpRDlnKWAFL31Zax5rzrL+lrLV5yJKoH1r2+Y+K
	 GGe+m12w/Aiz45DlEseQFp75o0Fk/TpDrT/PpczyynoK7jzQ+SvSfxqeHk+RezM93DWeM
	 fUjsc5O7F1StRyRla5tO2zYLXDMuS87zz52UsZqjnF5saR/zxvW6g/rJsOxgNYCRazBcl
	 sPhtn9hm7hEiHXOwGyjx13uhwxE5n9Qlw3v+tuoaBgOyqDVP1lPbh3mk6qXl9HopU//fe
	 vgpzRdbuiJNFlFdH7k6YAfpU0/0PxVApCH7zunedVhrxhzH6JbZ0fiLv9eGsXkFoxyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PQk/AEm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D02B606A31D;
	Fri, 11 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQk/AEm/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796959425;
	b=Z0lNh+/ThVaDNA+it9KIBEVQzT0wcdpyTBS+3jyO1FC2KQtEdcumYHFK6S4wtqt4fOqo
	 onOVQTKOxzpeAVe5GcQ1UuXVQMFD8hqjDUTY+CaM10c2DnV9BSWMXPFgL0PTTytneAsOF
	 uXxnlIPYFh7AsAM6z0v9uZIcSHTxkuf8C5ShwJsQqjI/n9eaoedK6JevWGW3PMnDWT74q
	 dHhPsceIY50BdxsRBd7c8y1hLb4OB1KNu5yJz8OzUUAuYB8U6bvI/FfmobXFtB6AYwfQg
	 cN6gURh33KfQfWYti/aSDhO6yPHHDh3G78w69aiaGMJmCbDMMIdDKbjDxSO8j3ZDMMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796959425;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pSQAJ6da7YVFe59rZXMf40k+Oal5YqjMvl7D9yAROfU=;
	b=l+s2osmeECLPrDoNWkuDFCGTcOtj0GNZplRQvM2+y/bvNpihU9gu3KnXmUoUJMwf6dlh
	 oluXqaaBaS8oNBY8EyDxgYjpJRRDRs4fB8DwBqFi/E41QR2JYPcTU9FX2pJuhWt8bDmUc
	 d+wOqrQNbOnS21UfTrwNN/r1vlaGiH5jFdEUKb/HqwWV7tYGG9Op26EH5MN9Z77hc2uhD
	 Zu2MAgI+rZ/M/BA2jwHNLQo5PrJcMSsh/k9JyO7bSUn3yG1Ib93lhi+tSMIetD/YQxw1s
	 WOgxYyzyfOy0og3AuZUjXMC+oDNK4O18LIAQuq9RhpIFDoz875p8m65aiWrf8UfDrbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D32951F0092B;
	Fri, 11 Dec 2026 03:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959425;
	bh=pSQAJ6da7YVFe59rZXMf40k+Oal5YqjMvl7D9yAROfU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PQk/AEm//Ie4fiot5JiL+s5dzqi9WpgyKbReQ1UXhGLpRtvg6YLwCYy2+KjMHs0Gl
	 HxxSCuC6HG6yx17PoyWPGSj8hIvT9N1ln0k6kCjbhcSfsHVlnL5IthUODGSuCGf0Dq
	 1EI+8OkvnpdGJdcZn4p1xRT2gh6FzT1OI5QH95nSz0nHdOGeXFChclCY6gXTEMB6+a
	 D9Ay8tJ2Ja3dmYe1wqIfQBFmutxM6jVcgMiXll/XMa27D3Z/JRHwkFtABjFMyh1zrw
	 Yg0+YIkBb0821iF8LNcXRapZ3VHmYLMEDuxUYGp+PHzdt/Fc07ZDnyz85tQodyEEN2
	 /Zw/x8IAbMyYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E9A75247C;
	Fri, 11 Dec 2026 03:23:44 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v14 0/2] i2c: Add driver support Amlogic A9 I2C
Date: Fri, 11 Dec 2026 03:23:30 +0000
Message-Id: <20261211-a9-i2c-v14-0-bcb1047581a3@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIALJsG2sC/3XSTW6DMBAF4KtErEvrmfFvV71H1YVtxglSAxVEK
 FWUu9eOUoIKXdrMx4PRu1QjDy2P1evuUg08tWPbd/kA8mlXxYPv9ly3Tb6oUKAWDqD2rm4x1ii
 lsYzI2lKVh4MfuQ6D7+KhjOeRlzLW8flUHn8NnNrzLej9I58P7Xjqh+9b7gTl9p6A8jdhglrUw
 frGBamT9PbNHz/7fRufY3+syksmnCEIxBlihlIxRU5gVEhrSEvoZkgZmkAixiiEIlpD+YBZzlB
 mqDxoh6CCZbeGaglphipDqxM2sQHjmo1/1Ev4WI4uy/Feg4GEOm1Asw1NgZRRUJR8kmtoFxDED
 G2GwK5BbTFZHdbQLaGZobtvlaJ1MrFfQxDbMqeLmoi985wio9igsKT2QUt7tPXExqUkaSsV/6G
 lPylaiooAgfUGXRQIUD9oaZBDnT/VYIzyT/Wu1+sPo9YTPHIDAAA=
X-Change-ID: 20260911-a9-i2c-24478e22e683
To: Junyi Zhao <junyi.zhao@amlogic.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Xianwei Zhao <xianwei.zhaol@amlogic.com>
Cc: Junyi Zhao <junyi.zhaol@amlogic.com>, 
 Markus Elfring <Markus.Elfring@web.de>, linux-i2c@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796959422; l=4232;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=faihmZ8h6qMlSYDnd7bemQYeJe2jgl9AB/491RKXGTA=;
 b=rXGFptOTbDrLF34kPD4ZDeYdF11De6N3Znm2bqzECsUFE1akoMyWy1hUB1FVtjkujUFWoCitz
 vpX1ebGg9OvAsN1S/dXoYxXRPgQ06U+/EQO7hhnAOCJGD+v3EvZQ8/1
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Add a device tree binding and driver for the I2C controller found on the
Amlogic A9 SoC.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v14:
- Use i2c_update_timeout helper function to get timeout value.
- Check for !i2c->frequency and return -EINVAL.
- Link to v13: https://lore.kernel.org/r/20261126-a9-i2c-v13-0-926e2072cc4f@amlogic.com

Changes in v13:
- Fix commit message in the dt-bindings patch ("device tree" -> "Devicetree").
- Clear pending IRQ status before configuring and starting a new I2C transfer.
- Link to v12: https://lore.kernel.org/r/20261118-a9-i2c-v12-0-fc83c53121e6@amlogic.com

Changes in v12:
- Cancel the initialization of local variables "ret".
- Link to v11: https://lore.kernel.org/r/20261118-a9-i2c-v11-0-68a3e79ff43a@amlogic.com

Changes in v11:
- Convert hand-rolled spin_lock_irqsave()/spin_unlock_irqrestore() pairs
  to scoped_guard(), and drop the now unused  "flags" variable.
- Link to v10: https://lore.kernel.org/r/20261117-a9-i2c-v10-0-33ea9aefce20@amlogic.com

Changes in v10:
- Convert hand-rolled spin_lock_irqsave()/spin_unlock_irqrestore() pairs
  to guard().
- Drop unneeded braces around the single-statement early return in the
  IRQ handler.
- Add MODULE_AUTHOR entry for Xianwei Zhao.
- Fix commit message capitalization in the dt-bindings patch
  ("Device Tree" -> "device tree").
- Link to v9: https://lore.kernel.org/r/20261117-a9-i2c-v9-0-7b303c894fea@amlogic.com

Changes in v9:
- Use guard(spinlock) instead of spinlock according to Markus's suggestions, no logic change.
- Link to v8: https://lore.kernel.org/r/20261110-a9-i2c-v8-0-1e9d2682f86b@amlogic.com

Changes in v8:
- Reserve complete(done) into lock, and adjust the code process in irq func.
- Link to v7: https://lore.kernel.org/r/20261104-a9-i2c-v7-0-b31f2b53faf4@amlogic.com

Changes in v7:
- Move complete(done) out of lock, and when state = idle not complete(done) in irq func.
- Link to v6: https://lore.kernel.org/r/20261104-a9-i2c-v6-0-baa6171f26f8@amlogic.com

Changes in v6:
- use xfer instead of master_xfer interface, and when div=8 remain valid.
- Optimized the function.
- Link to v5: https://lore.kernel.org/r/20261103-a9-i2c-v5-0-86f2dcd179d8@amlogic.com

Changes in v5:
- Mask out I2C_FUNC_SMBUS_QUICK and return I2C_FUNC_I2C | (I2C_FUNC_SMBUS_EMUL & ~I2C_FUNC_SMBUS_QUICK).
- Link to v4: https://lore.kernel.org/r/20261102-a9-i2c-v4-0-5a169215b8e9@amlogic.com

Changes in v4:
- Repocess xfer len equal 0 use I2C_AQ_NO_ZERO_LEN, and Optimized the function.
- Disable A9_RX_THRESH_READ/A9_TX_THRESH_WRITE enables of irq when xfer timeout.
- Use guard(spinlock_irqsave) instead for direct call spinlock in xfer timeout process.
- Link to v3: https://lore.kernel.org/r/20261029-a9-i2c-v3-0-7b30ccc00533@amlogic.com

Changes in v3:
- Based on the questions raised by the robot, the data flow was reorganized.
- Some processing was optimized according to Andi's and Markus's suggestions.
- Link to v2: https://lore.kernel.org/r/20261022-a9-i2c-v2-0-45e3cef175bf@amlogic.com

Changes in v2:
- dtbinding: make some minor modifications, suggestted by Conor and robot.
- driver: Make some adjustments, including macro definitions, format adjustments,
          adding quirks, process optimization, and so on. According to Andi and robot's suggestion
- Give up MAINTAINERS file the separate submission, make it together with the driver.
- Link to v1: https://lore.kernel.org/r/20260924-a9-i2c-v1-0-b8ad9b46f4a8@amlogic.com

---
Junyi Zhao (1):
      i2c: amlogic: Add Amlogic A9 I2C controller driver

Xianwei Zhao (1):
      dt-bindings: i2c: add Amlogic A9 I2C controller

 .../devicetree/bindings/i2c/amlogic,a9-i2c.yaml    |  56 +++
 MAINTAINERS                                        |   9 +
 drivers/i2c/busses/Kconfig                         |   8 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-amlogic-a9.c                | 433 +++++++++++++++++++++
 5 files changed, 507 insertions(+)
---
base-commit: 4cd099f240b0b74101fde32b6e3b15ea6e26714c
change-id: 20260911-a9-i2c-24478e22e683

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


