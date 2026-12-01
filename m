Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144991;
	b=LUuNozsIfU67jbhUxuld7puNCIHI3q13myNQYg+9rIw2qCJRgBd7rHjqXB0CnS9xrD0I
	 7vHPa2t43g0iDH79e2A2pGWZHeq5kQ6egd9wT6Ug9SAau6/OD8hrw/OGXAzKoAyjtOeZg
	 nPjLQJkucYtYNHXuXZ+Y+Xw5wg41W7C9wvaUBK9FEXgeCGBXhKbsjpWmQXWwuqqtqPmcP
	 9hahyrFVUvnBqadvnDT00A7komdK+/uHeQyySgdedFdH4M7l9diHbq1B0yQKFT3DJLpg+
	 SU6xgAy9+TQGiGzFeQGwIOsJSkFJMWTfjpZbVL37Kpn5hFFppInVAt9lWCblbm9lexw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
	b=KeOnXODhVlrnsi9cIDVw2Am+CL6HKwv8VLRBrWvjWX280r0y+UhXgSvOfzYaGNYkGfaB
	 TrkgvkvAQkvX6ua8J2sPk7HFo0FWR+yrux4QWFdtrjEvdDulseaG+vnS3EASPh1NHoI7q
	 lJlFHor/A/XiOWWOomA3stK8iHyJk2YHXcSUi0rVo+eoaLV/MYXl2RLKA6Aa269StmmLv
	 xJIMs7di1WQi20QbqxkoxzIrNo2Wtyr03p6t/kBmW2TPWDG/oS1ojHOJFtC7QBXd46bCm
	 /MjV/NImBSgyp0R5dEUKIaKw8gBb/ukugtI7l0ImxzebO9rcC1BQcaUw31nw1mPcm2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3D4606A334
	for <linux-i2c@vger.kernel.org>; Tue,  1 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c14f7768acso9859283e87.3
        for <linux-i2c@vger.kernel.org>; Tue, 01 Dec 2026 09:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144989; cv=none;
        d=google.com; s=arc-20260327;
        b=HGV0cBKeRyY/4d+Fmxm5C5Nfmb+rvHrW8uLek2NgNZJxgE3HPwdaJh+Lf8Yg+wIEgb
         g6T/1SBQds/DUc35tKomvFrFXx+Wt6PkTWsIiSt6w9bGBMcgyrh1TOM3aZk50K28pzOW
         c+EJx64y07FR/WrhhDdhmN1BmX4wTyMcFuqfYhfEofl9/1H44Rn7qqI+aWDY0fXS2QtS
         EI/4fRN0HGfAXPa/9vTi+7pc+YIg+Frz4aO0TvG6Qq6E+1byUyXqtCw7JKHnq1C+xu9v
         MkT92A9/e5iNNVpEo2lhutbYOoS9wnIBN//sYTtCraThIW9MCQGKkUSWwTYF0DntCHDW
         Yi+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        fh=6Uw0JlP7oEzRnyCsMO7v7Rll5/KENPBXXafG71zztMw=;
        b=Z2KJnzwTCIiCvfpoFCYyZlJEksXrRlt+Xgh4CONegmlCsG+VkBIlFJli6ykYVQ/zpf
         P6rXZ31FKctNoNNO0SM3TnmGB1dJLSw2SOeki+cb6tbnYvsaLB0+JbJ/5YHSz77jiVv1
         ez/uaz8fsW2j1uBSp/4eCeFkJvBvBHRwh8HYIFf1loNAcgE4hX2QHRfbWSrmc3uNZ6fc
         cz/C1khm4LLZN4Fx6d1hx0wjHWrOCB9bTaiDnGEh+ErQW6dD2fR/GswSN776uFuwKb0N
         Aym102aFI/KLjqqFLipjpiLj7dEpR2L/3l9/P1CM12t169bfmnGt189iWSkMxek/0mZ/
         NhfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144989; x=1796749789; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=V2NoJ2blKFCgnidm1NAmp1qI9vC9ohy+sy8SzCov3aZ0eq44NpOnuclimRUEo/krnU
         oeGrkGIjHc9MRPPwEIsMdCfit/WTaTk8ryuO6Jquwn5scdYK14uWyt4SUecs8yU2NY2e
         yx3PV7fsPr9fyIPcL12XkvwQ07abNA9ppP+/xPli/eWQTShSEGmFewkbFyt7cMIGogtT
         Pc917o2piUoyqPtg5gc0BGPcNQ5xaRk7KVRVkjICHGffkMtmcnbW+p3K404Smqnj6XYM
         9MjW5AOE797f8mDusP99bZRkdGhNCiUS6JWHb7s+5i2GP35A3e8yAI19GUui/EXvT8xN
         ixJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144989; x=1796749789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=mRYV7kHt+R9MxN68ToGUdCS0gqzXFYFzeRDzCTYjMHvp8MbaQAgG3LbmmQHG+nkjXB
         A+86DiSflyTFn0KrPYtmv2PPPTSx9Sb/3S1iuo/CMTbAF7tY2Zm1y7eYBAeVkl+0LQeY
         7CCrqaidS6gxvEHL79LRi5xbjSA2JvOxSPwk6aYzvovjOGueMqVJdwYmoals2Ph6/4jz
         p42W6AuB4aJ1B6Y2HNTaWY/kktEwC+czd0zrgXYgoeWl5DxlpbmlRMkmzZxDrUriD5dB
         tXbC9BlaG6Bi4u8AcEGlQunKeBGrmOhkMDGDZ2SQFUKkqADZbj+l6AQFEXd0ery3JA+5
         kCcg==
