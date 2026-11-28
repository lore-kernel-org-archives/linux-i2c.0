Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795880192;
	b=Qf7Wrr4VFKBldIg/rvgwhxQw+XPokVYSk+e/A9+3/X+UOKOAELpNlk1FbIv/s8ia9IRZ
	 jw2aHzfwaih1cBj7355pVC43np2CJzK1qxcoPMULb6WjKFACcsvghUKjJ+PL+1z09LH4u
	 plcnh8hisMUZ54AwQGCHLFphT7LpbAgOZlMqbHoGCsC8GTou2NFyExzRdsDs385QcyGje
	 DCQN2c2movh/gW9ZAQae31e30aVJdNgPvombIPp5yfobS/Xr7WilDKnA1/QejMJDDWqyo
	 Oo2tdpc+ZR9ZqKAI6r+Be0Mme2f6ULcGfNPYomG914Q2+VAd0/INvu7J1dtTy4AmKIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zQZdxi9DK+tVEMG/q2dVpeh483hOU3sYtNkKgyi841g=;
	b=4eBXXahekfWHQT++py4LRN/U0d56uetlqNmNMpDr/0nmZOpF+lxnjgTOp5d0FG/aEZK9
	 yLxShc6zQxSBPcrbLtTzNus9WeHFMJUP5XvdUi9RrXzPytJzrKREmNrGqBQDPtqrs1Mum
	 R8Hb4UiOjqjtCl87G1M/381WY60V97Z1zJdRDNDIkg/5FoGBW8Tiw6H7j0hYdDoC5iAru
	 0dH/nYFjk45S8fKr8DvoS5Wj9RBKA1L0rVtzOqXSTwJqfUgoQLKjM9NQspQfcAoSaqDQJ
	 F6utK9XyBjN6m4l3MkzljlVqslj6/2U3+lR5qCAy3pRwo0Y9RQrbODaLxmqN2nCN74Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/YTXwsL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D444606A31C
	for <linux-i2c@vger.kernel.org>; Sat, 28 Nov 2026 15:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D444606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/YTXwsL
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so11685269a12.2
        for <linux-i2c@vger.kernel.org>; Sat, 28 Nov 2026 07:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795880191; cv=none;
        d=google.com; s=arc-20260327;
        b=SVZxrh9b96aXgfZwuZeZp91YZDG/+XGDgsk+4OVs4GGwSVoGnVbb9ceD6V5qse4SBr
         eDExzsIYvPOw54o7cEaH85CY3ZJqGvfUDO8Bp8G8WYzTDeXWrwOMwilE9WBoJOl9SSLQ
         c9/aGhv+rL1B8wCqotwoY1CtYDCis+51IgSIHbmCZYjQpblyTTq3VbA2Q2Ua7kEkTcWl
         oLDoNA9oHd5dmAmx94T5LG5XdcUH1k/TxRinVPYUFFJ+6qcgl0GkjRxgQWv98L4tvqs7
         4WJNYOderUwq91kOaOjB9wp76wAL2VxUyw74E7/dFh3qtuxjoOJHSarbj3ZZq7FwNzZo
         0pfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zQZdxi9DK+tVEMG/q2dVpeh483hOU3sYtNkKgyi841g=;
        fh=YM+qBoYRk+MMWEe7FB12DFNrVrKruOBFC9V19RWE9U4=;
        b=DpvjDq0XHsbtoMi1fPau0EaDFLQJSYE8uhncaY4jnsFFoQFBqMULctR6NYTEGC78v8
         xGs6khxGXp6zSB2AHAxAM5+dvbnI+PIvr/0xNVuLVpzYyiaSaDfiLNGKR3QILINyZQo/
         wa7c83USW2UUXvTBYtQ9PGX50exj4ukSksVost3iBB5I5DlCFO0IbxLLQR90k8bKPuMU
         Yhs2Cx43ZuhuPuyReB+81L3FburQUpgvkcIaUyCXOhmV+PynXY/rv9fJLergBSy2Uf7r
         6ia6dr8VtDAGzyN+4qqUu/2zMrvaq9IbooIZcVMf/o+honCgpMdA2SepRuirSD9gaBKj
         TPIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880191; x=1796484991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zQZdxi9DK+tVEMG/q2dVpeh483hOU3sYtNkKgyi841g=;
        b=R/YTXwsLZpwlFxafcjSM8SWZpBCQj+2xiPT2W/Fhm4DY3hcydBazDA9U4hfdR8MerL
         2xMrne63sfrRqo+5P32WlBmiwo4AwDG0eZ6xXK6+Iun1RYWCAaMDsH9QF6e2Pe9M3nIi
         Yfom/1oinjn4EkheExZX+GhnZNOknm49H3Vpvg/aGVT0dk9lWcyvWOg6CksIvt0/IDzF
         d6UxYeYS0HU2r0sMIYFTe5JqTyq145d0YLjgcYBHPV3uWYeqmMQTZa0UZBoJE7YJnQkw
         0r6cUPk96iAuGGEJxo6OlYCqbMVZWfW1BRaztSFMebinvdIsGIQ3Xwhzna5uJphmUdnj
         14dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880191; x=1796484991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQZdxi9DK+tVEMG/q2dVpeh483hOU3sYtNkKgyi841g=;
        b=DdoPG+30SubDTRK3zfyp7xZueVn96+IWl/qOO/sVjXeTNGpgsl6+GkYemAi2F7AKFN
         cC3RVvlF63nWpjdASzzk4ATPxzaKEyopOlbVUGnDuEhjhFSCal/5rkISki3I8XdYDgaS
         Ru0irUnIEkSRZpg2cZQZh4T7rAhN12dIIWrbe4H+r+kFJruhohyKC9u0h92WRSoAxfiu
         7iVT+xcH4Rky64qDtzmae/ESlcY2cUwESYWP4ow+14qvQw/4QbuPlMxI+uZKWfDEOO6x
         wRSIeBD8A5QFtfOnSR/nmv84nme+PVaOVmKmbyrWkp+wDXVJOUKU1Xbf8p1noiYY9ttR
         ickQ==
