Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798658035;
	b=LXSNhpwGweSx3FzATLU5IbW6W9+Bc8eSQjrIkj8DxgTDS7uwKcgQDIsmUOYEj2MIyHjL
	 6n7J2Id/vi3PDIdB1Y5Rlgjq/qB91tvdTgKhKZXrV/QcbC/6y1OrcxhaZL9X6iR/isylc
	 gRAeGLXM+Vebi+24jxGLEMTpnIiS7xL8QoIpn4xhkZgC+HD+6NG5BsuUs3gOevVco/Mn5
	 C8BBHHjI8fWVVH9iQEfu8BDwBVRY8oIC5cWoFwoJIr2pRLAjVIFx2vpr161BApznql+iP
	 HIaFme09d9ipa+Zvgqu26ZgwiOEM64pAS7XGQdVplShgM5nguyHY9Lv04yF9A5FWt+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658035;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lhaJ/h3jrAmO8XnHYdfMPbmIFqyR8B3fKP9f/mkYiY4=;
	b=e4W4rAQ+WdRKtU3eSr7dwnrVya1kbr2BmejLj1xj+tPaUDrKW6b2ocbhwFpnumjzyG2Z
	 tsnCUW93qsdOpprt1dZv/FlF4xRg52xgu4BUZfF1bbfbTdzMVydqRBlDe0o+GX2FjCYlj
	 miNOmFG3aetEsPXWBYMt4VOvYVsbi+Yk4gf5YWyWcsg5m6M9ElixyOFnh9mVB0FJGbr4c
	 zAg7Itnq40oSaz45V4lmPsJUXliIYhKKr00rPBapkRzydMwu00iREot+ouYEOpaTO8V8o
	 Hja8AZwR2NYu6Sv1+7fuq90WBHdqDz0cumQbM+zGkZzXzVMpgBgNWD5xMY9zaZXmhSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Npv7ivcE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7E9606A31F;
	Wed, 30 Dec 2026 19:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Npv7ivcE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798658035;
	b=MH/TrbDCFAVB+k6av7k24pthIdrknZ497hiRm7R5m+G7KTYM4Fp4h/jeCMjVoOtk3w/s
	 BbxlzuQerdudRbTWoibDx2Mtl+h1mf5weCxM6euWJKAIpiMipHKUHnZl9H/BadAeQSo2i
	 jYeQLDj3P+zPdM9BeGGuwHmHSMO9DC+D9ZC5AIPrJaxJxS5bjX3giW+FAUH02RWvk0eoR
	 oUq2aDprp9nc1I7nF0+CRlU2ZatfzPs6YJpzWdhOofz4rPwz2jsYmclCAOgXSnpw2GNb7
	 nbp7hj1BjyRa4vkGUzzIEMTQS7+pn/478PVoNfDntu/rBZmqQwakVWnIZo9UvQLGFkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658035;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lhaJ/h3jrAmO8XnHYdfMPbmIFqyR8B3fKP9f/mkYiY4=;
	b=zx3bcCrHBTz7L5ImPRUbGvGvxwQVQzkvUt9WflTLlyusSZTcKt2GmkQrQUI9JFC9V0HX
	 joYcSc7YJWrYyKlORsRb+Yhd23t+4trzWW2W9WzDLqkwJ59XCtuY+m/Ejs5H3cM35GarX
	 3eL8X/bmc9ezMS1rHcJZBMtbhL//84KgBDf4NSCCwYpqAzX33vbnXAkhCcD5OmrTGtS9u
	 I4O5tNUYQzK6zHWAsnAJLprr5BQ9PxCJFui1E/SUVdXL12uJWKncp7DsGXDHY+4NTb4Gh
	 519y8KzY/JVTJLhj2oHyIslgdHtLuUnwyFFBaYafcOmvyR0fdQrml170kbLIIcFVpyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1EF0B1F000DA;
	Wed, 30 Dec 2026 19:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658035;
	bh=lhaJ/h3jrAmO8XnHYdfMPbmIFqyR8B3fKP9f/mkYiY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Npv7ivcE7NMhuIusbJTWSCjk0WiFTDYBalUlURBehxxhFZ0ZT2hsbX73ERU/3Shri
	 3n5P3dor8SGTlOQy+YIILvUM7nakX9JzVY61fdxSD01RcfKwg7Oqv7IbSmWSRVLqb8
	 O4TS99VJYK8FWRp1Us39nOS3ZmGVR3ymJWfM4sr+iaZIs3J0lhqkx6FLgsqq6BHG9u
	 wnH5HfZ1TVWkEwzqZmNf9SmV9R8A95y71gKQGDWps/oriJDHPF5ECzGmYk1kf/ZBiC
	 aWXPuI+IW6cWdUcma2q7w4VVt+Cy5odX8TOFuheOayVBDIVjy6ntlXfldlg1juJgu6
	 HGw1geUdql0qQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7248058C29;
	Wed, 30 Dec 2026 19:13:54 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v3 0/2] i2c: i2c-gpio: Support buses with shared SDA
