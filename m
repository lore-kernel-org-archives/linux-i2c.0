Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225724;
	b=lCt73ADscLz0sxlQyKp90kKY6TJ2MfPDiO2a600pdpMpn7musm6ZhEP8hzI8Eoyzc5a+
	 lTJZrzWMqy3Q25vfBLnsVlgqEUXqR8Rs5zJXbDuwUgqyh0QSCWhFQuvJsJ3SnYABtG+6m
	 BnjKPom+6w343Uv2LIO0M0EPN+IIwNFnwFLUqXNXJoG6yIoN0WjM12O+wb2AZ2C4VpmdS
	 TC6JNatiOqIPt13Pj8TFo8LV16Pgo7UWbca3z64Xgw6wsw2PvJNJr7nkrCD/O4zqY9GG4
	 bwJ+/YFFNNCpHgrS/J9eKZrisiF5L1cdW8R3RF853ySfOxqJzhpSWtCVD1I2FYnvsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225724;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=srmaGQVLeVqB+PrjtA6yHo64E0DKhtvjDu4amJIxy6A=;
	b=GIjzcSNLjiBF7x+A/v6JvO/seJBUccp4JnxGe/uq7S7dDKnAQvrY+uQ9OtJHGHK1Enhr
	 Nf8jK2O06EhotsXMpuMNmy42S9g7skQXS95vN4Uj5ya1+hyWAe1xhPcRizq4fG9+jA4G7
	 uRA2vJFMqmnt9RRbkn3B9YjcMgfQNqSjpfhXgiYVIg3wPDmuDej4jhKxr5XTjxl31IDyX
	 mHIaYDIZIja4/Axo4iIlskQGyKiAE2YXe9tERhNXKT6U4YudRPMjLAGYtwERxI+zruVbT
	 kX+yL47EWba+RxJchszTPvLOEtSiMjvSeAglumL+XO5eTRdLBdeMH5mYAi9eQkxq1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH+AJA3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C179606A337;
	Wed,  2 Dec 2026 15:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH+AJA3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173441F00926;
	Wed,  2 Dec 2026 15:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225723;
	bh=srmaGQVLeVqB+PrjtA6yHo64E0DKhtvjDu4amJIxy6A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dH+AJA3ftkFsY87qtIXxniseHc4rnTRsYlOrDtcgKSTCrCU/b8RAx2eatfKz2teGj
	 +y3txfLXDMyBmbjh6gZ4uLsPyBX4uBUdmC3ERZonur/SuHDbhZohl2/BDzfVgskkSU
	 NL7voXFCMGsKBUCAZM92QA0WjKbtPktnZfGGmwwZIGThoe4PD6WgAkp+s6hb6Ih7lU
	 lPERr5rbE4LW9AnP/rEek9yQDLG4ybOF5jH4ovBopLMmV9DoW8x/DlHC8F+2DOljW2
	 y1JmRBgYwetYGYJO1lgY6Tik/gB1AxNc95lMNmpByXJ3uBZRsPlkLn/BeiZ5AOi+Lo
	 kH7qSvD4igpUw==
Date: Wed, 2 Dec 2026 16:35:21 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: altera: remove clients before disabling the clock
Message-ID: <axA6qypvYQMjWg1s@zenone.zhora.eu>
References: <tencent_515A9547F54F45A59027BA654E298091BF08@qq.com>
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
In-Reply-To: <tencent_515A9547F54F45A59027BA654E298091BF08@qq.com>

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:43:02PM +0400, Jiawen Liu wrote:
> altr_i2c_remove() disables the controller input clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks can issue SMBus transfers. For example,
> bh1750 sends a power-down command during removal.
> 
> Those transfers access Altera controller registers and wait for transfer
> interrupts, which can fail after the clock has been gated. Remove the
> adapter while its transfer resources are still available, then disable
> the clock.
> 
> Fixes: 0560ad576268 ("i2c: altera: Add Altera I2C Controller driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

please group similar patches in a series.                        
                                                                 
Andi
