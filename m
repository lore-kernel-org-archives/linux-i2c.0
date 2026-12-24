Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114357;
	b=eIP6emVrlQwGl77nSl4QZM4sT+HiaTpBKK3pNhfvosR3BvJZzEYbBWgDHFu/GEHzJnfd
	 MXBjAoYr8Q/Uekiw59Cz1zqg2phCi8UDHIhW8myIYDrq2ocR5GMoyCSsP07sleCQTn4rt
	 akUiq87ZkXlpUCnlcvRDaM9ngG7QqQAhuFdyhrPaKnTyk+KVsoZMFE2hr2H44xsN8N3fI
	 hlcK2jgHlOkRoypbYTJhIjybck6jR0cXRBiKOCkG8oIzf8iPM+r3rkpD+jzANB5Zmn6ug
	 eH3qx6ZoVwK/ShuSXLUIiYBuQKXU3U593d08dYRuC/7yppe525ZfQt4pHOGt/2RvDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114357;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OlOsVEHgnLWqSnFtF6SnZUt0AkH4PdaLOOXJbjW2NNA=;
	b=n7ErOIKWRCOy2cbnUKn3ZJQ/AYRr+JAad8xAWQv0siysZia1mM4XQEkfWkwPNCPH68f8
	 9yHZc/W47ftyZRPe3H9ypcLEJC6mHUGqQA2TwfYt93YoZOUw6PFE4Ezow3vt2Hje28Hw/
	 +DKNtlv5HM1aF3eczQXXELBYLNfPDJFjpNUHYYOczUBD6uJPTaqgmADMkWrUnGOH8C24P
	 pbXT2WYH8nfdlr4n/HyKaDFdlY2t9kbJTLb1dbVCcMUBo/OTAhe2tbvd4LBl45+vVTyVg
	 9RTjulozeNC3A3v8kfLNu6rRHPTmGCdrPrJ+fhsoKkHhlh7SvoTICucAnnyNVWdiXKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8u63njp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9C0606A31A;
	Thu, 24 Dec 2026 12:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8u63njp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292591F000D9;
	Thu, 24 Dec 2026 12:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114357;
	bh=OlOsVEHgnLWqSnFtF6SnZUt0AkH4PdaLOOXJbjW2NNA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U8u63njpN9nU0vhgaHOLm3xlfY/Da5RQfTm7r3u+zkwVMRfjkaiQEG0bi7Z6dpmeE
	 m8tN9gJIA15UquvG7kVUdgmMNafBQJQQ9l40A6zCiRD6DYAopSCLsNmkAfdgi4LoEI
	 cdvXGegibckQxtMiz959iUMNnjiMCsoqh4g8UxLBkFwC6o5UeFmwOPPMa7RUxp1eTk
	 guMamLacsyMudDuqZkbU1iOi7tHi+bLyZuqKh62aB9YUb4IDSMQ3BjTAdxL8Hqy+kA
	 WupVLQw52GbRggQolW9cLgjVf7lmZdyXEYtsZGIfQ/t6kWTGjMWQ574KDVOirSSSyP
	 0LYYjOF1i4jIw==
Date: Thu, 24 Dec 2026 13:12:32 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: ldewangan@nvidia.com, digetx@gmail.com, thierry.reding@kernel.org, 
	jonathanh@nvidia.com, akhilrajeev@nvidia.com, kkartik@nvidia.com, 
	linux-i2c@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v2] i2c: tegra: Fix HS mode clock calculations
Message-ID: <ay0IFWs-WAvxpvJ5@zenone.zhora.eu>
References: <20261126051207.3099199-1-jiangtianfeng@linux.alibaba.com>
 <20261127014842.412581-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261127014842.412581-1-jiangtianfeng@linux.alibaba.com>

Hi Jiangtian,

Sorry for the late reply and thanks for the changelog you sent in
your next reply.

First of all, please don't send subsequent versions using
--in-reply-to to reference the previous version. Otherwise, there
is a good chance the patch will be missed.

