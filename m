Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966814;
	b=DKlrJedS3Y+Bh/4ZWOhk4fTYOwcvgGbHI+5JnJe4aPYrhagH0kfzKoeNE0X7IUvf7j8N
	 5g3YElWWbVCLXND+x2fBEqy2HndigjTVR7ct6lbV1Xy5j8rFpFN84i2jl8Yx0Plg7uGuU
	 uQLnvBSics9fUgBp6voszxpXrafS0tCkhM/DJ/V/BSJhpelXgKBHbOwNvjlqpvzqgB63U
	 urT8G2fTd+NHp0P3+43Au3zAyqd3lovM3YratteTiGuQVAeaw698XNg6HmydH0UI9+st4
	 zhfxY+nHBSC16NXDUug7aJZ+jqNoGkYcEu+I48LWR/pANCQUIPIGOTId9A8s/MJfiUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
	b=zC0ZXS7lqLC211j6S7pnSZUMzEDv7ozM2TttQze5Oa+LsmhBxqhror53r6bot4kpuC2L
	 wkwhZjRZ84DaTBOEml9jPg3R80+mN67/mR4IjQH/BNnnpQdcpKuTBVA3Fe14ERCXoBr2X
	 ox0uyI1gW50HyMu167JSmBdu51HRmhObxVWLVDrrzOCKDRLeNb8usfz+8Z/2DrQGXQ324
	 hEmuWkw9EsxcnwOMprXNHb80G203RTMGJQibwOxO1hc6LaQao3T+NLq4NDveeOS7KQ6ad
	 SPwilkc2uzQFUHD9diXiia34Ln2VsfAXx/SOVrGiZGv7dv8X1g70LpRZu8qCuHUULEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E423606A329
	for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E423606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ace304021eso93209241fa.2
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966812; cv=none;
        d=google.com; s=arc-20260327;
        b=SUlSPEL3SfNjdPqdKmQOmXAQIsvhGoUIf1Y1A9qX0q5zQ/Z4PmkeXT73fvAN40lygD
         bUjmvjxF/CZ8L+vYbgEJGjLJjLFgfqnpAY7G1QTdkkg0qz9MCNeyKAT64HD2Pw5+qs0B
         hWcLFbRpPgPbhwc2CrAaAur4sFSbKJW6oGW3hE8ov6YdFgfVZ1Xr78Q6LlwUsLiZlqg/
         c0rf/XU2PziuuYRoRaotOpaCicLLw2J8/LuXbZEVRy9wk+6J1D/CwhC95qpAMitMi7Jz
         r60Sm5WVjHx6T5l6izCzKglylaJdhtzpsdBoZ8Bf/oOtIg1UmiJlbXQ39RU9PhPr6s2s
         9AaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        fh=HywAlK9AuaGEnZLudPCqu6uNhcdncW6za1KEJbILP3A=;
        b=CTaU0hFiP3buw8FzchOcWKdPQbHlWtRM7Kb+xv0j+t9Ae3VHaw7pbTV9pv8jhlUFfq
         tkijlVPw0EEXq3YtMKASBOrKDrxjLQBlVF8orVEYlDNVPl6z/zBvtDpHyq3ACxn+kNWf
         gLcuWCWUPgp4VIm0uNkLrJWc26ryJFsLEFV/uM2cS82ErUUZx+jrk8WU8hcK9rSSNH4G
         m4XmDn7qs4ZhhWBnwk/qls7av/Du6DP3vxTskztAEU+mx8XeZYZ5k40Qw9yySlwnCBk9
         bs96PIhOmVuICgMHOKTtislHPw4B22JSnPiekmSLckwWSbp1FvIFPm4xBaAKDUjKJvRx
         BFaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966812; x=1796571612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=CU5dOGzdBPToouiizxd3KxiULsa4i/8yxQwkJaa5puATr1x/GlfFVxUz81txlcSWeB
         5GvG642wx7xQHry06SZL+chd7CKXHjtDz4BQTU5sGIVjKXHAXIqw/Njnjlgy9+icoSHm
         TijUCbkJjcKl4I65QWeQ5EjuGPN94fklNFsFn7o35DAkUyL79coux+t7X2EnNQv71h6A
         ntkPW/h6weOWF4RUc7pWYB/Vg3N4wYGKFvkhusx8MZg8Ct5ooHyBc4x0V30MPAbU5XKt
         EYN1aZAICcThezDBaXPPnf0meX7deqFO61gW7BnsWX1oPdrmKtAFH2O5GtsmZNLhkUaw
         6Zxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966812; x=1796571612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=iFs8EHYT2zDfrULRURlqFTSWuqGEQPPeiqVVZGuc/8U0NkyoCJKfyGofMxfXncV8To
         dvANEhgk3GZdonmessrX1uUv0KceCrpmMtyQl6yR+yGT6pGxSCTrI7HFfQG/2mOawMYy
         HxISQ8Zfg2Um78CoIhovHZReJdC2ig+F8Xp5SaReqllxq/IqHwh7QfvK0GUlxq+jtm+W
         H3XHedIWVtfHpUwpv7tgNvz/mdIre2vjal9DJ0yaGmb0VSOCfq5G/Dda25/P2nLmYqiT
         Ko5ZQZtROWODivnHdAGh7vlT0WOLtBVCEN4l36fk0AoWLlJ1iVPhGG5AxoyyqBYlwa17
         s46A==
