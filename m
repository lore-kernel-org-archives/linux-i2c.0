Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297049;
	b=t+Jo5qc1PhvPOsqw4qc0nJ8cgy/yCKJMUDotusCehvNIiCmd6Lrr6rPqybqeRxA/1btx
	 ZYmvH4ztc+rdqR2sPXR4GednoE6uqKvKG1HWwRBnLtT9xn7Tm0xLhvD/MfQPf4Xl9TDXi
	 4SHq2l0+RC9nYwShEV8w/FyDuYlVdWDOnF2Bt2NtDSjKRJnqeIHbBWZzzAmrn/nEaGmAv
	 +xERJ7mDllLk6b2xbgFqvC5dKoAAQMB2w6TBdIYBNqrvjVbVGwuN5zjhy4GwvzMjBikj3
	 6ZxRGS8bYVRWoLw/Jq31KAuaQcujfDGEAFPO80pf65rpO2O4UIBKhfNFfOsGbSpiC2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
	b=1BW2YQdgAyXS9p2q1xSzhoN8Qc+VCHUB5DfsWw/0OsrA8TtMUDvz1sL9K83jXXfPNROg
	 2gEkHRD+lEB3gxoHxy3lsX8nqWe4MdqDGPhd6aGZwqJPVTlRV4GaxxTWyCX89SGHAoK/Y
	 dNXelogbAS20Q36LjHDrzWShe3Eimz+WS7TOFVzzFwHsLK6QXUD/MS+k8Mtu0tAes1wXC
	 0281W8y2hBnrL2ajejRAgoeIrGSSMCfzVeavT4XLYZTdofQnMtT8hDXFbCGSKxdY9uqNM
	 vVVGJJA1SMoYKUFz2ApQE5xfQyXXOT3UxMdLI94Bo6JSVwt48ofI19Q2NcZfti253Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEFA606A334
	for <linux-i2c@vger.kernel.org>; Thu,  3 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEFA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1291405e87.1
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297047; cv=none;
        d=google.com; s=arc-20260327;
        b=NhvkdX2NynT/MjY6TGN4z5yy0T0Qx0tcP4NFfomYDoYbuJSOn/I7/fcSFDwQ5Ybfwg
         xcTpzMTIAKdWS/zKUxmW8sKWKcq17tPzdKN2+8TaL/BohQ2E1y+aE4NXdR6+QakhDoRO
         6mw9asFOAOQ6Kn6owPJAybmqb8he0kOjPWqvnmBdT5Hkxw8yeyenAZ9dmfeo1mPz4bQT
         UdvH+7nJYJ5rAZ3QniHo90cb4a94HkY3LFzMBjklEU2jL8Hh71SBRbbW2LY0nK6CeR6a
         zztJnyGiLK8xmo6JnYqpcQAuSCMCdfVVA5QZ+rPfvem3rNiHz69/LapsaZPmaT3xZLO6
         vk4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        fh=UPBba/i+Vhww8lWOjyE7im1rzZz1apOYSKbT0tWN37U=;
        b=f4KIcbt6TGp7kZn3lLQ5LN0xne1otrwuGTnclr7fQ6wogwx08i4r4//+Q8FMlB383c
         JlKR5xKj/tyJJl7kDxanY0B4xTjEGWt0+qMcTe7C3hUBRDNRRU94W+z7Y1Td1BAcG5Qr
         Ge11yklS2pG5A1EvM9DffiP7rp0s/LnDDCd5wStcLKAMkhqIe6Oobncytu+rxsu5h+GR
         Anflm5fs3s5mq0W2xdYnsRwm5ShjhIGhmwcpprOwyZm2A6GWjklvmYkhYJGPhc+9luFv
         Dgqwqxe/d0OqY7o8gU1yLXcubiPjoWg+XxabEXOPiEAAZTy7tISIOr5LzZbftSWN5No2
         EHhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297047; x=1796901847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=uhzsJgLiUOX8pzrRxYTVuNlhb0MkH+kDHdvWJ4SQzcY20Xf5V6v6TUsp+9El0Byx6M
         3oK0VTxcAh+pM7Ihfnh5fxv29AfHkUNnLF9z8klhIZp7wlEzWS+NLjJw7bLj4DKp3vRK
         cn+0ZCswsfI4dFq41XgPtoC2IDsuRl7yGgRHrLgGiWNVoYCAE4ifpyGIRIoMSR2ZVk1N
         GNwDRoUTjopitqndpsbJ01d5cAaolQ27qN/1XjXtfEYPRU51GhligKLkQLXrRx9BfRG5
         NQTuXJtQyE0gBpd4ezB6M/RCDFJRdWYHqLvOb9mUeOZueAOVphgX+BTuLzvefSBGuHkd
         V13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297047; x=1796901847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=c2sPtcblRkjnYorNrzPred2Ff/rU8y5JWIJJkASeqMHnmjucxziU1JcWuMob4qI8Ry
         hiMq3B/Rmr2QoBIxJlRAdWGi3YD73aptbZVO2o8C6NZblUgCOJmOIenl0QgZ5OR93vuR
         0bMnSD955TrLNY3XgQm9T/ieEHtOBORYm7gUlYiloHSQWpKZHGEnByasTekhTDa2sshZ
         jzlJNATkHZN6U9t6btbdu5qe578nkVGpdryOBe2ZUzLoDJvqLLVg769SZjj/YeuapaOI
         a/bqiL9L6J7UwHdp5eai37dNkWQ97Qarf4KwuJz/f2csBp1ZowVfNOdle4V2Z4munqCC
         GfEg==