Date: Wed, 30 Dec 2026 18:43:34 +0000
Message-Id: <20261230-i2c-gpio-shared-sda-v3-0-daf6f996f2c5@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIANZQNWsC/42Ouw7CMAxFf6XKjIGEQgsT/4EYnMRtjSBFSSmPq
 v9OUiYWxGLp+HF8BxHIMwWxywbhqefArYuwmmXCNOhqAraRhVqqjYwFWBmor9xCaNCThWARsNJ
 WFgq3pshFvLx6qvgxWQ/HD4ebPpHpkiptaAwE2qMzTWq1nmt2iwuyS9OGQ9f65xSql8ny+38vQ
 UKpcyltvi2tzPd3fp1p3lHUpwC9+kOiYAmF3mCFuEat8EsyjuMb1WVeqywBAAA=
X-Change-ID: 20261202-i2c-gpio-shared-sda-afbd172a9c74
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Andi Shyti <andi.shyti@kernel.org>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798658032; l=1395;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=PGkNfLgApsxEC8eQZ/bMSwSjw5ENfqMrUSyQpqzxuQw=;
 b=PN3U4KZuxbx3TLQ8zwt+5KzYlNnch5oASwOtF4ocjn5xGZSja+IopIYQA1iBm5QOTMY9bGpNQ
 so8JCjh4EGHCSIynA6RQNta6nalVsbBIBLmOTfmJJegXaLnmf3QOthY
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

Some Realtek based switches share the data line instead of the clock
line among the I2C buses of their SFP cages: the Acorid GLS7700-24F8G-4X
has an SCL per cage and an SDA per four cages. The second patch extends
the shared SCL support of i2c-gpio to SDA. The first one fixes a race in
the release of a shared SCL that the second would make more likely.

Changes in v3:
- Friendly resend with no code changes since v2.
- Collect Bartosz Golaszewski's Reviewed-by on both patches.
- Rebased and re-verified on current kernel tree.
- Link to v2: https://patch.msgid.link/20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech

Changes in v2:
- New patch 1: Release a shared SCL before it can be requested again,
  found by the Sashiko review of v1.
- Patch 2: release a shared line the same way.
- Link to v1: https://patch.msgid.link/20261202-i2c-gpio-shared-sda-v1-1-8b411d498d14@wizle.tech

---
Anatoliy Oleinikov (2):
      i2c: i2c-gpio: Release a shared SCL before it can be requested again
      i2c: i2c-gpio: Enhance driver for buses with shared SDA

 drivers/i2c/busses/i2c-gpio.c | 190 +++++++++++++++++++++++++-----------------
 1 file changed, 113 insertions(+), 77 deletions(-)
---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261202-i2c-gpio-shared-sda-afbd172a9c74

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


