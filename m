Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118597;
	b=0Tsz2njLeXvVEcdDRZbsLkyUHY5i9U9Dni5G3ler0HK+eRdX6ExGhgx7gg/DWjeJKoWD
	 UCr1EusB2L032kRbL22cEXAwI3dys1EjIiJps26wBiHE3YMG+THiZA8RK143rA4SaTO9c
	 F6069qIRRgcZE3fGYzcOFKVgceekOCNW/NDTq5c+qiSK8Y1LeKJdsu0Hfwh+hUTc7dn72
	 p8VyW/pAxfbQizjGhjnqkHX8lK2QhGp55l0pPw/69X0RA1f8CWoSXyXGyaEny+n4pJxyo
	 2GuqDsbC+ZsBHzI+ENQQOVgm6A43yhJVuaszXHalzlehHg1B1X/JFM0/2/ppI4ZcyIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hAWPLlX2tqdr9/AwaAYw0eDTWeLt/jo4UHvXvMm0k3w=;
	b=lxs1cvhnsaDcVX72wDYbmLljJA6tUQeKrzmopsA5oOooJVBHStntttJwb6K2cH/y8NMC
	 +g/i68p33eLEFcmkwj406yyO2y9RSqUMiUf0LDMkhdR4+kL9g18R0XV5exgKVHGCf1ozF
	 sE4xorYyYryA9+ldLlAlNJPdbHdp5vB9D/qiiNPkP98y32USYy9icKfGQO0I4bugU7M7F
	 kBBPA+H++TlQkYmYe6dgt6FU8ysjvWUXl3MB1lZYdyNbliZqahJxuDHWesYnkmrvw9KYX
	 0LTudiB9NjjP7+zeQmOxy1aNL2dUqSQHilNQxv43w8g9wKSzDYijPJB8zKwm0Bh2tfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFYIZYHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529BB606A321;
	Thu, 24 Dec 2026 13:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFYIZYHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE60F1F000D9;
	Thu, 24 Dec 2026 13:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118596;
	bh=hAWPLlX2tqdr9/AwaAYw0eDTWeLt/jo4UHvXvMm0k3w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hFYIZYHhLSu7KCO124r1skNAsMaYzQKrSdPzkc6l3K2u8UVuAi0Ay+iW7o3qNQ5rP
	 uh6NKPoVN4nsKFFEkf02cmebkjR3ftEMiN3clKS3Gjyz+mb1802ankrY3KkGQArDwh
	 y3etdy35EYD5+JK6yz8nqR03/OdPDCnXtw4lXHhxPwdyWDDaKMU50qIP4LUWYSvafk
	 5NnD9Rw59YRAIXUrVGsg+djeD4S+L/wYOi4yIELIKB5pz2Y1jUXT1PyAaacIrEId43
	 9PEoGLZlzNfqP1hb2IdeUF5UudrYu78zTuXtpTKzYqwK+pMmwqKxMIwjUlKjXxYGm6
	 hyBw+HXWPxbBQ==
Date: Thu, 24 Dec 2026 14:23:12 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Igor Korotin <igor.korotin@linux.dev>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, Andrew Davis <afd@ti.com>, 
	Priya Bala Govindasamy <pgovind2@uci.edu>, =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>
Subject: Re: [GIT PULL] rust-i2c-next for 7.5
Message-ID: <ay0cCmnCTCK-PsDB@zenone.zhora.eu>
References: <1798052726366.513dea7f90274605b77907918f0a1b6f@linux.dev>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1798052726366.513dea7f90274605b77907918f0a1b6f@linux.dev>

Hi Igor,

On Wed, Dec 23, 2026 at 07:05:27PM +0000, Igor Korotin wrote:
> Hi Andi,
> 
> Two fixes for this window:
> 
> - Removes the last Rust use of bindings::i2c_match_id(), which is
>   being removed kernel-wide; switches to i2c_get_match_data() like
>   every C driver already does.
> - Fixes a refcount underflow / UAF in I2cAdapter::inc_ref() when
>   i2c_get_adapter() races a concurrent i2c_del_adapter() and returns
>   NULL (found via static analysis, confirmed with a KASAN reproducer).
> 
> Merry Christmas and happy new year, if you're taking time off over
> the holidays -- no rush on this either way.

thanks! Happy holidays to you too! I'm actually making the most
of the time off and the lull on the mailing list to catch up
on the many patches I missed along the way :-)

> Thanks
> Igor
> 
> The following changes since commit d72f2068d52e58cb0f74326e53c05a5d2f1fa023:
> 
>   i2c: piix4: don't register SPDs on the AUX adapter (2026-12-23 13:41:43 +0100)
> 
> are available in the Git repository at:
> 
>   https://github.com/ikrtn/linux.git tags/rust-i2c-for-7.5
> 
> for you to fetch changes up to 21a792f2689543ccf766a31c7396c721a99df3a3:
> 
>   rust: i2c: fix adapter refcounting during unregistration (2026-12-23 18:51:07 +0000)

pulled.

Thanks,
Andi
