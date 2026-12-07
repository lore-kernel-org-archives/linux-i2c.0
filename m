Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650745;
	b=LXMUC2dqfC/6R8kAkHaM1qD7d4yggJHODVcCk9Q43jVkhaQSofyiNMn9v+U2vkKBVyjz
	 8+/WzusGWUWwdWGwVkHFJX/nX+11R1lfcqiV9QyLi+Y+mOq6xq9c7Aerz1BKMz8olgvUs
	 By25x3SQN5QiJG8StoCUbitFnq6IVHG9fYXjKvwsiCeiPeL0eCuHHa4VYyJ/vnljcNhU7
	 IR9H8cmjAmhJTWvp7e2K0TD4xhx32RPdgM85doQjE65DDsWhwZoZLfQVGJBlPCj+xLJHS
	 o50HguXGRAVlpo1EwrJ9Nf7pChe8ErtbvBa8E46OFhiob57W6Odh+XGxN7YBC+rCzOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
	b=iX1JvYzK8vBbSo9S8J0QOymo7FyZejddKELC/43y/jktf6kGnqc6J0EaGJxunFQj+sKE
	 JpQORM9CVwb1PuX/FK80tndPJ1wmsTEkJH2bYDcSzFbOfO2uHaNOONS4CS5vdLE9lnNep
	 pEch3+sA+QTiCid/JJCixHq4e8UFoxa7x4sjNg1CIUnBtI/1QdCiyk6fnAaaywuqkaSUY
	 nksU1Y4Ch3jX9I4L+b/YYB0HgZ6v2pfzJmzQbR36bWsju+CcYO+KJUyqHuI167zTjZbJU
	 gX/Bi1wOQGmX1Va6Ft6KSb3iOkbgFDaY7vjOhVPURALM0wNk25mCUHhUjhes+P8LiTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vvk/Xjs7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEA5606A68B
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 13:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEA5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvk/Xjs7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2801395f8f.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 05:38:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650738; cv=none;
        d=google.com; s=arc-20260327;
        b=OqMQw0P1iRspByVUxYXOiY7/ZjoNYTFTOLH817mSyjjmkddtLJTV4n1gdI2suvM/5C
         5Iyq/tT97gMNcKYbcSPV/pLq8Xg+USAhYn4E8ARZYhEgmpJ3SK/icYb1jgE5prrpJMyE
         tTbcW5GuIvM4soSxTqfv6hI+JGeElUZ6p9RQQCKpYHlDD0RsEvrN3SA2gzPNXdMQdn8S
         gE5dZneTuXHIVz6AYSpWxJsG4lkw8A3QlKMHTDugB6RYlyB5z49MRc3/iWBIcygu37BF
         sv3wdfAh+veE1osMwnk/QRFns+yhJzERSA+Kw4XV/jjS+OkLIzMU6a6hjSKghMCz7KD6
         DZRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        fh=miZi2FaEoDHw76WhC3cT7cpjq2EcL4x1jSqVwV5wcYc=;
        b=hiFK6fnWIh+ZhpjmdcGpDKfh8a7e06bHrVtibC7FuDT58uBF8/6UBGAkacvXmMr2vH
         s6G0qkcee+mKSooBHdaxBTjDFGSEtVg7TpwUjtaq+Xa7tQcne6JTsRYv26BLqIwGxvyH
         lJatd2/mrT0jr1hmtFHncgj++Wg4wWFl8EWFECaiPi+Zh2NMxWT2ly7rodWLhN44Ywxk
         J7yMSn43XijmkPZCk1jW+HnQnEC1FQzJjx70AE2ydhX4n7g8H8MTI86djy9G+XXC55Ln
         /gDJd4LZBbfgRFLeFfPUiBBs2rkftC7Xmr8Mnz65PU//tfnXME8cUdklW7aptZf26+5X
         JSaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650738; x=1797255538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        b=vvk/Xjs77ldn/VaqlHDbyNvRlJWKXVqe8W+TbW2y9TmeC/zqeGSof8wN7zi58Y5/QC
         y/EDi0Q4AvuqnbK0cic1gG1uL8Aur5gkU4EU0fbz/1i3+W82a4aS5+HdrMtXxg5GmSxV
         IDYDAqoQIxgE1wtGwUXE3Tj3GA3Xn/7Zaa9Og3dV52fkvvNvAgy5shlPvevteP2Jz1Qs
         eT4A/X3sRnCB9lvRAi9Inrp1bJscSTnxpKjC3662pW/PC+oLlkPrthh/9pKE0g+2Vyqg
         9x0Qa4pXZoOZwkdhZgQFr5L7nvrXvKwqh7JOgIihV9m7h+qs+KzKIMma7NZ5IcfJMyEK
         06iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650738; x=1797255538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        b=Tirky1VUsWw90CCuLegMEDTN7TwV9WJB+MBrkLXMmzvUbyvG0Xgv8PAMIgr79vQpym
         tRlUh1HUH1Ts08pUkub74V9mDE5oB8vXZk0Po7/Z1nMaIAiS9aLo6bN7iK1o3Gj+iGc4
         krtQD9fwp3zgg0EZ7FRTi5xQa76SBzPG4IIjUJCEltyVNCkA6oJOKvfyDhRAKOGPt93Z
         NTjUy+YZSuH+gXuk89kCueBtxtc07fWKBOlvRRB2CUYGHXi2yh2ZxX5cpyPSc6WOuDr2
         y+upp7A20j3DdMS/GeSJVTDlDsxkjFk3xzjlZY29xmrwSNAdQi8Al49cGfI/GAoDM1v9
         UzTA==
