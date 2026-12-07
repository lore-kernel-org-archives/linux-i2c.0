Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660428;
	b=1lhoYV5tRDz/vbrjOPQ3hf2Dzv5aW3R2PP3OhaXgHXqKlRZRrRJfLHQT7xE4v+hlcman
	 v7XsBqo3NjVAbvpgHTl0jptjhuvwcgu1C//k6BLQkwhfIBjY4XV07q3yT4Ddw90j+aGmk
	 6+EaF+25J034OHi4i8JrSwVPU//ETfvgPEE9uzSfnRV10DuvLBVb+gD+7zeh+i/iWDMFj
	 D1jfFkxnrjyakd+bmBNSRV8uMSLkFxV55Vo04wK9sb/76CAN9cFZurdlKUOx05eP4v4wf
	 XaBdi8wgDCDSgM9aOBYqdIzFGL/gpTvzafPJ4fgoGAK5Z5MKmIJTmiU2dwD1YsgmnPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
	b=S64hIpXg1GpjRh4sv70CAyffDkcuGtkAKIEUz0LlUFbwIB/y7LO2M0Kf5UxHSuWix+dM
	 lsK6OuCqxEQndJfEAkRv/zGTUt4jVX8la94BgB9NwgXQdnToEBUuFppAOA6YFgxPpHDd6
	 K24B0rerhAALbFmz6u89x0JJGdTM94Hp4KOXlYxcTamCb9SG3QxvNLHViL1mWCswy6uVz
	 +F97h0NSdT3eDO5zPaoDYCyBUUJlzJxAbl6/4yBtBTDgajhIVQCBB8rCM4wNO6iRtjv4U
	 F23iiI9XBVQbRoULEpKLR74iTyp/iuO6+p3r4OcmPEdvsiI0VCkgpMw4RRsQXgWi4Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DA8606A326
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DA8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so28945011fa.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660427; cv=none;
        d=google.com; s=arc-20260327;
        b=ps4eNX7wqFAPNNa517ciBEbERYMh6MA4PRbQ6V6VVFsFlEPJtatLs34Y98y64GalFv
         JK4v29Zuof5gzna9gWBgFfNFy8z6fk2BYjSj40ypMZ7mOZ/mCdEt65Zpqa6Rd7QGaQ6P
         oSq8HYmGCNmAN9NHpnwNMoSbEWiY/IebRwp9Jvuzn7KCCJgWGarMZ2zEb7RIf3mduwXx
         1EfC4m0zClFD1tzE63JUKlAp3afAsUyw8qjy1FcltbTR9ZlhdeiaiQ7EoyR9urddmc8y
         WnF87sujlmyZ2F2y60vN23EBxug8ZeYapdMAhSv/BX45rDEfj52f3axDafkE4cKU52Zk
         +vIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        fh=62ixAzYk+KYFsplhxNiDCXJNxVdybmv1XTIiGNOx8uc=;
        b=DdxGfDOW9KuY5Fu8FTAUwi6vGPH3tzvMSNPCZUx930pWXHIVuWEqmk+mto+XqvPaW5
         UiDqlIMqplVGUGTQrtjYAz2vO+rKnPK7pqyZWGFZaDNiBqoUHo2EQ0buUj6dLggDjPgb
         P9U1ykXchTJzc+pt/KmS4y0vjnWIo08W4Tru1kR9o2hlM4ymSClHiC6TXelbd5rq3zPn
         7XSsg/nltJ36JSDoT5UzFH8inQZ0Lgdg0o/CnGO981kc7XP1vsMYKB3oMmrmbQwWvDC7
         3bHyxWz6lamaMI8sWDbEGdT73+2Gged3Iev++xIcmCoeKGzDHHXnQV7eKuqu66agX7a+
         OIFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660427; x=1797265227; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=syoUP+w9LxcmNGJwxstv3/vCtQ5mM5UB8XlCURGvvz8Nefq48NiBh5KiKi1Nb0anpI
         1BuqP4wfHOlPWR90mpxgz8hQ51LY2RaQurvsYkvcYAa9aFUrwJPXmm5VPI2s6ZqtDucg
         OBCqUXqLpmqlG6XMPEEGSjlqz2WlxAcmy5NB5RAiymciKvT+63Ab+Eux/eHrPqlX4BOo
         ZPwMkD8o2PZkouzWFfe2GRwMYG7nbzeOef+cQmUuTNeHg5K67+Yg8lf4IZ/W6Oi8S0pg
         Me6Deimgzk+jfD/i+smNomZvhU56QD2f57rI5yuBWKWPr6whZ6FfWr0U6e/z6NvmyxzE
         DGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660427; x=1797265227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=a7o6ifJyLuqQXqFYnqjEN5V/m9cfqHskiMthwspK0YrC8hCT0PF1diF7cLHcbava5z
         WUMHm4bvOvghTvUQCiJIO86v0NxljGZZktrzN5/r+766AalJbadcTb6QP2+TMEnXd9QQ
         eByxQepOZijRwzCv0c8YLAxghH57TtLiThmv5WOrZzCed6fZuWNZqdNOUdq189XmM43d
         zmSwqknYdh7KaihHhe8A4BxKpnQC1tArh9jlbO9t18PgNm0Fcij6o7G2ZvBcX5v8EhmF
         pNU6cm0UlE8Ht4Tz1hP+flqKEKwmXUnXn/EBcf9JiLKGs4tHbPJLNcXoagdAuLM4PcKM
         sCkw==
