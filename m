Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333707;
	b=rhH+G9RVxNGrZj7/zPi6a9E0yNCb6I/D/pipuEM25jYFhRA9J7hDQe5rpCDp7D0DYrqN
	 VqgvzqnJf0eUl+WbwRyBFWMGATcbJ2oEuipYyPvMEqoGerE/8ES4O9BaCJQl0CWtetPGZ
	 XmbJwplnk37WYj7Zoq4R7Qz8/gIAtEAy3TYOeRjOEzRdxLcJnw7mgOCm+osIshd1QHEh1
	 TlG7zBFPnrSF7aeA3oNhD3/+2ZXKVJTq3OQH2Qp088ZuZBSDg1n58grKMiFkzZ/cv8kiX
	 ifv6PdiYK7EN4OJS4FnZfbz58nyD1hSR/lyTrc9FtFw7Eh3OSy97kKdivOOhjkHYLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TgZECHRnjRkSes4WWp9IFx+rsNgknnUjsVUKU/2uTxg=;
	b=RiX6wT3BnHhvXsDaiZNSLf8aoKcPZHj7UP/MkAJMoX3aUsF0stL8sBNdhOQEiVbvpVMm
	 wp+3Dr9Nb8sdzK6MOVxAbg5X+rW48QHbb7Um5DywTOVKmq4pcvY4bliuGbmZEqXZP1HVt
	 9/+pUW7hpzfmydn9FKd0COZQYGd//9JPbqORU0ZK9Hs6eGrHvtHalfMdA8H2f00WtMaE4
	 8lgH6SCRZOwVldV65pev8+2HnMqjwbRa0MgZQxjv4bSnpe5J0KFSm9XsqOtxIEi8QxoWY
	 aR7p9OUhOGR8lhu1yTv34Q6tEw/4rxN0AsYiJGTXV+QPLb1BG9UXtECNwfRJ2X8BuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c72N0H1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEF3606A31D;
	Tue, 15 Dec 2026 11:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c72N0H1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CB91F01564;
	Tue, 15 Dec 2026 11:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333706;
	bh=TgZECHRnjRkSes4WWp9IFx+rsNgknnUjsVUKU/2uTxg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c72N0H1m4K1s15PHzzc4HqTejGTk3V8BQ4Wr+e5Jo3Vu8GkIG5ZTOkYCPz4RYt+E3
	 Y8uigBz0B54KNp7dIdG7DOtwU/t3pT41bTuN38mhOupacucy53eAuQJPuJo3cutTiv
	 7Y5ugSJgvdkwayOW1Ws9pOvOYyHin94nhwEqyyTB8GksvWdmHxwELtgyzx7e7hcNQJ
	 EEwhXvwdiUMUymZEClzUeuLayoj7ss+K/6FcZzEZYePeqpyjL8gI/bLf6XCBMcI32J
	 Oo7IjHGHtNqwhx3FfWQFSlkHQ+hkQce7Z5KWEC1f4hRZfCQHpZYnwBnS3idlqW363d
	 0TvgEBFJJL4pw==
Date: Tue, 15 Dec 2026 11:21:42 +0000
From: Lee Jones <lee@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, andi.shyti@kernel.org,
	niklas.soderlund+renesas@ragnatech.se, linux-i2c@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing
 bounce buffer in sh_mobile_xfer()
Message-ID: <20261215112142.GY4353@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
 <20261208163248.1658285-4-lee@kernel.org>
 <axmF0oMsCPJ5B_12@shikoro>
 <20261209170434.GU12361@kernel.org>
 <20261215104452.11273-1-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261215104452.11273-1-gianfranco.mariotti94@gmail.com>

On Tue, 15 Dec 2026, Gianfranco Mariotti wrote:

> Hi Lee, Wolfram,
> 
> On Wed, Dec 09, 2026 at 05:46:15PM +0100, Wolfram Sang wrote:
> > > @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
> > >  					pd->sr & (ICSR_TACK | SW_DONE),
> > >  					pd->adap.timeout);
> > >
> > > +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> > > +				sh_mobile_i2c_cleanup_dma(pd, true);
> > > +
> >
> > Hmm, instead of handling all these corner cases when to do cleanup, why
> > not move i2c_put_dma_safe_msg_buf() to a later point when we know that
> > the cleanup has definitely been done?
> 
> I was looking at this same bug recently and Andi pointed me to this
> thread.
> 
> +1 to Wolfram's suggestion to move the cleanup and
> i2c_put_dma_safe_msg_buf() after poll_busy()/poll_dte(). If
> wait_event_timeout() returns early on ICSR_TACK with time_left > 0 (and
> SW_DONE not set), calling sh_mobile_i2c_cleanup_dma(pd, true) before
> poll_busy()/poll_dte() terminates DMA and resets pd->dma_direction to
> DMA_NONE while ICCR_ICE and ICIC interrupts are still enabled during the
> poll loop. Any WAIT interrupt firing during that window sees
> pd->dma_direction == DMA_NONE in sh_mobile_i2c_isr() and falls back into
> the PIO handlers on pd->msg->buf (or if ICIC_TDMAE/ICIC_RDMAE stays set
> and masks WAIT interrupts, OP_TX_STOP/OP_RX_STOP is never issued and
> poll_busy() spins until -ETIMEDOUT instead of returning -ENXIO).
> 
> One thing to watch out for when moving i2c_put_dma_safe_msg_buf() after
> poll_busy()/poll_dte() is that sh_mobile_i2c_cleanup_dma(pd, true) also
> has to run there, not just under !time_left. Otherwise an early
> ICSR_TACK wakeup with time_left > 0 skips !time_left, fails in
> poll_busy() with -ENXIO, and still frees pd->dma_buf without terminating
> or unmapping DMA.
> 
> Also, if we drop sh_mobile_i2c_cleanup_dma(pd, false) from
> sh_mobile_i2c_dma_callback() and always unmap in sh_mobile_xfer()
> (checking !pd->stop_after_dma under pd->lock before calling
> dmaengine_terminate_sync()), only the transfer thread ever touches
> pd->dma_direction. That avoids the callback race on pd->dma_direction
> altogether without adding dmaengine_terminate_sync() overhead to normal
> transfers, e.g.:
> 
> 		if (!time_left)
> 			err = -ETIMEDOUT;
> 		else if (pd->send_stop)
> 			err = poll_busy(pd);
> 		else
> 			err = poll_dte(pd);
> 
> 		if (!pd->atomic_xfer) {
> 			if (pd->dma_direction != DMA_NONE)
> 				sh_mobile_i2c_cleanup_dma(pd, true);
> 
> 			/* 'stop_after_dma' tells if DMA xfer was complete */
> 			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
> 						 pd->stop_after_dma && !err);
> 		}
> 
> 		if (err < 0)
> 			break;

Thanks for this.  Very helpful.

-- 
Lee Jones