X-Forwarded-Encrypted: i=1; AL+hErHSfXfwK1kvALIwwsxgXPaqWAcmJwtZUzo+5uqxC+RBnZA6M2OWjg+OZXlyqRBbt8Zp0F8SYWogAUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dp8F+uPyI/MkCMd1f5u3D/1JezMzHb3JB4AaTJUjNMXEeV8kG
	fGvTUSwn0Lml1q5Ru6xNDn54yjAciITZykmjsGc0KidZMqyFUzqShqDYRS4IN8ZXNbPseish9x2
	uXWQ6Y5vuHfybr8F35nTQdY2b7qfH7t6p/h26
X-Gm-Gg: AZFdTZc44HfBicEGLYMKmwJyTUfruy85VtFWntUrtOD16pvAtajjGTC14IvMdl7dOBz
	qT4fp2le86vUK+Z9tSK8BDvuYqqZkrLNnhvD92Y5mHz8FjJ+/j6nDapr+Lm0nYBXLnXkmuHiSrU
	8rD0bBcwaIhv3eNS+hEdmuqM0imfLkWuVM+tSbEX4sxi7NYGcBQa6rCkydV2X+ZQTv1I1pOQiJT
	LIs4xLa2mYljUBUVhbZKMRickNWDMA0R1bEDYqF7K5RySUSh1ui5AfkGw9G59+CSOXP3fSyWIkm
	MmZwihIWnCtgYQPH4Nfw8eBvJHh5QmDStNEoT0hD4uzEYzvYGigJqqM1C5SFTxJJ1GSzzpnkwr8
	jSI2DS7PSI0rM4bUjBHpTGs1ySjJkBtB6NOGV
X-Received: by 2002:a05:6512:3054:b0:5c3:4bd9:3910 with SMTP id
 2adb3069b0e04-5c34bd939c7mr3191831e87.44.1796144988778; Tue, 01 Dec 2026
 09:09:48 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
In-Reply-To: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Wed, 2 Dec 2026 00:09:36 +0700
X-Gm-Features: Aa3M54ou8Jekbr048mk-L1KbZkRTYM1R8WaIZBEMfwKN1Wzl1ieFrKImazr32ek
Message-ID: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>
> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
> >  create mode 100644 drivers/iio/position/as5600.rs
> >  create mode 100644 rust/kernel/iio.rs
>
> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> Would be good for you to get Cc'd on Rust related stuff for IIO.

Hi Joshua,

That sounds interesting, and I am available to maintain the Rust IIO
abstractions and the AS5600 driver, though I am not sure where to add
them in MAINTAINERS.

What do the other IIO maintainers think? Maybe they could give some
guidance on whether these entries should go under the existing IIO entry
or a separate [RUST] section, and whether I should list myself as M: or
R:.

I've also Cc'd you on v8.

Thanks,
Coirul

> Kind regards,
> Joshua Crofts
>
