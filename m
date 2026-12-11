Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985247;
	b=yMKD9Q5ETCyE/pb5xfbS4HZ59kdqAOJcU6S3HWLFV8eZ1EvF4Z19D+i5fTILlGdVyLIp
	 xvPHksrv1RwPq68t8+qQ8v40GUQHlXmAatHaDClEp8fK7e63XEEyYi2X4oeeZm9DmF7pG
	 T9tfxWT8gZMMJxzK/KUyxBeBgtjewpvJTegvHz3HYprAOvEd8qnnqZ4hZuv9D+/kvWL4O
	 Oud0cHvlEgnWD3b3zfjT7twfBa3+RZIcp0sSkPxfRsNkiwPCPFD84Hwddx6NrycOUq3Wd
	 n/YAdBRoL+VnEdinMQNh6jYRW4Xsh42oXQcZvahs7qOJHpyRb9CqBp/F/TnubLwsE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985247;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ulSuUEn5zN8Ql+AZ9Z2m8fhA1OIA12ziKB4xz/i4ymw=;
	b=p9WYbXg84Du6HAvngKC06wvb3Opq8o55VGWNd8aCq6ymaXuxMQ0NHoVdimofBK/pw7BA
	 4yFf7vxhK0rLXENgOuL3yp6otOrxtUMRfsu0vgrycou0tnmJNloVIZ/VGv9UPV4cQmTmh
	 cXnjxgPPhtKpFWrbAnDI1TH41wOg2wozGdEdEp3MXjK7lavb3KnVRlVPgmiOIOKux1O7s
	 yeb4+VKxL6E8UVxdBhrOt6Un9aZ6HhKr+st7UXtnWBcoJ2r/LmR08Oq/cpuEtWnOcUNqd
	 jLNHoeyuWop6hcwjCb4FaeyDCKprKTXI5x3igXWHMXlQB9fpK30Yav1Qr4u6WFe92HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TITRno9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E244606A31A;
	Fri, 11 Dec 2026 10:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TITRno9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AB1D1F0093B;
	Fri, 11 Dec 2026 10:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985247;
	bh=ulSuUEn5zN8Ql+AZ9Z2m8fhA1OIA12ziKB4xz/i4ymw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TITRno9V78MZN4/SQIXAy3bbkWthcMfE8Vu7Vz7kF+Pkg+Vwhw6amJfW0xlWJFPFY
	 mzYLWCW/8JMhGa2P2Acue110YPgqIi7deKtpiQ7GCU5RhBqhA+yqsjFEQzJfiStSIH
	 s/YWswcDAhob4TJJ4DyM0Z9gJjoX/j6nhuSwAr8a8Z5UUhL7Q8RqEZQ4Y4Tbvfw29S
	 6ILdDUux0R/VIIRod9Ib5YmsqbQ7eN4vWQCD+oJXFp60isYxS7D377gQFfQj3/EGAq
	 Sjda27tSBm/UZvXPDrFl7KiJyLvDBWrvGUsZGCvcMppGnd+ynY0Y6s12NFuDofEpO7
	 +CvU+O29h+FCg==
Date: Fri, 11 Dec 2026 11:34:02 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: cs75xx: reject unsupported transfer flags before
 starting
Message-ID: <axvRiYJkxDLSayOP@zenone.zhora.eu>
References: <20261209-cs75xx-i2c-transfer-flags-7ddf9318deae-v1@gmail.com>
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
In-Reply-To: <20261209-cs75xx-i2c-transfer-flags-7ddf9318deae-v1@gmail.com>

Hi Fil,

On Wed, Dec 09, 2026 at 09:53:56PM +0300, Fil Dunsky wrote:
> The adapter implements seven-bit addressing and fixed-length messages.
> The I2C core checks adapter length quirks but does not check all message
> flags against the advertised capabilities. For example, a variable-length
> SMBus block read is processed as a fixed-length read and is reported as a
> successful transfer without receiving the advertised data.
> 
> Validate the complete message array before driving the bus so a bad
> message cannot cause a truncated combined transfer. Continue to accept
> the DMA-safe buffer hint for programmed I/O.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

pushed to i2c/i2c.

Thanks,
Andi