X-Forwarded-Encrypted: i=1; AL+hErE6bCAFoDJEbepwQz37idZ4C/AKrrcuwODrvJJ4YmqXuUe842eiRi8AzZF0KGOadPn4ziajS3h1vgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FGkYd0PcNeGTn1lG4z/8bl4xKPbPpEWLxH8SI79S0AKQzB43R
	C2FLL9Kefwm8l2cJVYZe99afaEP/FshRiGRZRQlPWQLdquxOyOSd/zxUPS3e5abK34ZA5t7PPg7
	3LuSIjUrLAMoXWP/VtUc+DnN5W9JgYM8FWSw0R6I=
X-Gm-Gg: AZFdTZdlfZLCzRFz9H5F4/xa8f/CzQQSj/VvZhSnr5+af0TqrqiJawcjzThaTu9lYs8
	FIAkH2ibyjm+U4nkaAnN5i3f9I2Xz5e1gXnGup/igYfqAHVEke6/RUCFupiX8ns8KlDtVQy6UEK
	FphbkhDw+kVCbSv0V1U5zx1TzwVYo8aZUItLwIcbuNYZXlwKnqHKpD0pY+IAKkuBl0lyqzh1e79
	/ep+bIZYCH4T82q1csEWUNJk/g0/65YuKyHSlgjCUXLK5kLxZYYsxfKmANTrKDNdPIAv2FBtKmz
	qmkuyB2vnp1WcyswDgBRqrnHuMd0R10Yr2CfnjvuBfFBGUqpucS7DvlVOcXtoSbU8EGfV09gU3/
	iY114b5J6kN98CwZ/rKOMsYevz4mZMTY5C49n/W3naUvVZnjeyKnVXFZ3kvic0DHVTPt89H6kVX
	A9FMCxxB0vSAYJZw==
X-Received: by 2002:a05:6402:e06:b0:6b5:4f5c:cb2 with SMTP id
 4fb4d7f45d1cf-6ba37ec320fmr20049951a12.34.1795880190658; Sat, 28 Nov 2026
 07:36:30 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-i2c-diolan-u2c-unaligned-v2-1-c6028a74f24f@gmail.com> <8f387d77-447f-433f-87b6-69bd049e588a@roeck-us.net>
