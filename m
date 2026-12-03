Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310699;
	b=FL0b1nLmBIDom0i6utZuGut9HVChhCqcrEhjOGLzr2YMYOuObBZnght5lh84YbymKp+X
	 L1C9x5e3OajXcsP8zFXB7TBl1zYlEwkoiOOjJtkRjcKcaaR8el8TZ/N9aun0ecQ3r3IAY
	 rZCsptan4svqApRklkSKHYgG8SnZB6gSKhMBfHd/fkj7QnGQsAzPUSCP2VXQrpx6s24Kx
	 uhfoRDaCjNNTDyFn3T4sfv3A4Jno+MFm1WAn5V0+9FmSnjG6oas1eGNqA/tFLOlRatprt
	 ZoSrhN1EbRmpaLX45FlESNExZaAuRVi1iRiWfXvOxLRmVinbeuAVt5UvEQxAiWhz/2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
	b=4/XMHNj0AkNx9dqoxcJdZ8wL0HwXD+dCsSdDgbfpwf73mCnrfaTZRnjjdKT4WdkR3K5s
	 bUfgbAcOEL9fevIi1xDV5+qbwbaAd04aM05I4ZVocMcZj+zR/bYeyjqtWJFLXEIzTCAaB
	 dgpZ7KIElyRDeF/HL4/A0DV13l59QU1Fzm5LaZc+2YE5EHC2zTOPO2ePuNWfJ3UPjW/CZ
	 UWMiKuviImFwY7CSZzIowmk8Uk06DGeDPdrN9PN36pipCdk5RSQovfm10DyThgUJ/yPgC
	 bWXioSwk+6i4KnnmKg+twLgnBSMCATt2W+u1owNgmwtQ7oGsjKzzSDrFg1h0zLf7EUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3D8606A336
	for <linux-i2c@vger.kernel.org>; Thu,  3 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c37989add4so75596e87.1
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 07:11:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310697; cv=none;
        d=google.com; s=arc-20260327;
        b=f30/8VfM6wg79hvoI/GsCfcF/9lPCIV8TN81CDJnXSbNW8/7s7SSmgT7DKM2rMxf0l
         R5EXEfkIz86g4Ddz8Cx8aeJ6ivm7I4lw5PNrGH/h602Xh/XyWHONAOm5dgANFEdkOroo
         Usltfe6vNv7yaEmcDgl9xTcjQ8g0lN54NEJnwWZ4Yv053IVcTJHlp5qY0t+Gj/4sT8bp
         qEUF0b3SkkcCTmVTxIhK/vUQbVj3/nqtazqGKHO65hBMvHOL8Buc1tv/jMEZiXTG9Ept
         cEAXxnWSgBDr7Pqebn8HL/Owbw4HkAxvgyAG2pDQvl4EA/dD5DDYhau+kuVSrtODEowv
         ifxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        fh=uGtGFxJJg/uZ19Dga0/r7SKTyRyAc2s/yCkUnUUZWFA=;
        b=kTkH5m0fGPku/bFycFAlZgcprGAFpsLuk/6rSINV7GWNor8ncNVas2oOgVuy0IlDZx
         YL177DXHTAurDe/yPAbbYaFL93ILh68vW7pt5qtV9/sQ6KR2OZj7KiotxBKW/TrjHEyP
         eyY0n6QR4J75+T5dTrKspDGh51SSkSpSh+6PKqpeiqB8UoF67VtkWELRP0HETexnzYqR
         DV4JfYttEYSfluvcSCaHBshBDt5Cu3IM1EkgRayGnsW3L5eIRiPArJeFW006Q7Jt/hw1
         tGo0l9ZwGE5mfY/k77yyW8LuLO6JoZ6dChcxRFKnUmCCbZYgj44O6ynrCr9nbpTP6oKV
         alKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310697; x=1796915497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=EEpy7FfdG4Jy9SASeCsnt0rXQUTQPEhPcOuAAjU9UH1UruzC0ogre/CKY/gA/SzLyx
         zqfe+3NVOMSm2ElswJk7hc/3gwu/0sJjyoYwqHvgQTusUat6cijvKNIHVfFlf0QZbhTF
         TidYVNNvi/x1cTZeaK+kc5FJKlPkvnfyzwNzAeAUKVDhKl/CElLztUvZpoDaVHbwmube
         +edAvpf4gcUG4WgfKIfFJoh44+sCQC/HSzxhlI/4/UoOfqsM+QYPF0zSfzvvUGkH7gqQ
         VT/EwOdI2HJdwnY5OobRpYXG1ZZkJWs0fOW7w+YF1dD5qP+T0FawpixeRFoiV4OYdnMP
         TWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310697; x=1796915497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=Bjj2qV3UJAp+HL0451l/6BuwiZIeEDy/+fV8w6tLeCtUmSq3RaCrHKDUaH0m2oAHEf
         MSzwOIc3ZplSJ9qO9f8T5Sg363rE5XLGc4UbO3iW6vg+9w+CHx4aKdY57aDdF8frALNH
         gka55+cRmHOWEuSqcXHbouGUWvXlq97w9m2JPlYVYiaNbzBv5wrIYj8LF5TqM9lx4S2v
         jWPDMxnGm1PhRzcEzXq1TGlrpP7cjoXL2UiP/gEepjiuZk3dkZPBrhT9YsgxH1Rn+zy/
         srdo3Wm9iH4w5vWrrIGh8l7nTfZSYUqlFk0oSV4H+2IL6PCmBBP9COOw5ZzvW+YVE/hV
         y0MQ==
