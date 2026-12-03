Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299290;
	b=CmjffnVW32EiWeatG5Y8+zJ2C0ukmTqJtWTlXYWsDYoJ915FioWlRKP8vK2Qfuili3OO
	 cTz8jihRtOoFl1fJSsRY8jEyQO8TBqEepjBGf51RFdqOzCy+nehVTZFsUHASXOnkZKtBR
	 lI9kgeS7ogn7SSF1GxIWtzCfjtYMSNfgMCpJYV4Eq7sGW3j374JXML+MJMwxE9miUXRbb
	 a4PEHnOE28dvOfVWr+0HWen3ziT911VXLw6rW4xBWukPEPgnkwTnMSskG/xqZxcPoap91
	 pEeaRhOXLmMs6pZTIWJhA2lP+11em5ueUFeQAR60Mehtu6pPGZHxJb4dUMY+LwoK1Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
	b=R8WbZx9mqYzpiIRFlNdm4bCDANY05XReW5hRTWxK1PJ392/ISDUdgQG4ObpiZCWg32kj
	 S7+QjnEBd0F7Z7hej6fm2eMOiMYrq7zlv0bq1Er5ZYr4juZ1lxfXuJNlYtq14zL0U/6c4
	 CLESqQn12AGsuXflWwgga4efAcdghaii/UJsG/WsIl+u2LgbCXDvm+0ORpBnAObfrXuz/
	 eDtXlsxJ6h70YGmOq5zCO7PmlaGmppjDTqBlpu4exfVwiSE9vmEfcFH4KAk6SxwWleYxC
	 zuJUAw5CSaT2ByZfziXr1m7jJ6K9VsEIgfT3iATN9ZkshyrKPVenXyuDOHKe7rVqDZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5D1606A32C
	for <linux-i2c@vger.kernel.org>; Thu,  3 Dec 2026 12:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff85737d8so275851fa.0
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 04:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299288; cv=none;
        d=google.com; s=arc-20260327;
        b=GsbcSLjtuyw1sv8ICfc9qPHwcq7EBX/a0Dh21a8hpGwIVXArcjIv34wMq5YpkGF6mk
         KfNEsDKzDeTGEmTpqp97ZTzvKiwqgMsfUDASBxaKYVsPtTpXnV54s1MBUMT12oBhvX7U
         Ax1W9H2B2/L96fKhVYZUmJA2cbT6yN4az/y1LKKV4uPy+qFnt5lUYTjEfectkVZQxcOQ
         DhAPeOsSZt9SUsoWiUZKVp/9ne3n2gYJZq6skxMRVsjKX4D81VvRICFCvW44pJek8X15
         lcAgxeu7t+5p8Q1k+ltw/HuQShrmsMBNmsWkOcfZ2uV9FhIx0p7Lxuwv2vRPdI2lZz+Z
         qg1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        fh=to9J/gqYUks9Bxk6+tcX2gU7jeHWsm7f/wit0hUPwd4=;
        b=KJ+qHMu0GYsA2f6R4BJOhvAhyQyQYgLy06zx33c1FGBhMZI1SEX7Xv0BJ3t/44LV4h
         eI+Xrb4L3D0wE6seplYP625bILsWMUKNawGJWLVvgdPJevkqbuQWZjHsQKbA2peIdYIV
         4mM4vj075JUWwqsX5zOg7a7pZYnaK/XAgZx1OEzGvISGRdaqhxMNbynATN1dtn1HqG03
         DOG2W3lkFIsY5PVQPyXlpnNU1PqlokTUxoi4yOZiXOj/McliJuzE8bFBAsOaad38rNv2
         K2pKVihIV+PYnSpGbeK3+IXm7jqI5CEOyIte9uZVccIO3C+KExvq/NCtfe1l0Lok6Qke
         acfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299288; x=1796904088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=dXKEAeXy9hb3BAN+zCHC1L5s02KaVRiNhfJq5phN9IDQoGrg8BvQMlJ4ShoFcOrJzz
         J6M0X2cSx9QPdHwEusSGbMZATmrdFs4hos9qb3gmelIRAtJKrP1DkRmInELYI49EaTu2
         7T1DD3miYwOakVNzAGNU9i2DhoHr3ja5Efs0F2pEvhw53y60Y6N+tzHnmBzh+sDmeX3C
         EDH5qs1ivNLlbAdSA9lKZoHWKzQIffvJQFdBhYwR34yWEOZ+RiZERFsHbAPWNNPD2iWi
         UKCGewhIzTu/tVZ+1dDjGvPfoZEEl0l1dLMXrGq4tbaBh5nbZEqHPogfOGaA5kGUD/l9
         HMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299288; x=1796904088;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=mU5Wf+HntT/ujqo5A1zTyr/QXxlTmr4yYGx+e8ZcO8UJ7UQPT1gB69LyKuOfFytBuj
         KZBuiJDnyxoNnYXwT0iu4p0wCPP62S5LpJOPZkPZPp4fncJJjBQ7oXv1Qn5BJk+Qdyrv
         YREOc4VANT8nfXHNxchvRH3AvNAtXPlb04M2KgznKJS7iEM1lWYTPyf3rPLdyP0+bkbL
         1ENoqXbQNz/39ma2UPxtVajfV68Lrq8yaLvEfGzyeOetARN1C5NH8zJjeVRBU5pxzUTB
         sijminZSQWONGXZqpLk+piPQWbptepHZ6xrLqyuxj8WV92Y8tpJ/ZS3VI5rQJ9fFjca0
         FKlA==