X-Forwarded-Encrypted: i=1; AL+hErFvcOdJieFstCCuHyrDKfxXrVA7BbvXi7iiuQVtG1UDb4H4UtEaT5id0zBLJ0GlPZ2rAig5MFSJ0XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvE8yoBC3ZUZYfUPxEwPDROXugLFMK38EFYkYxMWOsCE/IEUWs
	NrHTvFuoG7NcJi3n17VJNStAu2Z0oRYNFx1iNaRroZQ4BV+jddIwYGskpJG+ltqmduZJvztZSle
	pMyeNTbEfszn2rH4P5yjTmER7dG8hpmc=
X-Gm-Gg: AZFdTZfFj0S2FuUmcTl5Ncb+4i1i58DeN4SSKvlZ+M36+MrV2CbBaQmczlNIGBZSFqe
	zVG3K0Usg8g8oGXo3IpwSC6d7GOKpdMIlMtQ2gy5y+eQRnlFJi04aHb36NKJVrnQEBNsbGFbHm9
	S5yVnI5/c4mkKrZcUjoNpYXUsOWT0eO7V5ibbg0+WANhUYDjWrJoaxc3LC6/nKhgPNxfZVbofxa
	x9T45hI7DZLwNae5uE9DgaIzxfM2TtAT4rN3s8JAkm+CsDLXbyCm1KGlH49BU4D7A7q6YyvMTmK
	EB02maleQT1UmNCtZoT7YLkm7EXvx214wL/EvFbS6m+XGT2pfFtipS/ffzYDMWEKCcl8ugNshLE
	5CgVrgAgCyvMQ04yADreZe71xuvXcM5BY8D6t2EEh4b7WQQIxadRkO6jQCJslLpC2GzkdB3kUNV
	4+TWqPjJQlcvoLSjurJkurpM3NK4aqNKaYi8cdW/iJyUUpGZztOK27s6sMfqEcFqKSDNU35qe+J
	XZqr80a79VSgzadK9XGPacj2cWRlTAWbWymehEdTA==
