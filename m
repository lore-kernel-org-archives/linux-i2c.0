Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660205;
	b=hkMLvJqZo9/FaYowXMkqU8wgWJ3ztjLaMDAWQsWQFyNdMgNF/cP8BfOtknS08BQsRBMh
	 pKbpsiv8RRcJOaWETgejgJeegjdUBNzAZCCNxOv2KqI1KE3p6PvjkVBIbJ2nK83eeO40C
	 tzhF7g73Kz1fa9rgkQejPlE30zwISpfCveiv008ZmRo+Ihn3/MGCH3FiCGJK+Nr434W70
	 ZaK8jXWGNj12VHNGEyn41B7pdzB+opvzNGGMW0HSncSLzX9iyuUs/Aa2YzLwvP4X46i5i
	 tg1NKRiRZpxe1on846K9TbQsUIuvnwRApxXyCLlq0og/+RgFHKE27xPtxOFr0hOkzdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
	b=aAb5XhAH24l+Ykwav72icHxG/Wphn7W3Yi8U5h6X8Kr+Fd/eRT/NKIG8nQ/XR0+F9dBb
	 eduv4qWo/jlrD+TizhPS9LZgAfsKQjWrSRdmAxm7Ub4xCnVRTm0W/shfubsfs9K4hUbrA
	 3yrhsQNUBAaV2BY8s6ZC359J12//aRUzrQxpGX1qZnJekYgzTmGplftKVcj7m7ED5/Wzx
	 kHkZiNUulDk2vly8NZo5HXAqWp9j8H7i/ITGisIZB1HaSajHtubS227PjlCAwj3QcI2KL
	 BTLquyKfCdxgMHHNRBXYPihi6F/MWF/ZSMv3Ev7Zj+L1sgZjBojROtGtLV2PExLtAow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE9606A339
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BE9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so7344981fa.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 08:16:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660203; cv=none;
        d=google.com; s=arc-20260327;
        b=rWmYx9Ow92mTX0PDHvV4XN4mXwAzcW9GwPsGnN+NKCX7DyfPASitTzdYJpvQ7wkIIt
         +XP1808XCeJNOd3fnDEUGARXpp9oZsDGkwRR4Izxx8kCVH/bSG3tirsgUGFYhSNhjMvA
         L3wfMGabXZ9sJyFR453BDZVJOW+di4Bgdmx82ygxGPM69Qx4TKfcykf2G8nz0Ame2Uk4
         SF+Io8vhKYbF1MhqmBdnkMFmAjR6miUfKt2VPmOzw5sBoEU/nrpRHHdIDgJyBgRwo4fu
         piDOlKbfguRLAVgogcHYIq96+Jk8nBfZUAnwM02b3HuWj79W1EjyNkOr+59STHHVjBvr
         akRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        fh=5OrT+VyiKMeBMeOeejjUcKwxKcJQEj0B2DfdCYN3StU=;
        b=qMm+380ysD01FGf/yhJh4GKSbhzXKfaS2r2JN1Dgy7msb6AyZE0EENokg9XCxEGBs9
         2uOzOXwPunbMo5bHPVlv7wPRr8V299hIJaH+AnAal9grWP+bFunPq50Vo05WXvEE1P7a
         55nxzYgVFQEdrAGlcp1XERwNRFypSBuRNicwgNJNQyER9UP+KGtsxG3/wyWwvqK/UpI4
         60+COvNX4AtARVzeye9oY6Qs429svKHCyv13hdVvNoXA8IqIiwhTZsp/ttxnX6HNVjH5
         AjtMYiDmo1SyHy7JSMoCVx+fvNShi+9/mxgqfyBbnJhdh2ggtWwTwxbEL6kM5lHQ39gp
         NGDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660203; x=1797265003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=rtha7gQDajOzjML7750GFHPiDTAKAn31rkVZW7LLEWE+lX1DRQ9lAqbaDaDWKyWj8O
         tc9ZpKxze7hTPQI/+OjqaGnxQJ6L2xZdK5RhHS7LDPDLf5P2Ul+6bbg3C3OSXoOzb4gY
         vVKHR9fHOe4c5lRtGfR6WiZ4NVQRhYo1VWoxZgUfod96Cz8MEDvEOEdYtmgpmRkWr4IU
         m69a5Fp9TfIZS4zx2EahLzul3qEi/jXeEDykaLV7dzm+Z6aT0dBZuc8Y3itLE3m4eRzo
         4ocG1Enp0D6wNF9Gcp4EGQ6aqzNYuxixVutr8ATkIZihgEYg9AWQUfz7eWekPNmaZIGS
         qJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660203; x=1797265003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=wHzMkXRY5gzVsPeQj3lAi1YpcVoQY1QPlaNRY0UZinLpgjHkaotWG+w35GthBXeh7C
         z+6nBv1q0NruQWcxqVhj2EagHLzWvPGnlAHA0FlEovAEFSrwep7E7nJmIFsIl8AWpjFc
         rhGm6q6C3LTWyE1MoChOIGBEbGseC7ysNHp8ufYRnAivYku+KFUlbkMKHMHezUbdNiNg
         zOwW0UYYvRIInetQwTKG/nCjj86y9Vg2Pu/ABFwK9it5oIH42svSS81F+Hro4Oyd2jjX
         3IGVQzklWr16TUDOWhp9HI1QIz020+GBll3O6MwTj7JaVa4VQEb6HZhtpO8w04MDQ8CY
         yAZw==