X-Forwarded-Encrypted: i=1; AL+hErGvSlYYkYuS1jwQuIJ4b+i66iyu53DI7y/KPgifNVK0Q499jkz4g6MmrbfopdYtE/l4Xmtczi6TCZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K+avxsBpoTUyZFISsBpn4mEI7czYbdtuiCSXX7dPuX6NqlBQO
	+83ugPz7gc08JituJUbMlU+gICzzz0HlUEq53zf2eO7L6NPkTONWutYcbD+LvHue/Yt/TIaIZ9A
	6nnFpWnqFwF69KDZZ6Bf429KZcC0ijYw=
X-Gm-Gg: AZFdTZftKbAS6aJkW1mOC4Xqlux/AJuHTvXN8W/hyuXkdEyXCT8DNWlIfgiw1skMRgA
	CWx/UMOa2/Ws1+1RD+/Q2goYc4YV0Wku1g6KjRgnnh6alFjvRqlQ0ei4j/niv/IpMpGf9shbRyI
	V6eqZPA3tpvrlWV5QlhN/9N5T/x1A7iPzD2ha43I1sI9dD4fChQXyK1tPyNLw9hild67U6CsRj5
	7bd+Y9wGUSMetbFkIO0GSKXhzzv7ll/wsLzB9kllR1cmGFkUr1LRpSUjzCVQ9XZgZHq8MR25Hau
	e/+dZ7OMBx6LkTKFdSjMLfqd+Arregz6yc5F/6gUwRKLDlLo+NBU8ObwznPqK2S4aHpd8AdRCIR
	3RGtku1pj790teDC7hBOSAW6xkByZxPY1chynIik7Fd7StwqeSYpEZWfnAiPXZ96/0/ZznZsGkV
	EeerSbsYDdIuzrxmaY+2SWDwSA+QKwMv7H+VV00JbHpp45UGAax+dI4G5dxxtSDfolNr5kuK34C
	yu+5JLYLf/j6gEfy3i2IvjTDUhMewsYgevZlSLJdgKOmZCdkU7RhwSZ06nfLGRzlofuQb1lWw==
X-Received: by 2002:a05:6512:250c:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c37b1af107mr703602e87.3.1796297047114; Thu, 03 Dec 2026
 03:24:07 -0800 (PST)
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
In-Reply-To: <axFJKXaMzzkLcdXv@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:23:55 +0100
X-Gm-Features: Aa3M54qvXiut7KmvrQmEoFXbX0IADGcWzS4EEiBUqOTbXw523i83RP9xQ8i9-jU
Message-ID: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 11:49=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's impl=
ied
> that it was Suggested. Moreover, since the mentioned person is in Cc list
> they have to give a tag to confirm that.

I guess it is for the Suggested-by, which means the tags should be
swapped, but having the Link for the Suggested-by is fine and we
routinely do that. It is good to know where the suggestion came from
and to understand if it matches what was actually suggested. And, in
this one in particular, Danilo wrote some nice context and code there.

Also, Suggested-by is allowed to be added without the person giving it
explicitly (but, of course, one needs to be careful to get it right).

Cheers,
Miguel
