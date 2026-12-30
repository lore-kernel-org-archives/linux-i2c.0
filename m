Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798658036;
	b=ILvUgypDypFVNOtwa1jzHRXtIjaXQo5otSh/CwutY80/Z1gvkzhWXyjIkr98FiOu3ArT
	 P9V7U/1qLAf6BibClFhMcCByCw3qV52YCitdrtsHz2n4SG5dzJkQdJk9GkCidIS1kpp2G
	 YMtluAIAKZAOR04r+uZOXwKJomv7HV1ELDG2bHrs79SpYMEyCn1OkolGDZBy+Hw+uyPI+
	 0cEEuzTRVKhWs0BXLpX0bZvQ/TvNycpVWWpttGnh9lSHe0MwSBDrKU94QdG1R1lYkcNlR
	 1MdmYkHc3b1udPp8j6V15UmFrkpylSZg6XE3K4ZQxN+6WAKHr3kEx7tI3imE1RJL0Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658036;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1+whtBBz407KRKvPHtHm8Jh5Ezlp9hlEjeDqelDHGkg=;
	b=d79+zFgnjCCMTEIswxVIrRCLuOVdlqI9SPIcGbSqDgJQP0Wle5M8w2g7PyFTOqhnkipv
	 YLPKNPFOE/Zh/pbyxp6XWeTrcyrm6XYLWDYCeMgINH5DljNFAfkqqW6Flpx6a84zm3RpK
	 jTr+UdPjpCQ5outBKkLRPLcjxg4bkIEZ+S4qsVLxBiB5KHc1iS7ndFxKBByGcaW5mUb6z
	 7DNI7KD9nCTu1jjsUJ34GIi9/xQ+oZa88oJcF1E9fKZEEw0u9z8WFbQlg2ta2GfIpxGS1
	 iOhPha1HTCBH6d6mzNIGNMCNW19sRfMfGvn+8aTNyRYlllvWoMJjgZES2ladnt+tSLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hisEaOAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094EE606A686;
	Wed, 30 Dec 2026 19:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hisEaOAk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798658035;
	b=OpAebZ9vmwwg3i+9o9JBBvhBcx6pnmOmArlfCZSwEQbX+8dFPxXjiyPh+AVEr68sI+Nj
	 Jdn9jWf36Oq9Ux9/eFEBE9J3R9JhioEinskG9jUDXuzbFKZ6iuwECUAEjrDo4RCup9o++
	 RdIY8MqoVXPubKC0epp+zCXoJlRiI1c61g6Pw6IeTtwzCYgkQd4m5JsAJ6irVGIu5yB3f
	 uf1Df8uP8UhjKpE4JE8XCgBv51OTmsxphMHAtNv4baAZelK82f2qQTkmdqzUGO9ACvKr2
	 EuNU5tdYXnv1x8VlJegrJdgMZ3UWoQNwlN/GBGneO9TM/hHBH/0fmRL7nAnx9SCmr+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658035;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1+whtBBz407KRKvPHtHm8Jh5Ezlp9hlEjeDqelDHGkg=;
	b=z6Sk3X8ZC3CtqvCE35aUe8PQ4TplNqjxCStVOw2nWQ50NiUPtY5XJmJ52fxnclhAPKnM
	 xKCGz0Yjq4fdkq2HhL1a27TTBWStrvLfe6iBZyk22ORgTFyh0qiZKwjOAjDieddaoECfw
	 Z6hVmnYLv+tmCGashhH97sikKLTFi2g7ZUqgMTMBIrnLKhDCNfeDCA20m1WFHeg7WEfc6
	 eOrSHvcsZcyFqK9O4+alnG6MsbofduLFljvW69ym/U6YMtKmammNZXFKWPgzq+o4tato3
	 HAO2ZWE6dIEXsgCRuIztsa/pQGYDSvvLsrf4AKeXA1Pgh9ucjPwIKrl0dioQki/qb2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 391F21F000DB;
	Wed, 30 Dec 2026 19:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658035;
	bh=1+whtBBz407KRKvPHtHm8Jh5Ezlp9hlEjeDqelDHGkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hisEaOAkRYJLlt8w7guaw/Pnh0ux9yUaN+7HomrHX3aMJexVNLbeiEMxsW8DJiwzO
	 ttsVt2IIsEeDLUT5AM+Fo5oepQp0cwNGGQeGlSotk7C+PGXumDj7HQoB+MvEaFCfYv
	 QkMSCRqqBzQf5PcyJ4TxUpAKO4VWJGQBcJ5DF3CBrs5W8lG7v8ZmbajD43KSBemWj5
	 15gVNsdS0hg6KpWcWEeu34f3JEdcEihbr8RJxBLH0Zcmqcd7L4aZC8OvR1kv4eieUJ
	 Ck+5ZzTrptFcEoE++92dLHXBtRzdngjp01dMpVxXcqyyb+hWKBm5As59p2My3tEdDc
	 jvwJzC+hR1/IQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA08158C25;
	Wed, 30 Dec 2026 19:13:54 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Wed, 30 Dec 2026 18:43:35 +0000
Subject: [PATCH v3 1/2] i2c: i2c-gpio: Release a shared SCL before it can
 be requested again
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
Message-Id: <20261230-i2c-gpio-shared-sda-v3-1-daf6f996f2c5@wizle.tech>
References: <20261230-i2c-gpio-shared-sda-v3-0-daf6f996f2c5@wizle.tech>
In-Reply-To: <20261230-i2c-gpio-shared-sda-v3-0-daf6f996f2c5@wizle.tech>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Andi Shyti <andi.shyti@kernel.org>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798658032; l=1209;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=YDrfJtSZ5jXN2Hduajbf89RM5rZ2zX2DooFPqbKcrmE=;
 b=lvsA/ARZ/wRZDHhpRYNCY1oSyB8PtTMY67W+rsEgQWigWnyjitaJFTLYOfAQvnho0kBXIoS2f
 mGdsIbqdZUBBNznWpRiZkiFn4eK1UK+dlyI2nr1tocC5/zlKCHQy16Y
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Releasing the last reference to a shared SCL removes it from the list
and drops the list lock before it releases the GPIO. An adapter sharing
the pin that probes in between finds no entry and requests the GPIO,
which is still held, so its probe fails with -EBUSY instead of deferring.

Release the GPIO while the list lock is still held.

Fixes: 645c3d7d07fa ("i2c: i2c-gpio: Enhance driver for buses with shared SCL")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/i2c/busses/i2c-gpio.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-gpio.c b/drivers/i2c/busses/i2c-gpio.c
index 9eb8865fc1d5..6cdc5fda1685 100644
--- a/drivers/i2c/busses/i2c-gpio.c
+++ b/drivers/i2c/busses/i2c-gpio.c
@@ -512,8 +512,9 @@ static void i2c_gpio_cleanup_scl(struct i2c_gpio_scl_data *scl)
 		return;
 
 	list_del(&scl->list);
-	mutex_unlock(&i2c_gpio_scl_list_lock);
+	/* An adapter that finds no entry requests the pin, so it must be free by then */
 	gpiod_put(scl->gpio);
+	mutex_unlock(&i2c_gpio_scl_list_lock);
 	i2c_gpio_free_scl(scl);
 }
 

-- 
2.47.3