X-Forwarded-Encrypted: i=1; AL+hErE6psbeZJHaUxrhc9vvlC3B9NpytBewdfe5Ub3DXUZBJujG9s960TbUXI7N6vc0LTecjd7TcGm3/j4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+vtGwUGuYS5nOqV5qqCltg//3tcWubJbpOFzt2HD1APtmZltC
	DrAgmMfXG2waQA+9BZbsHGWlfIqUQgERe1mumBTKbsaAL8CqqYfU9M2TxjvJN5SKPF9uVfK2Mn6
	tFih6pZuF7UAoVv2xcafJKRRdBBoBH+w=
X-Gm-Gg: AZFdTZcQ3SYgL/pFROykeLgVf5W2TuplfWx19x+kOoY+TaKmyAYDAG4GCs5r0KPL2rZ
	+aBczrbgraYf8qLDdwRpSq0KXUrJp2HbzWay2E0AkFLDX5WLmwwkDur9UyrjGAaXRFqN2WTUd7a
	LcN7T+B8ng4oNmdgMS6ftVV+GRaTb995PBnZTbvg8ZrCKKZFSnOZKEQFGQz6p6Fhza18OnSNVdv
	edpOUT9zh1P7eSngIh2RhXWY5XjsRh6ztSJoASCTrlLJxWja9Io+i00KBRjOJbEigGTlyllhmSs
	6b7vO/WeqSGTXVTk8hPEnu8KgnRdNYK2gkdVM40E81GgmLyXlkDbOzDzr/OJSLYrTU24FAJQbL5
	MUOe26KOvyAiuB32TWHkzeAYVYMmz6PgpB5I=
X-Received: by 2002:a05:6512:3a8d:b0:5c1:4bbc:45cf with SMTP id
 2adb3069b0e04-5c3861bb0bfmr3301803e87.48.1796660202657; Mon, 07 Dec 2026
 08:16:42 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com> <axFMTvsIz1CbQJuF@ashevche-desk.local>
In-Reply-To: <axFMTvsIz1CbQJuF@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:16:30 +0700
X-Gm-Features: Aa3M54r-G3qvALLhVH8hVYVpV8fCcimwwR3Jyfv97iKtlSFRB9RFhw6ok8Ezv34
Message-ID: <CAO26r3S2PP1kHS53no18A3vOfBbQ4oVgMUwTqzgDzvi1fUA9uA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy, thanks for the review.

On Thu, 3 Dec 2026 at 18:02, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > Suggested-by: Shuai Liu <847807867@qq.com>
> > Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
> > Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
>
> Again, do not put unreferred Link tags.

Sure, I'll fix how I write Link tags in v9.


> > +     tristate "ams AS5600 magnetic rotary position sensor"
>
> Make this line to be the same or very similar to the top comment in the file.
> (or other way around)
>
> > +//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
>
> > +    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
>
> Same for these.

I'll clean up and align the Kconfig and driver descriptions in
v9.


> > +     depends on IIO=y && I2C=y && RUST
>
> Huh?!

I followed the `i2c.rs` pattern of gating on `=y`, even though `iio.rs`
currently has no non-generic methods that trigger `vmlinux` linkage and
could still work with `=m`.

In v9, I won't force `IIO=y` and will allow modular `IIO` again like in
v6 (while keeping `I2C=y`, since `i2c.rs` still requires it).


> > +     help
> > +       Support for the ams OSRAM AS5600 12-bit magnetic rotary
> > +       position sensor. Provides in_angl_raw (0-4095) and
> > +       in_angl_scale (radians per LSB) via sysfs.
>
> Unneeded details, what we need is something like top level parameters (12-bit,
> for example, that's already mentioned). Sysfs and related Linux kernel pieces
> are usually not being interested to the users here.

Ack, I'll drop the sysfs details and keep the help text focused on the
top-level sensor parameters in v9.


> > +       To compile this driver as a module, choose M here: the
> > +       module will be called as5600.
>
> ...
>
> > +            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
> > +            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
>
> Please try to provide calculations based on the proper constants,
> use PI constant (for now open coded) with desired precision and
> shift it right by log2(2048). I believe you want 9-sign (yes,
> 9 in the fraction part) PI == 3141592654 (or ...53 if mentioned
> in the datasheet).

Ack, I'll try using that 9-fractional-digit PI constant (`u32` should be
sufficient for nano precision) in v9.

Thanks,
Coirul
