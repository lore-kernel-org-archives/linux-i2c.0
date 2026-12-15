Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331498;
	b=bMhwl43tgE8d7/Ab2ZZvI/xIEGIEhGFpG5Ghryqmu4Bkvpq/RAIWNWZ3DbAuH/t9s8PV
	 ZIzoPQDFRg8IONk3hnkk4iswGD5zPkYCxTkcoV+Ky7pMi4R5SXz/lcdmdds8BQcZxf/J6
	 vSZ0kaepfoMyUPhi7L26v2x6ELRQsPtFJInEtP1I/5fZosKtqe0fqXekvvKHDP3XXdc0u
	 g6XrF38rAq8hrCFUvB8iSWP1z7/FMT9fwLIXCwzHcOR8k26gfjOL6MzDHB+pelGlGzDcE
	 MIKPbHXBBybcIVXJBSCfPNU88uukg0s1Bp8qWM3BOwFNBe0rPnh8fBDyfYBx/LXX0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
	b=kYkuXVRYDDgzEC9ffdSahdD+cHIL0G0K6SeD9BnRqfvu0qj3jVRLUaPOo0o8qHKJ6VxP
	 qV9GZDV66tvf5xcYBwUKNIEYBXkBdiYgL2VaioTLu6l2y3bMoTrf8WGNjVEC4T3RaAgj6
	 xAmFKAS+UjJyciVcriQVbu0kVyj8Dp3rCma2UHCqsyx6i51DIE835fIo26o4Qn+Fba6pb
	 jVzmo2BxK+b6D+TEKkZld6qw0lXDroBBMK7ylSqPMVsJ1RsNXTx37xuGa5S/3gpjKPMxK
	 gsjntTGLl2oNsmmrWnroSgWFHgYib4cT0ZGiB+Qv21HSCIGyCZyup4nFL5P0BTSTBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19401606A321
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 10:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19401606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so318453f8f.1
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 02:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331496; x=1797936296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=jWvzO9sGyn7pMAEbbGP/3QSgNJjvjQfAvTH/P9OSMIe89Au1ze+avqkiUP9ezy/tix
         n0eBo+BrIKFId5kdeVZHug+HNdw/tbmB/JBBEA90F7uXQ3ZgYZj3I4poO2fTkJ2gdFeV
         bKcnG+gCg2wEUsPKwkWcWR8i34gHSNkTpoBQe/EXScCzMHbjiqyRcjYsQ5OrsBBzYQgO
         pKuw8uUPhQDkVhaL/5BUkKwsx1ssdL8ENqNa39D0fz8CPqMIxVTkFb0MZ6ozRLuAj3g6
         jznGL29DZ6RHFFatLTXTXqQgjvO53A7AgZchirb9YNHTeaYfk1kYRo3eXP1+eJlTl/gW
         Bucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331496; x=1797936296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=ikD3nYx23ApJtDkFAkaTvjkYkNBP/r1/8CBjkMtxgclnz7J/gtjMcgMPklROHMbD0y
         dXBqmA1p1jNlAyl7GwmOr5NKmNok0I/+oCJHNk1KIrMhyKk7eUHYg3OCnhAOV40AbEei
         gfP9kX3RBotI0VPl7z3cSFWbaaMAfe2RPfYTGgnzWPY7C/0eNYRPyPWnr9Ey8Ved67ex
         s6YvLUTHTvGTyiyGUR1jnaWiLXRmP6qYcWSC1hWOmc9yRxTXFvi64vSxTG8zuJobNcAs
         w0ITRUsBy0a39ZRlCPgTvmirWm/Vr7Xv67cjmkb8JRn14V/PkrtGIjzosT//pQDpv1yi
         8Fsg==
X-Forwarded-Encrypted: i=1; AL+hErEPINXR7g5PYqPu7jUGJ5bne58S7Qzjv+iDgInFbguhhMQSwzAvdf69sIviUmN9Zhs9vRMZp7d7GL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsz46LLX6rhzOv9/Zh/TCjLirhDcmY++uJtece7hE/lEdaja/g
	bkLYzCvYdMziWkHWnWZbGyUTOlCxlotqDi7rsWmkS+uBFP4yGIIuRMEosByF0XI=