X-Forwarded-Encrypted: i=1; AL+hErHrVzzKX04SXsEWOuFNaHBO2POm/0ViEPSbFEOquBPPEVhLbQhELzI61uLD5IMx3O6AX1KfDZBqtKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KmgrHTGyBnbpde5bYJW52eycgLtJxxEJepOOwq8cZvIS1Vh2+
	7rnY4lO4PfL4UG1DJIy7F93V7Hg+KJK89j7MBtLSrhAUpXHUsuHDdkmaTt4aGoqFXWIPuEyWw7z
	i0CxwP5Txdsgg/qmEqi4lWsNXFVPfzg4=
X-Gm-Gg: AZFdTZc3AvN1qTNh1TBv1VKZvjk0pnbbaQwSrHkzp+/5i6yWzemyerzXxmoYmLa8tag
	lsld3Z0dCLO+3im5v+bY1gpuUICC00S0TJN6bakZef+p6El05wiNSWafbAFoHZ3AW/j15OjkEFa
	9t6iEARuLUGaxRoHzeWJRMlunCFfBUmYQKiGHw0l0oNQ1uN6/69RDBDkCHi+wpnl4Q3VPp90l2l
	rO2j5lSt7T5w1BUscAO/+lcjJaGpkfxCDzCIT9OQAUmE70BQYL7CkEGj15AZTjD0mDDdV8zbTA2
	bU83S746LEOWs3LSyiDSGEm6OaN2skCXDGuFVfaueCI+MIEwIU9MaqaIjPmVFdcAobEzv4eDJS+
	OU5NpwacoZLUtIhOx3fX7ArV2Ct1IhbwrHeOERuU=
X-Received: by 2002:a05:6512:3da5:b0:5ba:3fbc:272d with SMTP id
 2adb3069b0e04-5c1bc7d651fmr8765916e87.33.1795966811993; Sun, 29 Nov 2026
 07:40:11 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <20261128235858.39e8e5f6@jic23-hlaptop>
In-Reply-To: <20261128235858.39e8e5f6@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 29 Nov 2026 22:40:00 +0700
X-Gm-Features: Aa3M54pzSeN5nM5KeBLPKa-AMsmJPMHC_gN7W7JI7OUfQLL7k80ZVyN7LKllOYw
Message-ID: <CAO26r3T-2uY8QoxucKTPaFz75-Un1968+QR66zGZCXsOcfYDxg@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Alice Ryhl <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, 
	linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 06:59, Jonathan Cameron <jic23@kernel.org> wrote:
>
> > This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
> > position sensor. It also adds fallible I/O, SMBus access, and the IIO
> > abstractions needed by the driver. The driver exposes raw angle and scale
> > through IIO sysfs.
> >
> > Feedback on the I2C and IIO lifetimes, locking, and device teardown would
> > be appreciated.
> >
> > The Region-based view models byte-addressed registers and is not a
> > general model for command-indexed 16-bit registers. The standalone
> > word-read helpers accept any SMBus command byte.
> >
> > The current interface is intentionally limited while a Rust regmap
> > abstraction is unavailable. Feedback on whether this is an appropriate
> > interim approach, or whether the work should wait for regmap, would be
> > appreciated.
>
> Do we have any like timescale on regmap support?
>
> Long term I think things should go that way simply to avoid duplication.
> Given the rust bindings we have here are very strongly assuming a register
> interface regmap should in most cases probably replaces these.
>
> The irony is that I'd be much happier seeing an i2c only binding if it
> was for the many i2c devices that don't present a simple register interface.
>
> Note though that this stuff is effectively internal to the kernel so
> I wouldn't mind going forward with I2C register interface now and
> then flipping over to regmap and deprecating the I2C register interface
> later.
>

Hi Jonathan,

Thanks for allowing the interim I2C register interface for now. I agree
that regmap is the right direction long term, and I'm happy to migrate
AS5600 once Rust regmap support is available. I'll link this discussion
in the v8 cover letter as well.

Thanks,
Coirul

> Jonathan