X-Received: by 2002:a05:6000:45c7:b0:4b3:e605:163c with SMTP id
 ffacd0b85a97d-4d1eb030cf4mr12784128f8f.42.1796650738408; Mon, 07 Dec 2026
 05:38:58 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com> <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
In-Reply-To: <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 7 Dec 2026 13:38:31 +0000
X-Gm-Features: Aa3M54qdi_ZUiLRvz9dZDcDJUNegCYwuTk9BjsgAJdz-juNzvvjx8gYqpwp42hE
Message-ID: <CA+V-a8sJ=SZ_RheMPH=gOevi1mhQKucYf+jGDyUdA-kvdNMYXw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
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
> riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
> riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
> STOP condition, but the controller clears ICCR2.BBSY only after the bus
> free time has passed since that STOP. The hardware manual says ST must
> be set only when BBSY is 0, otherwise arbitration may be lost.
>
> This is what happens after a recovery from a slave holding SDA low. ST
> is set while BBSY is still 1, the controller loses arbitration
> (ICSR2.AL set), drops the start request and BBSY stays set even though
> the bus is idle. As the arbitration lost interrupt is not enabled, the
> transfer just times out with -ETIMEDOUT. Every following transfer sees
> BBSY set, runs the recovery again and hits the same problem, so the bus
> stays unusable until the controller is reset.
>
> Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
> before the transfer and after a successful recovery. Return -EBUSY if
> the bus does not become free, as described in
> Documentation/i2c/fault-codes.rst.
>
> Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>
> ---
>  drivers/i2c/busses/i2c-riic.c | 42 +++++++++++++++++++++++++++++------
>  1 file changed, 35 insertions(+), 7 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.=
c
> index aa5092d10ac1..69526e46f91d 100644
> --- a/drivers/i2c/busses/i2c-riic.c
> +++ b/drivers/i2c/busses/i2c-riic.c
> @@ -145,24 +145,52 @@ static inline void riic_clear_set_bit(struct riic_d=
ev *riic, u8 clear, u8 set, u
>         riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
>  }
>
> -static int riic_bus_barrier(struct riic_dev *riic)
> +static int riic_wait_bus_free(struct riic_dev *riic)
>  {
>         int ret;
>         u8 val;
>
> -       /*
> -        * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
> -        * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
> -        */
>         ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2],
>                                  val, !(val & ICCR2_BBSY),
>                                  100, jiffies_to_usecs(riic->adapter.time=
out));
>         if (ret)
> -               return i2c_recover_bus(&riic->adapter);
> +               /*
> +                * BBSY is still set, so the bus is in use. Report -EBUSY
> +                * rather than -ETIMEDOUT, see i2c/fault-codes.rst.
> +                */
> +               return -EBUSY;
> +
> +       return 0;
> +}
> +
> +static int riic_recover_bus(struct riic_dev *riic)
> +{
> +       int ret;
> +
> +       ret =3D i2c_recover_bus(&riic->adapter);
> +       if (ret)
> +               return ret;
> +
> +       /*
> +        * Recovery ends with a STOP condition, but BBSY is only cleared =
after
> +        * the bus free time. Setting ST while BBSY is still set makes th=
e
> +        * controller lose arbitration and leaves BBSY set, so wait for i=
t.
> +        */
> +       return riic_wait_bus_free(riic);
> +}
> +
> +static int riic_bus_barrier(struct riic_dev *riic)
> +{
> +       /*
> +        * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
> +        * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
> +        */
> +       if (riic_wait_bus_free(riic))
> +               return riic_recover_bus(riic);
>
>         if ((riic_readb(riic, RIIC_ICCR1) & (ICCR1_SDAI | ICCR1_SCLI)) !=
=3D
>              (ICCR1_SDAI | ICCR1_SCLI))
> -               return i2c_recover_bus(&riic->adapter);
> +               return riic_recover_bus(riic);
>
>         return 0;
>  }
> --
> 2.53.0
>
>
