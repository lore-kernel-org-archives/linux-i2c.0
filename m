Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225705;
	b=GvA0L6savVlDnvlphWzIjJXZcvB6sPTa1KHid4+Fz5Xyw5vSEp2GvxRS1Qb2WqsCIvhM
	 EZbjs/kYR8o3UdYJgYIKz+gVOyJqVMfLtE8KEUQUU/VWs67Ksfwm0UW2NhLSb78RNDeX4
	 jBFU67jHPUhEHkRZ4dJ64/LVLMMfDu6VLq+38ObDV26TCLBp0te437Bm8ZkB5nSYtYVhb
	 Xmbiv781kMFt9v3ZVI3qCoHguFEV4jjz+bX0wGN9csDE1OepJ9KQOI2ybhpGJ2GkFR0LC
	 KSST4l5f8oKbHaQEnMmB61hWOjJiPgiqU2Me1AG3ZotuYfTwLPgclMeafKdLttMAskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225705;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=08LEPWykk5KfXMFEGBvUEl4o6hAHWYrWXI7omvi1YVU=;
	b=Gr3LqU0hoPByv7zfVEvapjDzyvPvA5z98IuVBvoHZH2HHvWoCZK09cdw4pB8lcuq2/o0
	 6uYoagubmZ3cZeo64S9rTGgn6tj6muVZ2i5+s7P7bviZVBUHSfjMmGqEOapwSyNQyG7bw
	 t0/mNTHAcO52TYJVXIkDl1qX2YUW7kc+GLOqIp0uQjavR3ug+eXbtE9xmtj8e09qIewj6
	 TCntr0RbXPEWl5sXghElrTKcTpjquiPtGb/p2kw7D6GYFbkisSdbNF5n1jrY794NzxX0Y
	 GMVlGOiDdjKDAAUcutngXdOmLQenqor987xAsmH86wXjiNnJjmdHcAdIXFx/ZJjrMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Rszl9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1982606A323;
	Wed,  2 Dec 2026 15:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Rszl9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA6C1F000C1;
	Wed,  2 Dec 2026 15:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225704;
	bh=08LEPWykk5KfXMFEGBvUEl4o6hAHWYrWXI7omvi1YVU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R+Rszl9diIjpSl1M90J9FvWXcDn0e/eMMnaQE+m6f5CrfhkB4rv/GCB3h+p+MqUsi
	 OB5wOioT/aKhTHEMls+egmaxIh31SauVYQQk5ZEFtWYg5au8om8/XRRI2o+tj81O0b
	 gJH1oYSUp+NnSg7MUVUyAiKYr56HViUNyDGFebYN91bSZLxxU4rMQEbvhe4eV7CajL
	 2MZ80m6EYDsSpKyHj1Gtt8JWEsyjzyFB1gSKkAbn38lxfLH/FVW0Ik9EtX1FKy1J2E
	 nou9AG+YZu2LKIKa+o9v1fCTt8UVwHtZwYCIf7inWPtHQbD4Z0PVtmg7ZV44TAB/60
	 1olX9EFpt+rWw==
Date: Wed, 2 Dec 2026 16:35:01 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: s3c2410: remove clients before unpreparing the clock
Message-ID: <axA6k5VnSoZaE_rM@zenone.zhora.eu>
References: <tencent_51A172B25EA8A804F25B77CF290D30F43705@qq.com>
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
In-Reply-To: <tencent_51A172B25EA8A804F25B77CF290D30F43705@qq.com>

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:45:25PM +0400, Jiawen Liu wrote:
> s3c24xx_i2c_remove() unprepares the controller clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, which can issue SMBus transfers through their existing client
> handle. For example, ina209 restores its configuration and calibration
> during removal.
> 
> The transfer path calls clk_enable(), which fails if this was the final
> clock preparation. Remove the adapter while its controller resources are
> still available, then release runtime PM and the clock preparation.
> 
> Fixes: 34e81ad5f0b6 ("i2c: s3c2410: fix ABBA deadlock by keeping clock prepared")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

please group similar patches in a series.

Andi
