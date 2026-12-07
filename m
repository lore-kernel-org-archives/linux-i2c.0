Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650680;
	b=K9aGi44WdMnA4eWKChDknC/1TZ0YqaVlfaRt21t9wmcxdB6/8FJPyZWM81xOGk6we08j
	 oWpwSrErW11HOk7aaZLGc9pqgE3WU9hgKynEALMA2zWe0ixldwXXqEmo7BiJVzowu2I9i
	 2SnytIprNSUO+MDmjmidzEjN8RR9V8mxCum/MJvRYO1ErVkBcCCemri45+TMwrSiSkccn
	 1AacRxyniy2ZpIbru6jYbkHW7qZaBRw9vmW8IGq1Zg7QkNMAUT1/mZ8NIvYHkAiL6y/k1
	 kuPgHOtNdfNYjZ5h+6JzEBLJvWlmqG+07aePBXNC4GJ0G39tuz1HjhOPGmUJOMOYCsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
	b=DyuPE/W5DWTXVePYZwJ1LTBCXbu8383ze47x3iFJLpj2uR2bb6ZQAph/A5CU/7XKFGxQ
	 iKuz4DDaC5JSoq/EYEjk6e24HQnwscnsuPjn1x8FeYUPpB+2Y5lObZfjfir0P+oqquK/C
	 jOgSzJp38c1qGzE5Zev+07zX8ttLzPPG5uhsZrFf5ceSq5REZcR1Ruwp0s/a3ekp+9MWX
	 EmGfeQultTIhB2F8GPaiTBYlO/veUldzPUhBF6GzSsLXcR1xYpEM6OjUs8RidPxR92o9P
	 WWzYsiguQXV+z23aoOvpECdrv/YSkq++2W0naO98dYqdQWiN5kxVYx8CyWeWG/tztUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gScJJcV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E96606A321
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 13:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gScJJcV6
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so4101329a12.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 05:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650678; cv=none;
        d=google.com; s=arc-20260327;
        b=jQyHPMl5cOUpeqUqanzPy3kGSZTJvDqW3W1r705Jhz+iZjG6j+oA0nGXZOCjXEERyt
         b1zzXs+8bo6pmiPB2aEXPjtRsvL7qFFZICBg5I82uLw+13HhthhtoW8MoFZIiuWPsM7I
         bdg6Jm7KqQN58cGLFxW0dqA0OistGf1ZU2MAeEVUri2H3SIvvbjNNZe7mGoYzi27cSHd
         1fopyi3RUgF9C96WIB7gxEVEBC3GO+zi68apAhtZ96F5kwLbAJ+IOTElyOBNHvfsnFi5
         9FfrsLCICoFrQun8E7YiauChlKZT9F7nNnEZfnI0bfPlTal69a7Wkfjte2NdmOyvqI2H
         6fzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        fh=AViIRxX2IRc+xqTIeM80AgrfPnuQ21kisBz1a7TeKeE=;
        b=IurS+sfKdhYgjCyXaVUO6Lr+oZ0Bxfn7RkbnreWA4UcpDSswO5ytr05muRDbccIwIW
         P1U0JIrfxzDYXkQgXWTwU3HatsV+OhNDR7+FKtx7NCrCy8X0YjeeRCfapMFlyg7U+a++
         Cjpqz1GqXv9YryAOnOVk0m6dFvei7uZ6TZNCULaTWEkLqCoxABi+Et4oTkzt0rglsr33
         uR0vA4ZPjGwo9ptNci/MK6pNEl/GXgI0Y1g2Ah3sFQvfkRSwWt+sn6OuAbS3Fk1Yh0zo
         zvKlfVZkcXWvQd/8x/iHQwNt+z+moHwn2/dZtpDxneT+Z5lFHnTjFmnUFKpbyi5Yb2My
         4yKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650678; x=1797255478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        b=gScJJcV6uao5rvqZIoKjc8Gu6gDbCx637BiivTOLDNq2T2RwEGiLCjEfmbEUiSqSXR
         qUGr6UsyIna9fQ55DYianho7Ju5nE5CA+Vt4f0CU0fKI3iThVygW14idRlA0v4dGf7KO
         kxY6sNkGPBPmPZg8CSAnvwU+OKmr4Y4wxGMWNgZvIAv0TigUQH5TFdbK8m1eEm6t9xb6
         1Lhh3kmLqPvcuzobLmHu0gpfI40Lnh66LcPdGJpM38He/CpkYUhkq/FJPM9y/zKwgQGa
         yDZ67fR8UhEd6deEd0+k5X9uxNOpauxfzm4BScejTwlv/e8Kj2M1EsC6zG22qt9xM2pF
         Woqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650678; x=1797255478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        b=ySca248oxycxMG7lrTCWFp/Ng6fZ8F2Qgsau7t/7VHcfEYFoCaQ50C/2oy/p/vJuVo
         jTEX4T2fnHX4ZeKoPibXsXiYfC3ZvwEMBfFqDA7wgNdJA34bxHR2rSBZiSRRsKSHqeAs
         Q4xbQ8/TOjDvPdGFza9z2g3k4udAANfPaXbXuqDTtWdtzyWrkb6qOyZyfjYoL/3zYT7Q
         clANvEak+fvkTR75xeV4euTzIENulxak4uZQ/H2xAJ706YBlxlb+vY66uT6q4MuWCDGI
         pf1o9DbWqql7P8F/42//7FTHZSR3cB3AwT3qdx9mVqnILE9xvuqhhA7z0Pg23n/AZyJz
         x3+w==
