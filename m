Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217391;
	b=2WignzmpyZFBmm5NiLgQqyBZDxO0lXR6kUYvpYJAuAfZl/8Zx0sT21LOKcgZ/EXsqyqo
	 I7OBcjzvcOa5Obj35WeWJSt/mf7xIkdilBUyf5jUwcsMYu/CB2iIRhn1f4lmaaXUFgMp1
	 ViHcLw/vINaR/+7+9/lejS3vDoWT37VH1D7WBy9XYTwAqjFN+p/pJySctRJpDAKbro7rn
	 gsD/aWHTwxH9BnxUZxnoNNiy8qzMLD9s/h7O2Bt1I6gtLFaJVBa0hEROmN8hdZgvvjYJL
	 uK3VSdOKaOObmvgYWGbHH1mu2WlW3BubST5jhdVuoVta7fvLQfCWN6GxqIX9gpGzo/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217391;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CYlR089b/thkBKTef/Ghw0ZlYpBUVc0ZSlkybvQczAQ=;
	b=mtYR5hZI1tVcfsc4j+IhjnY3SZUjoH9yxuyRD9us74bwJ+b5V5uhvHueTWF8Sa9QinVd
	 IdXIMPRqNqo5tugWgGGpTbTHl3OgFGM/xtJjHXBNCsSK5plDctP0uO5kgWU1eO8iZv7Su
	 Dyxt2TIhjD0nyW/4Q2eY/Kse7AcdWx4WMVGvjsRGL/RsqV+eflVg+tWr7fAINZmfkC8M1
	 /3bxeHHyIVbDVHkAJxysa6LSa3p8lu/BI/5nlJPGfDmYMoSEaS/mFV1gX/1u3bvQmhhHb
	 uutt/1Q+SjkyxUb1g+7uoBm5m4b4cPndolgXx3mdP7V/nKLOb3/WfiowrPNo1587FtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3+LmEl+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2D1606A31A;
	Wed,  2 Dec 2026 13:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3+LmEl+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217390;
	b=oPiok+//PplawAqkpZL6MtS+qkJxVQI/w0patrGE1NDlD5sFSi0fs2B6yTjJ4w/vcRHV
	 tFlHNp7w9tRbHgrs8vVsS7Jo2ZQCkIlp3OjMlD9DdWMqVELJ+bCK7pmNJehW0yHanca8G
	 IHevjhDhW59S6wmk9AvnzGshrk2GkLuxuo3FK9Ii3GeagJqyOjurI41mmqhXzRGmHel30
	 c1RX8fpIPXVsaDYbyYr9U9hF/5o3BDX9bL6YpcevYfm0m/OA21XrEzgRla1daJC5pLgd7
	 Hw63nECCfxYIHjqBWCZ19rrwQxiyYkuXuXXXBhTxTyCoeyFvB2/OhXIkrfqySDjlE0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217390;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CYlR089b/thkBKTef/Ghw0ZlYpBUVc0ZSlkybvQczAQ=;
	b=IwB99meDXyzXo9rbyguNiNgqluDQpR7imhlV89Vp6Kq9XUzaQSmWT5ZUa/Q+XbVD1ei+
	 LHWbI1OXxiSYCt1Uzcq0njeKoMsW5WX+loFqx0ceBSfqh9ami1zDD1nX43x66TwkIA8WD
	 cgymmuQS30Y3X0Uj6IBuJIU3QO8FRbeMinUKEfwWNPY5awa6zvM9QjoZuoowpYns2izi+
	 f3VP0ZTnwUHLvK8pIVheCfay+LV8lfkVaI4Ibd4/jOVQs4FWw/xeI/+fnzMiQan4ohjme
	 30DIrxz5fjT95g1BqKwMzQELxC7ATwumNmGMCMVzDah/lFkZnQABmSVE7iCKn8iB+/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2BA81F0092A;
	Wed,  2 Dec 2026 13:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217390;
	bh=CYlR089b/thkBKTef/Ghw0ZlYpBUVc0ZSlkybvQczAQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O3+LmEl+zp6+7qAR0QS4+j17sljIb8QFPPrbWsqIUQNRzYFBRyepO6r4gvTrJ43xG
	 yw06N2q//6+AzwWxlsVbxO7WA7Qcn4rfHZ8HFjRaMbsWAdUWHFI9IJakELNCm+iDRC
	 ApVu0my3al4vUcZCGjLF9S9dSzHWeb9qJOSDTSnZny0A5I5yTX5iEb/zEilH1JNYMD
	 48TYZJ6isx+U2GuyKO1+XNb1KeBoX2zHm01x+bZB06p8VMooliwj1ffkiyusmGGZpm
	 McUyACB0im+QmqAjXASBMHpxfpSiDVmTnZN2UF2TB7aLzfDG9YxIsvAI6elGhOf0Fi
	 IhieBSGqrC/zA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4571F4F410;
	Wed,  2 Dec 2026 13:16:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Wed, 02 Dec 2026 16:15:46 +0300
Subject: [PATCH v2 1/2] i2c: i2c-gpio: Release a shared SCL before it can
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
Message-Id: <20261202-i2c-gpio-shared-sda-v2-1-7b6afaa5ab2a@wizle.tech>
References: <20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech>
In-Reply-To: <20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech>
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217382; l=1175;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=DEPfYrT6kCzNvfn5BFMXGLLvnOxoaN8cTb522V2iaEs=;
 b=4/u//tPuR3oGZqcXND5+PZNOGbWl5cCe9KU7yUjieMH4aiebAnQNuTacTDkdW5QL9gINOsIgd
 v7yuNav3OxRBQedenDYCZxkiM0pP+xXt7VacSzHhJ3wE1Yw9BO3JJ8A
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
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/i2c/busses/i2c-gpio.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-gpio.c b/drivers/i2c/busses/i2c-gpio.c
index 56d6847cbf6d..552fcbb1eaed 100644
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
Git-157)


