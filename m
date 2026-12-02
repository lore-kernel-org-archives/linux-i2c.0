Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225745;
	b=E4CAIXifi1hrISjIZRs43aAkrBB2SFqb5JyQ/5ML/XCC22GC3jF2xzMzHQpsEXBDWjWx
	 gidRJFywNIMXdvAs+41RHR+q02NYdSx+xV6gFY/ZZoyybm7MBFIw7N1pvsUGezF69/VC1
	 4z9GhAxWmjHX9eayATs4Mi1oTmVNUEvd0QslcM+PBO2VGexByI6vBHJbZoHH/1jWR2cKV
	 ZQk+AYcb1eOPYxULT//qzICQJzT8O3uxkkvuy/tqlRmyF8hpjGhfZP14neHcmn48Mk4yn
	 Zt2pmE9kvvA50/0Wr4XWPL42S4vxRR1n+Mk15F4TIXuULGxna6a3BcQktf7sNohZJTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2oWtoKCP7r18wFusyRTh2z1aUZnVRnq7bx8ZQAsSEVw=;
	b=d4cNQeuan5cigCbpKC1KoohzS8g/QHgZ76GMRL4rCD+7mPhnHlafFEOCwbDR22mZenDl
	 NZCz5AAzN8Sly1kfmlA4yBgK+0QzpYmaa+Q45RtrkkuANaEMmUi4PVHhg6opXuOBw18Ut
	 ItxYMWyVZ6SRAu8/L9xlBs0InyJE1udNraDht55hmI97FD3AHUmoLsUwUS5qoQru1LLxh
	 GIPvHxnkdDVdinVSxaPs+Jb23HOjy/ncp6X7ZLxg7S4NtuEfFR7v/VclMVuA2SPjv+C66
	 aFfp9BobpGT+JGtAA/S42nV63V19Hayuhm8J8OVRaW2Zk51LPjVOXFQFcek5K12EouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJXFFOIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E59A606A32A;
	Wed,  2 Dec 2026 15:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJXFFOIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9EE1F0089F;
	Wed,  2 Dec 2026 15:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225743;
	bh=2oWtoKCP7r18wFusyRTh2z1aUZnVRnq7bx8ZQAsSEVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJXFFOIJQOsXLhyyxfARcSrBD6rv5VfJTu8t8Nh9CnvtxvKUMV8No7MlOMyErAssa
	 y2Rq9zExuscNntrpjcneMsQ+JcEavFK/C3dMEKkKcHjfLLRhO0LvE7c7lzZ+CGzrEt
	 gIDADqg5YOOxntPwnxPSVq0X/ECXZtDSqWcFNQCg3swn08Ofs3yDg5utc0IFBJNN4+
	 Rb867b415oCM4S5QyecbjR7BBdEwoNhVBLNsFftMp72Eit9TSdUp1wsHMHoWYZIjHx
	 MJ6XWCHZHTGOj9kaM/4+RoQP6r5ifNBeE/cNCuO6CA6x+QBf21TXSfSIcyE8VoJsi9
	 rv1gAlpQjxucQ==
Date: Wed, 2 Dec 2026 16:35:41 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-i2c@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: bcm2835: remove clients before releasing resources
Message-ID: <axA6v1Gar3Pm7NUa@zenone.zhora.eu>
References: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>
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
In-Reply-To: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:29:28PM +0400, Jiawen Liu wrote:
> bcm2835_i2c_remove() releases the exclusive clock-rate reservation,
> disables the bus clock, and frees the transfer IRQ before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks may issue I2C transfers. For example,
> ina209 restores its configuration and calibration during removal.
> 
> The transfer path waits for completion signaled by the IRQ handler that
> has already been freed, so cleanup times out and may access the controller
> with its bus clock disabled. Remove the adapter first, then release the
> resources after all clients have gone away.
> 
> Fixes: f3b54b9a066e ("i2c: add bcm2835 driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

please group similar patches in a series.

Andi
