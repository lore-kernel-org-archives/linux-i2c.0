Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906966;
	b=yd2SLXwB5hwIEYybY17oB03FZmfs6rwI6cXedvmoIvCQBbTM+21O0C3s4yVWJzot9BbF
	 Dv5M/uTsATYdbfh0Ibw2z1vacDPwXreVseSgQKuMwonZUcLw4Fjg9K75kiZgog2nMFk7g
	 2HAUHLtm0zhQaxu9aOLLaKb71B0V1kPFmQ/b8ueZjP1+iuWFxU4RdOVD7Q0pQDLX0m8V+
	 oSP38bT2ffrdFYlf3IasaZwjQkPm3Qy5XeKsfDaKpKcCexM/sNZdcowO7XYWNzhMCFUDR
	 ibbxcoXYu2y6Q3o71saaq2WiFeRmyYZZjpxBSOPrl5VAzH5+GHN0DrrG0nOgQzVZe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=m26F/1FyITu+Tgfu/3F9ZKmez5Kpl3+HPvjVo9Oai6s=;
	b=dM+Qm204fMf+PBccvnXJDsevZg3ztWAMDQO0gKaF25cmC4kzM/RzDNERmbJg7ChtILTx
	 ilyg9u+weYTJgwRkwp1NSPYMpWHcQVdTvmI71L5h8t5+huyPbeauFcBNdgjzhKwZh/IEQ
	 f2P3EidgmyRozrNmFFBR/0ak7booexzvrM6HVcdz8pJDqGzkORmUcHtzJ0NT4JCw1hVm3
	 u1oVOo5RkLMT3mVcqFCEG5vcFa8kzTmMJkdtuXe/Aoh1XqlDtVJklZyKy2rNAbI2SNqJW
	 xXIcc1CvprtN3FeJXjNFZiEWK4s+Y5gDKi9vgiYvbvPk3U9NzoyH4lZuP2HC0kqMsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhNUvNHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A40606A31A;
	Thu, 10 Dec 2026 12:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhNUvNHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90B11F0092B;
	Thu, 10 Dec 2026 12:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906966;
	bh=m26F/1FyITu+Tgfu/3F9ZKmez5Kpl3+HPvjVo9Oai6s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UhNUvNHzoKYf0BR02IOoEGBJdSaTjwPEgKw/WTEGwEkH80XYFBR84JoQSBougJf2u
	 yUNnNnSSzX2V0Xa4lDsFDJ/XgjpOndYN538vaop59D3jXSJG182hecQwXvvw9WClK9
	 u/0hW2b7Ot3p1YthY4XiaUTkLl+dLM2ay3f+EWE2bsdk6D+TYSuucaKVR3CDKXKXVN
	 lwxzSha7IQyofGpfNWfELlBOTVAk6Oyh7C/x0cY/lwpSFaHBgWh/iLSVYExlQpUWvg
	 Qcgr5DPdtrYFUnoMYAasxWKl4yQkwJ6TepUd956ZR3MjM3D8hXx2q/wtHOHZLhxchE
	 eM96SnNmQFmfA==
Date: Thu, 10 Dec 2026 13:49:22 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, 
	Shashank Gupta <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>
Subject: Re: [PATCH v2 4/4] i2c: thunderx: Use polling with delay in HS mode
Message-ID: <axqeA4b32X10bV-K@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
 <20261113134128.58826-5-paul.cercueil@bootlin.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261113134128.58826-5-paul.cercueil@bootlin.com>

Hi Paul,

...

> @@ -65,6 +66,9 @@ static int octeon_i2c_wait(struct octeon_i2c *i2c)
>  		return octeon_i2c_test_iflg(i2c) ? 0 : -ETIMEDOUT;
>  	}
>  
> +	if (!IS_LS_FREQ(i2c->twsi_freq))
> +		return poll_timeout_us_atomic(, octeon_i2c_test_iflg(i2c), 1, 1000, false);

So now we wait up to a millisecond before giving up. That means
an operation that used to succeed could now time out.

How about using poll_timeout_us_atomic() and, if the poll times
out, falling back to the old way of waiting for whatever’s left
of adap.timeout?

Andi

>  	i2c->int_enable(i2c);
>  	time_left = wait_event_timeout(i2c->queue, octeon_i2c_test_iflg(i2c),
>  				       i2c->adap.timeout);
> -- 
> 2.47.3
> 