On Fri, Nov 27, 2026 at 09:48:33AM +0800, Jiangtian Feng wrote:
> The HS mode support overwrites the selected non-HS tlow/thigh values with
> HS timing before calculating clk_multiplier. This makes Standard, Fast and
> Fast+ modes use HS timing with a non-HS divisor, while HS mode still uses
> the non-HS divisor. The resulting div-clk is incorrect and can produce an
> out-of-spec SCL frequency or make clk_set_rate() fail.
> 
> Calculate the non-HS multiplier before writing the HS registers. For an
> actual HS request, use the HS timing and clk_divisor_hs_mode; other modes
> retain their calibrated timing and divisors.
> 
> Keep non_hs_mode unchanged. Akhil provided the intended clock
> configurations which keep the master code within the Fast-mode limit:
> Tegra256 uses a fixed 208MHz clock, resulting in 400kHz with the default
> Fast divisor, and Tegra264 uses 202.5MHz/3 = 50.625MHz, resulting in
> about 383.5kHz. These are platform configuration values, not measurements
> from this submission.


Please just write something like:

Keep the non_hs_mode divisor unchanged, as it is calibrated to
ensure that the master code is transmitted within the Fast-mode
frequency limit.

> Suggested-by: Akhil R <akhilrajeev@nvidia.com>
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix
> and arithmetic model, and draft this description.
> Fixes: 978b3ccbbac3 ("i2c: tegra: Add HS mode support")
> Link: https://lore.kernel.org/linux-i2c/20261126121713.57082-1-akhilrajeev@nvidia.com/
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

The tag section is a bit messy. Let's get it right:

1. Don't leave blank lines between tags.
2. Remove the Link: tag. It points to a reply. If there is
   anything relevant in that reply, mention it in the commit log
   instead.
3. Don't credit AI in the tag section anymore.

On top of that, I need an Ack from Akhil, considering that this
patch supersedes his original submission[*].

[*] https://patchwork.ozlabs.org/project/linux-i2c/patch/20261110162300.3834584-1-akhilrajeev@nvidia.com/

> ---
>  drivers/i2c/busses/i2c-tegra.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-tegra.c b/drivers/i2c/busses/i2c-tegra.c
> index a81ff2c339f2..a63beb06fa10 100644
> --- a/drivers/i2c/busses/i2c-tegra.c
> +++ b/drivers/i2c/busses/i2c-tegra.c
> @@ -976,8 +976,11 @@ static int tegra_i2c_init(struct tegra_i2c_dev *i2c_dev)
>  	if (i2c_dev->hw->has_interface_timing_reg && tsu_thd)
>  		i2c_writel(i2c_dev, tsu_thd, i2c_dev->hw->regs->interface_timing_1);
>  
> +	clk_multiplier = (tlow + thigh + 2) * (non_hs_mode + 1);
> +
>  	/* Write HS mode registers. These will get used only for HS mode*/
> -	if (i2c_dev->hw->enable_hs_mode_support) {
> +	if (i2c_dev->hw->enable_hs_mode_support &&
> +	    t->bus_freq_hz > I2C_MAX_FAST_MODE_PLUS_FREQ) {

With this second condition, the first one becomes redundant,
because t->bus_freq_hz can only exceed
I2C_MAX_FAST_MODE_PLUS_FREQ when
i2c_dev->hw->enable_hs_mode_support is true.

Perhaps you could clarify this in a comment above the condition.

Thanks,
Andi

>  		tlow = i2c_dev->hw->tlow_hs_mode;
>  		thigh = i2c_dev->hw->thigh_hs_mode;
>  		tsu_thd = i2c_dev->hw->setup_hold_time_hs_mode;
> @@ -986,9 +989,10 @@ static int tegra_i2c_init(struct tegra_i2c_dev *i2c_dev)
>  			FIELD_PREP(I2C_HS_INTERFACE_TIMING_TLOW, tlow);
>  		i2c_writel(i2c_dev, val, i2c_dev->hw->regs->hs_interface_timing_0);
>  		i2c_writel(i2c_dev, tsu_thd, i2c_dev->hw->regs->hs_interface_timing_1);
> -	}
>  
> -	clk_multiplier = (tlow + thigh + 2) * (non_hs_mode + 1);
> +		clk_multiplier = (tlow + thigh + 2) *
> +				 (i2c_dev->hw->clk_divisor_hs_mode + 1);
> +	}
>  
>  	err = clk_set_rate(i2c_dev->div_clk,
>  			   t->bus_freq_hz * clk_multiplier);
> -- 
> 2.47.3
> 
