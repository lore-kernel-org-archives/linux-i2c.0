Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302894;
	b=AqOXAgIts9usS2l2GavnpItF3UDbnPycbclyD+FpdYIVPNXUoh3FRBsAS49RbHNoRyvh
	 9xRPKE5foRLJF6XkpM5UNA7QjGpownBnqFZJ/MjOkUJ+lb5Uf1ZAf79/te9uxmiqY9ULh
	 Zmih4b6kd86Jrc7DF3GPMyX4uYQLt8jI/Nsd9RP57KB+Fht2chl4+7p2sfGgByE2GbJ+Z
	 91s2iT9nX/UB/H7+hAwrXSwEq86kYX00vNpAP2QcDsd14MWnkeoGO1YiVPRKssJpYiyvy
	 M2P52w7rwb87DjlTRlJhUHJ4dkFSDeVs4ePrLTx9EntNl67bMJykJmz0Hn7JBqOGohQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
	b=NOqywikBGwUlMkccwk0ahU6766rMQfuVCR4JDoXMu+Tyu34LM3qi+kw2eW15ujKjX4DS
	 FGDyraeVmpQRGY7Y/6CfgClMi4b4wUOodPboMKbF8OPPM8L6nQ8ipH2ca99O7oJ0ZiTqu
	 DsfmKMaHd4jVvoifqkLgmlKMSsr9au5i2NvQlX4szrU8nyZOI4nn/QHPCrTT1eLIqb+3M
	 JStPuGvw3gxWvxTnHTECXmuOTrPJoznmzp9mdMlPardEyBzonKcJWroGQtIDqdXPrr8bV
	 8yYT3IcR5LLDJRiIIstB12v9IqLeF6iGNcJbV5TAB+TcW+wWtZAD2e6JQeiUmRHGJZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB72606A32C
	for <linux-i2c@vger.kernel.org>; Thu,  3 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB72606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1229422e87.2
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 05:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302892; cv=none;
        d=google.com; s=arc-20260327;
        b=PbelpggRC2RxVSTAETVOCWO6WLn+hVQvcKvnedWOJZbI41b14YEQbPMMd+3RDGmHCX
         XHlNE5lcvCsdefzLrDiSw4atOW4VxAbmi0XYBdOoe/9UQoFX4wWlbb2nQl0KS/OIto1a
         GKUnI742l4c8CZSAIlCyHfr8Y0pqJM43ntNVZipfo7anlMoqIRiCV1CvsTBTTG6XcWJe
         GyC5VFvfml4gcQxjeAzX80ZKJmfzO1jT7xQ0GZTQMEDp8D604P6Tz3phTD6OMH5hG+XJ
         ExG9asC04kx6E8/gaNGezrOjQQpZiSEaIY4YnJmskhUNlIRhGcsO9SnsLC3njuhG7d52
         oKtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        fh=2FatAtEkLIibG95ROzCNKiBLIFurAnb4ojYdpHzBH7U=;
        b=QW4qmar5KEQGyN7tzykMV2YHzAFOXXtrottayBLnLL3dGu7BujXrosewjq8cLruO6p
         kTIyaOA/Gj9UTK42faa3WGVK2vxdG37+PwBdJmvqjTUF/jrqPmAzrZ/26zG5pTUE+x4/
         S25DZHXR9NNEJVrTOmeKtQSP3xMyGCYOj8JlHcqqXa0JoxaXyGRD4qx6qtUMTCnDRSRL
         NBQrMxy9BvOC1VHYFj2kBfCdIdGX5GUIrly+ccvTpKcTHg+7PQqJ7xOIWbTRhXL9tiW+
         MZ5AluGg5xe3caU0LcmtMwa2vmHjTkj4jFYsQfeLRbDf5mpgVhPRXN3PE7J4QXGKvP67
         oK4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302892; x=1796907692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=0jnA0nvbAyYZMN7YOpaKI0DcEnqhGyJfR2Uc1pScPfsUZ1NJgyY+AMsM8AtG1goL3E
         73aE5W090M0ckGQbWt0PIDPX3q4/KqXXh9kCrOMx9O9gnToSugrMDymCmVZiQGQhnWzi
         cJo7TrJ3yY5d+4NV6wCSBdslsQREFxXzz0uh5ayE9u7fAV85WpyBGbdYVAaMrRSyis97
         abLowD1zG+JsJMQV4Kv2B23z1iR10Ehs3Vve3YDpSjqoGHROk0Qfk5tob8ZV4D67HlWh
         tLXsdqpLrPBV7EhDZ0EzNZj90JK556iM/3tZ0B90vogLBePA2XcyaXFTmNo3UfkNXLGa
         2Hxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302892; x=1796907692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=yNvhGT0KAte0mPVFSwgLJ2P9t0AlUKxwXWOGZIwQ49JBRi8QYmMDsPfm19n+GQYMhd
         bghMlx0FdT2Y5AlUb5OPvVXgQQAnkI2wswbSRSZjKIp+kXoC1inc45jo5+1ogp95qV8I
         w+VzCh0dotMYrDBbs/BzjuLIhtEog7PigVS4EgiHbQpUY/tMb6qqq/SsWWq2xbpdmVCI
         UThhNLwiilzUDKeIHp+pNzPgemMj/OLVLGsR/pFa5xgGog6F6OYcD1GfE1NP9cuxcP+2
         NtKulQpgGNwCLP53YBkPkYyElBk8w1dOvR/MfhdcCk80xxWD65b1pC4KpeciJLxSuCaJ
         HM5A==
