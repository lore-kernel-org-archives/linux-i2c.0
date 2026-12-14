Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289373;
	b=aTPuzIjAIihlCSIk3L2WnvRY+m1hr/Q5GpJiJ2a3rQRWYOBOxMmWHg+yJ0m4oeuSv8MB
	 pNbs2BS6Ry+i+jckHmPAAlRdhqXic02VOZ+Y/b8xmNAxuoiG1Kg8PBDEp9TxSeQ7Zgt7i
	 0Nnh/FB/IrcJe1MiyUHRFsD3j1z4m9iIROd/0lGbSYbLvmedrCCJUS7AHB7F5y5Z1UuDn
	 aaeKdyo4f4ptYTBS/4DnHMsTEsF++kZ5xL8M4xetkPDSQAjYRLhDaQXWllZvfXkdv7EAR
	 PXw+cVtjF43sHG/6AY91YWuUk64gqEPoMde5JG2n/6G0GljheuHfvrGBpKVsl9L+V5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6SVWZv6GqHmcDO7sVRRkjrDqNMddp0gycP0oxhV/YLw=;
	b=k6jWR9oYiQoZ9XGBOBHa8oWy/pQp7ncwzeKgDDGgRrTZL9GBZk44lRsqbxONT8uu7+xe
	 mTGtg+nc4NyimAfNFCjez7VQ3J3vkQQKuO2F/yiYO+Mb+y3AA1dbyoWWWG5i+8Zf2Ubg/
	 qy9WTOCO2MvCKdWzePitCPfSricPNoxh0IQBUPOczF/+406Ykm6vKq6khENEJ2kfQ/1Jl
	 fBTq6qnJf7X6KvfmPCSfNmJApqEQcXrxsn6Te9UJACL5skryQgmqcF2UdWtdWH3IN2NPE
	 9BzwFKsi3xAVJmS5cRKcnCudtUNN+nTyG+QV6HtpNt5yOMwv6Zj5+vw2OYuuqObPSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPWyn9Wh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282C4606A321;
	Mon, 14 Dec 2026 23:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPWyn9Wh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4EB1F01566;
	Mon, 14 Dec 2026 23:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289372;
	bh=6SVWZv6GqHmcDO7sVRRkjrDqNMddp0gycP0oxhV/YLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPWyn9WhXLVrcR42VuxX6FgCiXq9egFbsKG411vpiYMihFU1m5u26i1zdQVXjj2EQ
	 nL/hZ3Ra8Ow6ZMj7EurYWtXstkHL0Ua/ZXH72DU0me7HcUomdxEfmfWfU3pq0h4rYM
	 SYXvGc+siLVwlwFOnaSQd6fb2JAW9wN6E3zfghChDC8eBr5mjdoBxLPOcZRB/fjU33
	 9VvoyHv4Ilm51NlepOlDeWYH6glazafPP6fqBrz5rehgtw9EcnuHGLeM7LFBICe/o1
	 UMIgXUD/S5/wtA08ooq6/ubC/vic7j80r6DOLSUxisEuxox0VCEHjo71SFAM4GgyR0
	 28Rf5JVcxT+hQ==
Date: Tue, 15 Dec 2026 00:02:49 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Qii Wang <qii.wang@mediatek.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH 1/4] i2c: sh_mobile: clean up DMA before releasing bounce
 buffer
Message-ID: <ayB1YQTe3mnvNdAS@zenone.zhora.eu>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
 <20261212004418.25588-2-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261212004418.25588-2-gianfranco.mariotti94@gmail.com>

Hi Gianfranco,

On Sat, Dec 12, 2026 at 01:44:13AM +0100, Gianfranco Mariotti wrote:
> When wait_event_timeout() returns in sh_mobile_xfer() before DMA has
> completed (either on timeout or an early ICSR_TACK wakeup),
> i2c_put_dma_safe_msg_buf() frees the bounce buffer while it is still
> mapped and submitted to the DMA engine. Subsequent DMA activity or
> SWIOTLB unmap bounce-back in sh_mobile_i2c_cleanup_dma() then writes
> into the already-freed slab object, corrupting the SLUB freelist; if
> wait_event_timeout() returned with time_left > 0 on ICSR_TACK, DMA
> cleanup was skipped altogether.
> 
> Move the pd->dma_direction != DMA_NONE check and
> sh_mobile_i2c_cleanup_dma(pd, true) call before
> i2c_put_dma_safe_msg_buf() so DMA is terminated and unmapped before the
> bounce buffer is released.
> 
> Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

This fix has already been submitted[*] and currently under
review.

Thanks,
Andi

[*] https://lore.kernel.org/r/20261208163248.1658285-4-lee@kernel.org/