X-Forwarded-Encrypted: i=1; AL+hErGLWec/EuqwAESH8lSd2qpRJQeFryU01veNzWmv7gakd94CdLGQKii3HtWj7QdpwR+mXOnrujPJVt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bh6JZjNjad6tiS5w63qC14n9KNcBpFubQdBAn6AJSJXsYQtb5
	9Tj38GL/gx+ft8IYVMk+5olt9MyNOlVC5yiOUhpWth99s37SBxG0DNGFhrMynDdfF+R5nB2/Bxi
	sy5XmQ0xhRXLyGcSilUWZ0EcbvEhh/yg=
X-Gm-Gg: AZFdTZeJ77gJnb70xe7cRAsCG65WMGUQNuLqWMYlCH1e44WvJU+F8a109DXmr8u909M
	R05tLAICJ1WIwnbC3DBJ7dRn5Z/zTYEmo7RSh3TI9a0OUrhnzWs2u7ZwKXlegT6BLW7upeC2KXl
	DZES6jqg3Z45RmvnuHcY+Ct1sC7hDWeyoYEhYUBzQaBPDc6AhrFpiSKHwWxPFm4fm2vjbvuSLPp
	cDk5QlHRR0afHBBVzaGP+RKMbJcyUPY2bbGAIsOY5VR4vL/0+jrY+6ru4ohkkVgGccpjGk8Rz9c
	Mc8T0CR0Y4o6xL66alml5+CofCXom2V86AY0Q0qzZiGLQ1FESEgdkv0X48vLNqvL3PUiHb9Rw1K
	dZBt1tJgjrIRjVzy6pLdBqp80IiljYqn99ue6GgmoFP5xi73hR3AjtltW2JUJZo/ch0yZkDNFRY
	YptE4ZDda8LKS8yeKcSfNANfjZqdBewYNAO3bxVCHc9NbrObXaCjP3HQ6z8QDU5zE+ZDdRJN72A
	9iYoT/vmOXOyKIMc/TIflFn065t5Qe7zaDNMyndny8e4o7c44aQIaxRkL6wxnhMdhCjZQUw
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr869928e87.3.1796310697200; Thu, 03 Dec 2026
 07:11:37 -0800 (PST)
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
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local> <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local> <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
In-Reply-To: <axF5yvztR_VnOXmO@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 16:11:25 +0100
X-Gm-Features: Aa3M54qmqaa3L9SLwmsNpgEJCAfJKQHQjVseoyR6vaqWZALnn9F0xYTvJFVHEZA
Message-ID: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 3:16=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Please! We really need to clarify more to avoid such time-consuming
> discussions.

Sounds good, will do.

> Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong =
order.
> (and even if there are 2+ of those pairs, but yes, order helps to connect=
).
>
> Link is broader tag. And when unreferred it's really hard to see. Even in=
 the
> above citation the Link is only allowed when the issue is fixed *partiall=
y*
> which means to me that the commit message should probably mention that
> explicitly and use _referred_ Link tag.

Hmm... I am not sure I follow or if we are disagreeing or not here.

If the issue is closed, then one uses Closes. If it is partially
closed, then one uses Link. Either way, it follows the Reported-by and
thus it is clear it is about the report. It is unrelated to other Link
tags used by the commit message (which yes, would ideally be
"referred" from the text, and ideally not placed right below that kind
of tag).

If it is not obvious why the commit only partially closes it, then
sure, one can add a comment in the commit message. I am not
disagreeing with that (on in general with adding clarifications where
needed).

Similarly, Suggested-by can be followed by a Link (the docs don't say
that, but that is my suggestion, so that we can consider those also
"referred").

And then there are the msgid ones which are also "referred" since they
have a different domain for that purpose.

And then there are other Links, for which, yeah, I agree one should
add a reference when useful (though not mandatory today, from my
reading of the docs).

At the end of the day, this is about trying to confer information
without repeating ourselves too much...

> No, the point is to have the same (or close enough) idea to be implemente=
d.
> If the suggestion was a doctored record, how can we rely on it? It has to
> be acknowledged. Or at least it should need an acknowledgement.

I don't follow what you are trying to say. The tag doesn't require
permission, and thus nobody should hold you accountable for someone
else's mistake.

Nobody "relies" on this tag for anything, or at least I am not
understanding what you meant by "rely on it". What do you think people
rely on it for?

> Yes, if anybody uses *my* name for something, I really wanna check that.
> There were several cases when I explicitly mentioned that Suggested-by
> with my name was a mistake. And that's why it needs the acknowledgement.
>
> We need to clarify this in the documentation as well.

That would be a change to the current policy (from my reading of the
docs, at least, i.e. not just a clarification), which may be fine (and
I understand it can be frustrating if someone makes a mistake with
your name), but there is a cost to require permission in all cases
too, i.e. it is a balance.

In any case, when someone adds such a tag, there is a chance to
correct the mistake, since one should be Cc'd, plus the maintainer
should also check the tags make sense when applying. But mistakes can
still happen, of course.

Recommending a Link to follow the Suggested-by may reduce the number
of mistakes too, which is why I was bringing it up.

Cheers,
Miguel