X-Forwarded-Encrypted: i=1; AL+hErFy1Z9aKrhgxs5m348L1fv32TjI+fVorXGUEx3FDmeaK7Qt4G0RK7l9B5HiUR6Eaxl4m2jo3PZVip8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq3r98HUKJKHWlWcAnZDcSQtRJRbCOVehy0cbpsMNhQzAqzGVj
	VOj8ua2m9Ermv+mLfbll6LOicTLBjmgKVEy+1ILrWSAkgF1Km07u6AbjsiLG2SZIxef6KkGNvCK
	NdquNeitdO8Hz3QM7axoUdF53jdH+mpo=
X-Gm-Gg: AZFdTZcoTHNYzqnld71kbpulMHKgvNF7RB6TnYqHyXS5JtuPSvGncxVK5BSWjMYAxI2
	3uE8pJWAg3ZRZozzk10nbhmEK14W0rpg8igghpDa1znt1LDuRP/BdEHGo5UtAoPYlCoFxkl9svC
	AauXATCdk1XDqh7PlExIp/VIpRabPhEY1Bc4mNqoFFqhlPPKa/7Ntpl8+AcqcA7+bkIWrz99JY0
	Nw21aL0NMdbKU4HfIrRPNzNbPXECUBBYWIhLAtWS6EtkESwgIIGKLlnFlqskW/w7wfzoofhsq4+
	XvuVzEKyrQ2kJgF+IVgyFr46CJ/4KeOE6MxAAruB2ezkuAdgse/ikv+XEOJjxzIMMxwjgFf4wKB
	JgPQFlNulBB0NoeabyC8KwZP6v8zxMU2es0s=
X-Received: by 2002:a05:651c:1994:b0:3ae:6302:e232 with SMTP id
 38308e7fff4ca-3b004046949mr23904111fa.1.1796660426626; Mon, 07 Dec 2026
 08:20:26 -0800 (PST)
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
 <20261201165508.39336-4-muchamadcoirulanwar@gmail.com> <axFKLYzOloxb9FOO@ashevche-desk.local>
In-Reply-To: <axFKLYzOloxb9FOO@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:20:14 +0700
X-Gm-Features: Aa3M54p8GlABBGYsQCcylFNNlt_iEkZ7YFapNg3lBzYboS218gUzpiVh_c4hlCI
Message-ID: <CAO26r3T4n2gEB0o3du4rpD8f=PXQOhU=SQmXEGgMeTRPA_C6uw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 3/4] rust: add minimal IIO subsystem abstractions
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

On Thu, 3 Dec 2026 at 17:53, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -64,6 +64,8 @@
> >  #include <linux/fwctl.h>
> >  #include <linux/fs.h>
> >  #include <linux/i2c.h>
>
> > +#include <linux/iio/iio.h>
>
> > +#include <linux/iio/types.h>
>
> No need, this is separated header, but it's rarely needed standalone. iio.h
> guarantees that it will provide necessary types.


Ack, I'll drop <linux/iio/types.h> from bindings_helper.h in v9.

> >  #include <linux/interrupt.h>
> >  #include <linux/io-pgtable.h>
> >  #include <linux/ioport.h>
>
> I would like somebody to revisit this rather cumbersome list of headers here
> and try to balance them for not including implied ones (yes, this is more
> a guesswork, but feel free to Cc Joshua Crofts and me on the discussion mail
> you can start with this matter).

Noted. Revisiting this carefully would take separate time, as telling
guaranteed contracts apart from accidental includes looks tricky.


> With Best Regards,
> Andy Shevchenko
>

Thanks,
Coirul