X-Forwarded-Encrypted: i=1; AL+hErFQzLhr1yVc3Fha4LLh0svTa5z45NyhB7l1HQa3MPyyzA33fJR+9lLfxq256Kc6+r6A3zyMJyqmhtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmpFf8ZAVr1lrHLkWVhH11Q1Cg0tMSDhy1WTSH5n6QsYqhpJrL
	3R44zhYLVHf1G0CPcZSGj8co5wNwtbK62ovjc43D63uXsnnofxU7z5uXkn+bNAbPEiudzFpYQL8
	z0gQ01f9TNOHUFW/KYASXQLzjZefxtH8=
X-Gm-Gg: AZFdTZcczZlD6ezQ8jDPqSZtxSqODrUneDWseutYaUzq11py+5z6+mXC6IzcEk+czSa
	cXYmEm+19G+P7VWKa3rK7TXpg6dAhHq05bdR6C0z5kbnl39F/kHm8j0D5hIZ/0d64DEBtasbpdP
	00khC4LI3t7fBhMn2zS08C9hv/yftXDJ+qheTYZV9ahQ+GN0zTpNtRrTieNAE7Ax+XDU8oOZ1Zb
	iG7H+s4lwYN8QI7kJc5yMCUTo0X2a5SjcwKKuLQK0VEgP3Qc4On6Q48v17bm47R9IwOS2L+4QCp
	S0pQkT/y1xraddEOZREDC5ZeiqTMf2a599WKJwg6fHoPTDFZH1fPcrcooIzKHOpUrbJitRQoCoP
	JxNm2351qwY3Q7/nj1bmDT6Gid2PTTQOU8fhDyK4aPefzVjGhNztTgDgLQ17EmazlgxwCshQelm
	m6HYnq/62MAX27PjM5vtbAfPpb010vmrryNsWoInKB4is8dqMjhfzNU3hyNI6yCKu+qOpsNIJnJ
	7Q+DPcc+w/aqpwyXFgQ
X-Received: by 2002:a05:6402:1f13:b0:6ba:37ab:bbea with SMTP id
 4fb4d7f45d1cf-6bcc1f2a622mr5758666a12.18.1796650678119; Mon, 07 Dec 2026
 05:37:58 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com> <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
In-Reply-To: <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 7 Dec 2026 13:37:32 +0000
X-Gm-Features: Aa3M54oGr9iYH4UCX6S-xyNNTDPvfU5ji5LIH7wumbgJnds744MCX3HR7NyYjb0
Message-ID: <CA+V-a8vKxfXZKF7SZJJNjQss9mEYzErsMw14taVHFCxFa9kKcw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] i2c: riic: Fix the bus busy poll timeout units
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org, 
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org, 
	andriy.shevchenko@intel.com, geert+renesas@glider.be, 
	fabrizio.castro.jz@renesas.com, linux-renesas-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:20=E2=80=AFPM Ramesh Shanmugasundaram
<ramesh.shanmugasundaram.vt@renesas.com> wrote:
>
> The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
> expects microseconds. At HZ=3D250, the default one-second timeout is
> interpreted as 250 microseconds. If another master is using the bus, or
> a slave is still holding SDA low and is about to release it, the driver
> gives up waiting too early and starts a bus recovery it does not need.
>
> Convert the adapter timeout to microseconds before polling BBSY. With
> the default timeout, the poll can now wait up to one second before
> attempting recovery, including when the bus is genuinely stuck.
>
> As the poll can now run for up to one second, raise the poll interval
> from 10 to 100 microseconds, as i2c-rzv2m does. The flag is checked
> before the first sleep, so a free bus sees no extra delay.
>
> Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus av=
ailability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>
> ---
>  drivers/i2c/busses/i2c-riic.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.=
c
> index 26b9d608fa28..aa5092d10ac1 100644
> --- a/drivers/i2c/busses/i2c-riic.c
> +++ b/drivers/i2c/busses/i2c-riic.c
> @@ -42,6 +42,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
> +#include <linux/jiffies.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> @@ -153,8 +154,9 @@ static int riic_bus_barrier(struct riic_dev *riic)
>          * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
>          * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
>          */
> -       ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2], val,
> -                                !(val & ICCR2_BBSY), 10, riic->adapter.t=
imeout);
> +       ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2],
> +                                val, !(val & ICCR2_BBSY),
> +                                100, jiffies_to_usecs(riic->adapter.time=
out));
>         if (ret)
>                 return i2c_recover_bus(&riic->adapter);
>
> --
> 2.53.0
>
>