X-Forwarded-Encrypted: i=1; AL+hErHjLXlZc0jjd0bASk5Uv72FbG1NvGIpE1b/kHRnuFvjGArzzqVgsqH73mA4tIOwnQhcQUZ5CXvY3Rk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r08FaAd1HV75bk7iliXzpTfb8L0Q4P5GQiSBWZ1qK1gtAqh43
	Dk1x9TIoKUYX4MF0Yvha/A7ND9CxxrnCZIWDizFKUEbjBAo48ZncYeDFO7aaKjUbiMYaCfieR6E
	QMBaavI3KC9UctFvwM3tBx34mKtH6ll4=
X-Gm-Gg: AZFdTZcjDO1O4HZe/rUqtgBGLI735bOJz+6E+HdUvi2LEa5Do9i4Vdfxg+PKcH/9Hes
	3+C6kgQSQT4XJC//2DItpQbuV28zcOZOp7+Gyv5ObZOVvEOQRPr5xOlRwvBGwx21DFQh99SFxQc
	TlRpkFFX5rcKHtET9atl5HDJnNWMmJ/da8/FnbBQxu8pIzHycbcDCFBTu+HYc5l3Uwem22NPYqo
	6gxOcksSl6qVBxb6CLV59rEtg/O2slwS7dKzHzj8fv3PT5VJTAbQu0Q5edBdB4Fga07RVa8YvMU
	nFvcM+xp/0vc5hJm5k/ZIsGZ7FhBo8GzrDZLtGuVu+nx6LsflR+NN07rr5Bmlckx+t4Zt+RPKRh
	yF3j7qmUeBYhbS+tBISY7md0ETzv8EpXIHOt9XQmtVWg1tDFDCa0HcSCaIGdGl/cTRo0XwoMVzw
	XCHEeg+fXg2UFo1zarLy7lLm6GGGBk5mUYagXtQU/2y/8rHe9dUAA0cpSxtUaAPlfPFhJ0DOnZ3
	ajNGzTNBHFab8TmInCDIl3gaCnM4TuytUAf68TZgLNw5HiZQ6mTBh1NvMH/y4Ya09GFSa5k9MVm
	9mCz0RagHxtPbKG3lQ==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c37b6a6b4dmr839807e87.6.1796302891605; Thu, 03 Dec 2026
 05:01:31 -0800 (PST)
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
 <axFf0BwAZAcU1mai@ashevche-desk.local>
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 14:01:19 +0100
X-Gm-Features: Aa3M54q_sj6JO2-9m45sWlfKrhTRMXHvr23DR3B99N1Kn_q1Bcl_Qjf2KouNbvE
Message-ID: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 1:26=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> I don't. To me odd Link tags give no such a connection you have.
> As an independent reader I can't see it at all.

The connection between Reported-by and Closes/Link is documented -- in
fact, it is a "should", not just a suggestion:

  The tag should be
  followed by a Closes: tag pointing to the report, unless the report is no=
t
  available on the web. The Link: tag can be used instead of Closes:
if the patch
  fixes a part of the issue(s) being reported.

The Suggested-by one isn't documented -- we could add that explicitly
to clarify; I am happy to send a patch for that one.

Please note that the "followed" implies the order of tags is
important, which is why I was saying they should be swapped in the
case of this patch so that they are not "unreferred" anymore, as you
say.

> Doesn't matter. Link tag is often added by `b4` in order to find the mail=
 in
> the archives. That kind of Link is unreferred (as it refers to the messag=
e
> itself) and I understand all of those as this one. Which becomes especial=
ly
> confusing when there are more than a single odd Link tag...

As Mark says, those links that Linus was complaining about should use
msgid (that was the agreement that was reached), which already
disambiguates.

> Strange. If you, for example, create a patch based on my mail and add my
> Suggestion it's kinda common sense that I may or may not Ack this, right?
> So, unacknowledged Suggested-by:s are meaningless.

No, the point of the tag is to give credit to the suggester, not to
make the suggester a gatekeeper of that change or to force them to
review (if that is what you mean). And nobody should blame a suggester
if someone implemented it wrongly or if they misunderstood the idea...

That is why "unacknowledged Suggested-by:s" are useful (and common) --
it is to give credit so that people will send more ideas:

  A Suggested-by: tag indicates that the patch idea is suggested by the per=
son
  named and ensures credit to the person for the idea: if we diligently cre=
dit
  our idea reporters, they will, hopefully, be inspired to help us again in=
 the
  future. Note, this is one of only three tags you might be able to use wit=
hout
  explicit permission of the person named (see 'Tagging people requires
  permission' below for details).

For instance, I give plenty of suggestions in the list, and I don't
expect people (maintainers or authors) to wait on me to use them -- at
all.

There are plenty of commits in the log with such tags...

I hope that clarifies.

Cheers,
Miguel