X-Forwarded-Encrypted: i=1; AL+hErHewFg+yZ5CxQXlDl/VIK44jKs41iopWlBvxW/i0Qx7E4DSDwLldFZ6YvIyRW+iFfE/W25Fyrq3eDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BdFMrx7r/6A5KtYHXiX5TlyGjB7CIIXURNqujVyRqJV9nTo9k
	1uiTAa2HAXfjcUg8Zc3PnkAb/nhqFyzdhjLw14GjfKsXy5mtEDXzTcyGCwRbuLx6F8245YOttbb
	JmBAbYQs44zwDvxYtDnchLtgCTVgBZME=
X-Gm-Gg: AZFdTZdxQA38hg8CaRAPw6hWrAbY0dvel4zMKF/7pnQJEIJy6xbDOY7Jlm2c/q+ewnd
	aLKBkrSvvfqIQbqInYs0SUnacVqSAplmY9EuqDjiVO8+8gqq37p78HWK3iiFOV0fruYlbvQZ2FV
	pPAgtnlCfnZflwm6xmpsfb3J7gml5ijYHgH1I9Z1Zh8MyDzcvzvHYmyNeBsXA+3wv1+Q6M/Zs90
	mfjyoiE/2QIvN2QD05j/7gqCi7svO1strklqwhdRbs3u4a6+V9Zo8ouKO6r7jVDRr1SzL6yGlsy
	kKJYubZhfjRfCAjmewvWvGeumFx3mqk+tXmX4UWCMUVJDSqd/oVjOoyEhbGtU1kPW8NjeUcjYtY
	4+40j8E9wWIHKdTZWwoWFuKDbEv8ZP4QtMw5knBRPCM6iUq9EJLjO+l281Cli+NnNOfcn8ge6ms
	zXhiEyzT4BBwjpIEmDSUJ/SAGEcJZTj/3eFdVUBdJjWCKWtGQMqnkXjixX/UMhToEKbASWLXfvE
	cRfzkAeFj9a/YKjG75AVcd/YR5f5aImM4K4AkufMhplz8h5NbaT8IGAP4a3uJMHR7o9SLP3yoqM
	gSSJs4lu5t/yKhFcFhM=
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c37afa9cd9mr631991e87.2.1796299287666; Thu, 03 Dec 2026
 04:01:27 -0800 (PST)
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
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com> <axFUz_LkQH-VHc8N@ashevche-desk.local>
In-Reply-To: <axFUz_LkQH-VHc8N@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:01:13 +0100
X-Gm-Features: Aa3M54p1o2XI7CtpM4yrIGw5XrbZ9R1HK51Oaht-zslwxQ2Q7ZsZAwMRpqD8E3M
Message-ID: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> IIRC Linus T. is grumpy about unreferred links (links that are need to be
> clicked and time potentially wasted to understand why the commit message
> contains them).

I didn't understand Linus' emails back then to say we shouldn't have
unreferred links at all anymore and thus to have to put extra
sentences in the commit. From what I recall, it was about having Links
that do not add information (in particular about the msgid ones
because they could be located in other ways), and the one here in the
patch does add context.

In any case, it is not really unreferred here -- if I see Link after
Suggested-by, then I usually understand it is the Link to the
suggestion, just like a Link after Reported-by is about the report.
But, yeah, the order should be swapped.

And, of course, links should be referred when possible, i.e. I am not
saying we shouldn't add references like [1] -- I try to do that all
the time, but I don't see why we would want to add sentences to many
commits just to re-state what the tags already say...

> Yes, it can, but there is an assumption that any Suggested-by has to be
> accompanied with Acked-by (or Reviewed-by) the person who suggested somet=
hing.

Not that I am aware of, i.e. someone can suggest something, and then
someone else implement it, and then a maintainer applies it.

Cheers,
Miguel