X-Gm-Gg: AZFdTZdNAXv5KLxgAuSIPWD9Tfu0TdMpititng3QpoEaHdZtRD9MxT3hXw5QzJxpA/n
	3TjnjQpR/joCo4b41KJ3qHGBwrgpA5pQke6gPKSU+WZ2/jgiVkl2JoBv4wzRTBsQ+9H3a9HnEss
	W9iiAYadrdnHogRXzl7vAc2TbUFkt6o17I+bu3cXbHyN+xeeNP/yIBRY3ziSGQE1p+wK9ZaOMs+
	9eNm3jatPKuLN7xroBSTj8bHVY8+eVpk9mtiqqGCuroT77bWcUqIfYzKfzle9NLlqP4ewUdTWJA
	nEEdCjpelUjjvya2thZCqTr2Px6kfoXJz81OombnyveqawIwzMFjQdWK3YPpKjpc2UnIWiyBSS0
	0HN1edKIVc0VifNZnBdkr/nmdhu1iT5NV7oYLeHkm5AwW4+GAD/pISK3QHdey7i0Ix6gfXR2DKd
	9aJ6fkp1nTWOntzUwkrxgvRkXsT78gS6Jnkpjo4Gmm0vrxv+W69DAQV+ix/e8ivGMmiRQ4PFWx6
	sIil1VCfVlpqlKX6x1s729ov0JZwikSbUbiemq1fmrVlcpknQ07RbJJ0ms8fIBz0a3M7HQLmF4/
	FKUYcXNlk6wzpliS/tnKUKUkYfwkMYJpD8ywK7rMvLXdbDIPUL0/9bbQCIIzN30UcjKDyIFv/sM
	M3+AF1gLa5Q/yF7bk4n7kP07gltlBPcIQd6bcvBd1
X-Received: by 2002:adf:e18b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e9259c7b94mr2753526f8f.57.1797331496139;
        Tue, 15 Dec 2026 02:44:56 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2566626f8f.33.2026.12.15.02.44.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:44:55 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: andi.shyti@kernel.org,
	niklas.soderlund+renesas@ragnatech.se,
	linux-i2c@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing bounce buffer in sh_mobile_xfer()
Date: Tue, 15 Dec 2026 11:44:51 +0100
Message-ID: <20261215104452.11273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209170434.GU12361@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org> <20261208163248.1658285-4-lee@kernel.org> <axmF0oMsCPJ5B_12@shikoro> <20261209170434.GU12361@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lee, Wolfram,

On Wed, Dec 09, 2026 at 05:46:15PM +0100, Wolfram Sang wrote:
> > @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
> >  					pd->sr & (ICSR_TACK | SW_DONE),
> >  					pd->adap.timeout);
> >
> > +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> > +				sh_mobile_i2c_cleanup_dma(pd, true);
> > +
>
> Hmm, instead of handling all these corner cases when to do cleanup, why
> not move i2c_put_dma_safe_msg_buf() to a later point when we know that
> the cleanup has definitely been done?

I was looking at this same bug recently and Andi pointed me to this
thread.

+1 to Wolfram's suggestion to move the cleanup and
i2c_put_dma_safe_msg_buf() after poll_busy()/poll_dte(). If
wait_event_timeout() returns early on ICSR_TACK with time_left > 0 (and
SW_DONE not set), calling sh_mobile_i2c_cleanup_dma(pd, true) before
poll_busy()/poll_dte() terminates DMA and resets pd->dma_direction to
DMA_NONE while ICCR_ICE and ICIC interrupts are still enabled during the
poll loop. Any WAIT interrupt firing during that window sees
pd->dma_direction == DMA_NONE in sh_mobile_i2c_isr() and falls back into
the PIO handlers on pd->msg->buf (or if ICIC_TDMAE/ICIC_RDMAE stays set
and masks WAIT interrupts, OP_TX_STOP/OP_RX_STOP is never issued and
poll_busy() spins until -ETIMEDOUT instead of returning -ENXIO).

One thing to watch out for when moving i2c_put_dma_safe_msg_buf() after
poll_busy()/poll_dte() is that sh_mobile_i2c_cleanup_dma(pd, true) also
has to run there, not just under !time_left. Otherwise an early
ICSR_TACK wakeup with time_left > 0 skips !time_left, fails in
poll_busy() with -ENXIO, and still frees pd->dma_buf without terminating
or unmapping DMA.

Also, if we drop sh_mobile_i2c_cleanup_dma(pd, false) from
sh_mobile_i2c_dma_callback() and always unmap in sh_mobile_xfer()
(checking !pd->stop_after_dma under pd->lock before calling
dmaengine_terminate_sync()), only the transfer thread ever touches
pd->dma_direction. That avoids the callback race on pd->dma_direction
altogether without adding dmaengine_terminate_sync() overhead to normal
transfers, e.g.:

		if (!time_left)
			err = -ETIMEDOUT;
		else if (pd->send_stop)
			err = poll_busy(pd);
		else
			err = poll_dte(pd);

		if (!pd->atomic_xfer) {
			if (pd->dma_direction != DMA_NONE)
				sh_mobile_i2c_cleanup_dma(pd, true);

			/* 'stop_after_dma' tells if DMA xfer was complete */
			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
						 pd->stop_after_dma && !err);
		}

		if (err < 0)
			break;

Thanks,
Gianfranco
