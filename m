Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233016;
	b=1rltzgkmBYhh3HEvlt/R0XLlO3/94R8pf9Vz7jzwisxrBZBR0XH4GnhnpF8T83o8sQbB
	 OYZ0gGaIAH61BjAwFmCAphyJfm3hP/6PsgmHXPq3xB9/5pjuuDdv64uPevJkwgct8zYbH
	 DpSaBQ5KmX2izpD+IGGmnpGOW71N2Z/cepl83r7m14Azt+d2qNOFIIyAsa1FpiB+35xvN
	 xWVQPb+bEk6ZlWkiuYOinHzH9wkF+Qmp+rQ5wr873Y13euj5SjhiOCW6+S0CZx3zU1t9s
	 p0e1Pq+YeJhS4NypVuh5ZBskP6zRIonEYd64KkoAtk71LFXvQ/eqhzRZLQEj7B98qUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=naoj8l5OFIZVXEBgbIHXHm5AOT8yqg3b34bN9SHfA1o=;
	b=0KJO/0zgzO3SlI375WE75hroeixW0moIhPV3TZyNn6DAukBmE0g6n9+s44qo0Eaopwe8
	 6u6+LvLb3S3DSc0KUcL2OYshSqQwhWcKZv2kCTrUvGrav65QYDrw/8KBQZo7fzsihQHH8
	 T2fat4lIP43KsXF7fUBc+YYfz1XSdH/equqvlhwJrs62dmqLqHv6rAnrhUTYIxMr53zj1
	 +E/aPvnCAcghuJDTwlKRxReXeDEFw2t/xY8gUKDZzKmsgriPaFhzSOhUdeWnXzTSg0oQt
	 mn8q1hgOcGxkEKCkE6jDylzHJGT1fZBSezZsOHLgIEmjhQtTb5O54JOvkiJqlPKVUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtGF19SQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3EE606A31A;
	Fri, 25 Dec 2026 21:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtGF19SQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EC11F000D9;
	Fri, 25 Dec 2026 21:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798233015;
	bh=naoj8l5OFIZVXEBgbIHXHm5AOT8yqg3b34bN9SHfA1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dtGF19SQ5chyX0drMgYLvYhqDmq3r9xT3PbvG4ht221YSlrYnB1jl609ylpA7xeGg
	 Q2t3efMSUZ2DqeqIlbR2Wea4Q9gkLQ3h5pIvj3uxC4P5yZntFsxQ5+tfSNw8FW1KZh
	 TIHwL3LnsB2zFZxhTfdP1hYbUJ82B86EuObMXKMD+6UQ7Szx2M75guwrz6hVJYEGIl
	 sb7lNgjUKHRNMkgA7jlLk1OnrNH4WWiERn94yfw8mANMtt+AQn89lZP5Z84CzGFoDQ
	 2B1GJ+sRkFSKC7eSM2LNkIQahjdcofhU3kpL8Co6A161+qMcIDxMPDnlBFfAvuK405
	 SlnztI5zrWdlw==
Date: Fri, 25 Dec 2026 22:10:12 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Thilo Zirnstein <thi.zirnstein@gmail.com>
Cc: michal.simek@amd.com, linux-arm-kernel@lists.infradead.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RESEND PATCH v5 0/2] i2c: i2c-xiic: fix clearing of bnb irq and
 waiting/ clearing while atomic
Message-ID: <ay7bm3YlvZ4XmXTv@zenone.zhora.eu>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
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
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>

Hi Thilo,

> Thilo Zirnstein (2):
>   i2c: i2c-xiic: fix clearing of bnb irq
>   i2c: i2c-xiic: fix waiting/clearing while atomic

pushed to i2c/i2c-2.

Thanks,
Andi
