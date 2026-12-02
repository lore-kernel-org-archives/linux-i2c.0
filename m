Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217395;
	b=kDW8im7rT7JXNO2TGSxCdBGZpZDPYNWxtW/ZkgRroHpRS3rCwHt6hBJizkC/ktkb43+S
	 dKPSSO0ynBQY9kaaVtuxqEi0FIwLnLJb0rJbwazEQy4UWh2TvQNiAXwwjEu/z1BpCZqgO
	 peOa1vyPKj/Lgyyb7J34fiP29HmeISDmPQOCfUaiEYqRgElq9uIlIxo7c/v5KuaOj7tlb
	 eD/nUSuj4aOn2dgJZXeZ2Mk/fBCT5Zac6hkWZ0mKRquZSGeXfP1wX4ed9HhtQFQDXeoap
	 pZw4JEJb3ielXIC5gT+5r+1A7JBnpqrglCgtYh+CZTDqIIyofFSgJrhr+bYYR2LAS2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217395;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aGBmSi0n/TfpPOYOkC09rx248QTeyObZ0CDJvdh+s/I=;
	b=Dv+JWE3vvJJiLpewBIB3UMciX8Ft4af2mCxT1sM286q7JtHa0Bn+kbMeRvt6DcNL+fnL
	 ODaUZXMav+eKXHJSpmV5Ad3pyQa0E7VJuWfZx6QpK+g9b19iSHMzhUf/AOyhjPlKarqFk
	 2XxoO3E7rC1g19E8JJIm6Edurs7Tl+okvWyrWyyDmHsQ9usxmSvKddaM9LfZC2js8EKWY
	 hs1+LQ3LZKHteEh9FkitLo+Y5hcFuVeYthWPRw5trIquOhzeCsYZ6WnHqEKcN8FdVECbE
	 q4Na4wsoQSfYjQ+SnOiCKMN2xMkHfEy9YYjyy/1b0oeIrFRwoZR2ReiYp6bbGLW7BTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXJACoD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73068606A323;
	Wed,  2 Dec 2026 13:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXJACoD6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217394;
	b=QtFHFVilGCBylfN6ORSrL1tvMEAyAKrOEtGz1XINrcVGxl21Mpx7hNuS7ySV97JOyqlZ
	 bW6uZDjMiggsPQi7T3RKYB7b+4T5miYgflFdQsm7OYIyZvpgHnitIh+QtSFfmgBA9ArvB
	 gRAYbkHXCEq0my8G1B8r7WOywy+9nVr/T+ThM1xygK6Y1iDYsVGYwjnI5SA5yhF5wJ12W
	 eDRbFXITkx5hGaRyk1w/59T9DM78ihfjIlUqS7xQClZbVBTASmOSD4MfVHYhlqGviAxUE
	 EkXyFZC41s8wwB49fS7QaBFE+I3ijgAxZF3f6x2dW93Ua5rY490D5W/JfOTjocyM8yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217394;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aGBmSi0n/TfpPOYOkC09rx248QTeyObZ0CDJvdh+s/I=;
	b=CYAaTKeoe9VqfR+BMMENkwiWnZykoJd7uYuVc8H0Tf4fkYBfet4R49oN01B+Sx7qxTfT
	 I4VM8oZaeDgePJ/YjDXtnZrefhqb9DzmSzixKN5OyjJAM3PMRFU/dtH1jzrjinpWOQUis
	 m0Zaf7a2JiC4+M2DnNh2emqdL2Jha4M3tduO2yzsXnIQ0sf+V2geJoaJKM6BfqxF65rJF
	 SK2bg0c22YyZ0NUMeNGorcydrJyypJrPerndOWHozg/2jgqD0tZZ4n2N+TogUIbCIgzmm
	 q4UqpgMifJdGXw5qjGQ9iB+cOXSfopIKEg1BGhHJLD88WeybthP+7L5Yb5SQossT4BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 784C11F00936;
	Wed,  2 Dec 2026 13:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217394;
	bh=aGBmSi0n/TfpPOYOkC09rx248QTeyObZ0CDJvdh+s/I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nXJACoD6r21TVqWTD2BA3wuLpxh5qO6dIaJEsMrRbRHZZ5kbUxJ62XkfNMvjM6a5C
	 WKFFqI3ImwXp957mRLetfRWOIo8upIT/PO0kzXI6MeNjG5Qc+sygoSBwtkEnHSO5Kb
	 V481FFLzvyJVwG78cruYb/62j6ZF5AWywNCXok3Z7KwIVC2rEhB601gfZ4eeJ+7GNd
	 vUHaiNR77Wy9pMq6PPdw3ZBCf+xvAp0fbsCO6PatYY5EkI3vzFjPam4uGI5WUZCZLA
	 bNqxtO95MQPC+msl0zLn6LIMOdAnUipd2HVVGyPrh9YPab9Q9Ua18aFxPznpjmrot3
	 K1XvA8ab9nkkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09E434F404;
	Wed,  2 Dec 2026 13:16:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v2 0/2] i2c: i2c-gpio: Support buses with shared SDA
Date: Wed, 02 Dec 2026 16:15:45 +0300
Message-Id: <20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32NzQqDMBCEX0Vy7pZuCFV76nuIh5isZktRyVr7I
 757o733MvDBzHyLEopMoi7ZoiLNLDz0CfQhUy7YviNgn1jpkz5jCmDtoBt5AAk2kgfxFmzbeMy
 1LV1uVFqOkVp+7a9V/WN5NDdy03a1NQLLNMT3rp1x6/03zAgIRWMQvSkLj+b65M+djhO5oOp1X
 b9Q9zNwyQAAAA==
X-Change-ID: 20261202-i2c-gpio-shared-sda-afbd172a9c74
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217381; l=1121;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=TDlUN5/UgSvdxeJm7FqkwjIkg2T+50oMPH9vwtOKgLU=;
 b=u18WzRAPCOlFmSH5csI5dFuHqNEnSOpHTF+aLOArpA/RqYQsqGqOYEO/q904zNGZKFTZAsHd5
 64rpQzRFWFVCI/eXk8izkcyqCz70UarLKMsRnjK11Pdsnr51oiXpqVq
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

---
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
base-commit: 177501be260dae21d8b095a4ec4c98714a4d9c68
change-id: 20261202-i2c-gpio-shared-sda-afbd172a9c74

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