In-Reply-To: <8f387d77-447f-433f-87b6-69bd049e588a@roeck-us.net>
From: Felix Huang <akafelixab@gmail.com>
Date: Sat, 28 Nov 2026 10:37:39 -0500
X-Gm-Features: Aa3M54oOudykiHtE2e-fO8ghv-rAtQSK__-rL9nB8IGcYG6cOJa4kc1j8T_j6Eg
Message-ID: <CAHqDnwufiqo7ed+BB5nMhKyY2-K=4kEqWfY4d3-FxvTStF3_pQ@mail.gmail.com>
Subject: Re: [PATCH v2] i2c: diolan-u2c: Use get_unaligned_le32() to read
 serial number
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for taking a closer look and for the explanation.

You are right, I misunderstood the cause of the sparse warning.

I will send a v3 that keeps the serial variable, removes the
get_unaligned_le32() change, and casts the buffer to __le32 before
passing it to le32_to_cpu(), as you suggested.

Sorry for the confusion.

Best regards,
Felix

On Sat, Nov 28, 2026 at 5:01=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 11/27/26 23:06, Felix Huang via B4 Relay wrote:
> > From: Felix Huang <akafelixab@gmail.com>
> >
> > Sparse reports:
> >
> >    drivers/i2c/busses/i2c-diolan-u2c.c:290:26: warning:
> >    cast to restricted __le32
> >
> > Replace the explicit cast and le32_to_cpu() conversion with
> > get_unaligned_le32(). This preserves the existing conversion semantics
> > and silences the sparse warning.
> >
> I had a closer look.
>
> This is pure nonsense, sorry. The real difference is that the parameter
> of get_unaligned_le32() is unrestricted, so sparse doesn't blow up on it.
> This is not an argument for using an unaligned access function.
>
> The problem is the use of the "*(u32 *)" type cast. The parameter of
> le32_to_cpu() is restricted and must be __le32, so sparse complains.
> Try replacing "u32" with "__le32" instead, and leave the 'serial'
> variable alone.
>
> Guenter
>
> > Signed-off-by: Felix Huang <akafelixab@gmail.com>
> > ---
> > Changes in v2:
> > - Reword the commit message to accurately describe the motivation.
> > - Do not claim that the existing access may be unaligned; the
> >    serial-number buffer is naturally aligned.
> > - Focus on fixing the sparse "cast to restricted __le32" warning.
> > - Link to v1: https://patch.msgid.link/20261127-i2c-diolan-u2c-unaligne=
d-v1-1-0c3621b7690d@gmail.com
> >
> > To: Guenter Roeck <linux@roeck-us.net>
> > To: Andi Shyti <andi.shyti@kernel.org>
> > Cc: linux-i2c@vger.kernel.org
> > ---
> >   drivers/i2c/busses/i2c-diolan-u2c.c | 6 +++---
> >   1 file changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-diolan-u2c.c b/drivers/i2c/busses/i=
2c-diolan-u2c.c
> > index d502f6e47..24db6d26c 100644
> > --- a/drivers/i2c/busses/i2c-diolan-u2c.c
> > +++ b/drivers/i2c/busses/i2c-diolan-u2c.c
> > @@ -16,6 +16,7 @@
> >   #include <linux/slab.h>
> >   #include <linux/usb.h>
> >   #include <linux/i2c.h>
> > +#include <linux/unaligned.h>
> >
> >   #define DRIVER_NAME         "i2c-diolan-u2c"
> >
> > @@ -283,13 +284,12 @@ static void diolan_fw_version(struct i2c_diolan_u=
2c *dev)
> >   static void diolan_get_serial(struct i2c_diolan_u2c *dev)
> >   {
> >       int ret;
> > -     u32 serial;
> >
> >       ret =3D diolan_usb_cmd(dev, CMD_GET_SERIAL, true);
> >       if (ret >=3D 4) {
> > -             serial =3D le32_to_cpu(*(u32 *)dev->ibuffer);
> >               dev_info(&dev->interface->dev,
> > -                      "Diolan U2C serial number %u\n", serial);
> > +                      "Diolan U2C serial number %u\n",
> > +                      get_unaligned_le32(dev->ibuffer));
> >       }
> >   }
> >
> >
> > ---
> > base-commit: f4585067150b85e33f60876149a6e742928da75e
> > change-id: 20261127-i2c-diolan-u2c-unaligned-2599ede88a92
> >
> > Best regards,
> > --
> > Felix Huang <akafelixab@gmail.com>
>
