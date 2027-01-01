Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790280;
	b=vzVHMv89KEi5fmHJTfCLsto4tTlU2lySKVH6wrp4Qxvr4aYRj5CMhQ6Ar161mQHxqbN8
	 y5w3HoKehFhe0N/e1mRGYWMqzbBGcyPGB0GEaE9pgAWUyPtio9Jg5XLAZApLhsOYaJ8ZJ
	 ouwNo3R2jQt8s6VNdfxFFHoj6+QpYSkELsY5gVt2iHNB4xRv+TOqpC7gQBStltnBK7XJW
	 KYxHOvVJVNVGhsX9ZoK3zld20oU6R0RHtlSxdRw5ybnByUywc4fr38MefPBJhoxrg0pSN
	 SnxuldZaSfUFdOky2sKcfLlJ21vaulI/28avAIgYhkS9pf8VwsqfQQrmGQwvAmO17/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
	b=GyfJobHj4C2j8d39zTcX/rqAdAxciGZX3x82HNDt6FsFxYu56npnBfcOV6uBZyzx15mC
	 MUr814+QuH0o1r3ivZIv84pdzdSE7tv6Gt9IoZjCn1vQCuz/T6w2HSgCebTuG9FPR+q1B
	 li2aVDEQG40dnBuuapBQseobpXwm4XIDk452ULYMgV2nFhlVv9/zGao6JhgrZ4OxVJiLX
	 1JtEIgF9+CgXoKSku0dR14LW0sM0I7y9CN0Nc+woNR1MHZiotZ8iZ8yVz0avsKRlusAjc
	 p28pegIXYk3Z/9g0XW/OHTt7WZw+3OEJ4xXLe7p2n8G03/L1LWKYMOSVNEhYIW/Yu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3H7VUI0;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAE4606A31F
	for <linux-i2c@vger.kernel.org>; Fri,  1 Jan 2027 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3H7VUI0
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so59838051fa.0
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 23:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790278; x=1799395078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=s3H7VUI06rMO1SdRjv4hYm9SpA6csoX9CRnY3Uokjb0MeaJOVllcmYkp6HMJLHXsM8
         BDzr204PMBiikUYzRhQ+38jvoCAT3osu6FDohKG9NQUa1+iBWOFvRXD7+h2O7PVKRpLc
         X4jlXinWRElS5TWMbkUITfm99Q0rJ5QsYnHnrfMe+miQlM5Yqax0vuJ9GAtM6qEYr9Rr
         D1siL4/AguOshKXd8B+PGDO32pHk2JTd+sYmzc3HfSWIqkEbEmWJ7sBQSwORM0La9ZL2
         oo+S5xY229LTN7KHDFlGUHxNexDRN5BObNWrQsn1UpnVS6c3vaCV3HB/fRA13bNfJwMC
         09Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790278; x=1799395078;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=wM4R6YKw4bADCu/KlyCTPz9LsYCthbv3Lt/CmF7pyiTRDt/Pzau9ukY8IzVoZB3w7Y
         HcQnjOlxTuAGqMF8bNbcgAAQ5HKlDrlnrmNdSsasQcGxRWh3BYo3KPcHl9Z8Qh6zix7Q
         4g4QE9Okpkc6BcO8O9IbqgqlzjPdpdwVlfKvAC1hNT+9MlmgCqgrnoDMWiWWbMtrY4c+
         SzWw4UMnaMXQdJHv4C/uOHN9Ejc+zrir/3rx1z2ZhdklO9iy2FZlbnX+7ynVzw7LyKVd
         jD/3bDJ6wVy1hC34rXpsN22GlGvtoo7WpgzHEtt65I9gQF276BwjNh4ClNxeaBnIAPhy
         0WaQ==
X-Forwarded-Encrypted: i=1; AL+hErEQslWy4/4PbxqblHOUhExFUvkc/ZJDrn1Lsm/E+zSu3YmcP4T7v3OeIOeyVPuSdsKBuf63kxzX4dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uES+aN12agsCe7nSt0KtlrRi1NOEDaLD6i6+Cm7Dw6IOiZPlG+7
	d702MQb8J78pgIumxGqb0+FRKOoFDXLUh+wHxY8tmemDizIhMs857/Ey
X-Gm-Gg: AZFdTZej6ySpfxyHtu/CAXfNVoKm1XyijjnMLZxOMwTHOk3zZnu0lwMaeQSvwS+gzwv
	QYso4Ktg3IgUSxpzHpKJ7caETqJVfPpmRfvaA+m9QhiNhzwmJW0Nd6+wo4tt93UkhXesoPUdkqH
	mxpP4a+mHtCYgzHyI3AMizjKykzekZ0yKAcmoyu0xPS0UPzX5Jajaf9vR9Djktts9CzvVv+Nhpy
	/YKZ3WWcQVKvQ/yJWC20+ZFckPGjjfuP5/Y9hC19TS/ybzHa1DEbhAy14uw9dhVg5bd/ibKwkCX
	0J/QGkWW8WCOf57ROe4qMMDbSfKLet+NT2P8Cude2/+wFCfRwV6Ao4J7k64zJcMtPJg8/qUfvBW
	bVTlyEaliQcuAEePYUT9z0xyLPhTx5iy5BMF0yKtjnIK7/Dm93eE9JG8B1/EXiZC9Uy6qdqbbth
	LFgpHkBKyP8LGC1sKpmYQox8tPzCUy+r08tOp6kiyg1/kWGPa7Hb2vfNP305xVxqI5M6j7c21b2
	JpxoAjeGr+pz/Ogu02sMJ/WjV0RopfeZ4GjTTJpyuNdTjprs7VzPUyQzJhCRLHFZFUJKii1ubAU
	0FxrQdQ1ng5GhGXWW687zWvferWmf1rzV/GL6asx4aaO+QjNbUQ=
X-Received: by 2002:a05:6512:3f0e:b0:5c0:c5e:3d7 with SMTP id 2adb3069b0e04-5c74e414151mr2622009e87.52.1798790278054;
        Thu, 31 Dec 2026 23:57:58 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:57 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] i2c: sun6i-p2wi: unregister clients before asserting reset
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.198-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the A31 Hummingbird, the P2WI bus carries an AXP221 whose ADC child
writes PMIC registers during removal. p2wi_remove() currently asserts
controller reset before i2c_del_adapter() unregisters that child. Its
final transfer can then fail to complete, leaving the wait blocked.

Unregister the adapter and its clients before asserting reset.

AI helped review and draft the changes. QEMU/KUnit checked the order
with synthetic reset and bus responses, not A31 timing.

Fixes: 3e833490fae5 ("i2c: sunxi: add P2WI (Push/Pull 2 Wire Interface) controller support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 sunxi_defconfig object and A31 Hummingbird DTB;
QEMU/KUnit I2C-core teardown with synthetic reset/SMBus responses. No
A31 board test.

diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..10f7a83cab48 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -296,8 +296,8 @@ static void p2wi_remove(struct platform_device *dev)
 {
 	struct p2wi *p2wi = platform_get_drvdata(dev);
 
-	reset_control_assert(p2wi->rstc);
 	i2c_del_adapter(&p2wi->adapter);
+	reset_control_assert(p2wi->rstc);
 }
 
 static struct platform_driver p2wi_driver = {

