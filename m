Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155063;
	b=NtFXAAO7V71bTUlbWcyV6dtOBtP4Vnf/N91h24FWk+E2NgCFz8VKrz8ch7B7lLBQ1DjV
	 xAFhydiTUdqUlVw5MEBQSs+nRDWJ/kFkxVOiGRC5xYXuU2KHkPlWGiKehAMpgmTNjMdck
	 vg/IF/B0/w1M18n0Un8i70b1gZYl2wz9L78M6iltorNKNBGi3hSxq4Yj5wAChlAoir8on
	 Eqf+cOt7Md8U3N/lA7ytizJPzIjEoXALJhY59N8fo/ViIc/z9fXMzUAclTABSrOkMae4O
	 jk4525YOa0F0OzBHBfkQ5Z7CALjVSUSUDUfZ1nNvg4yWM23mldd1qHdby1nizn/t09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155063;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZbFc2/0q/kWSynYNDLu3W6SFZ5lxUi0ya4gjj/BKvPA=;
	b=fjiqirwaPi0J3puFLjWYzRhswgak15+vs/qND09tIg4QmmauL8sfikn7z3uwtVcxOyWQ
	 AlP0Pwd84q2aNxHFU95wDgYCECSXVGd9XRjAYFLWm27To9x0aXpOI1gWdjq7YRV1BOZUu
	 O8PzmaSE2SkYgR9GU+iX7ItUrMRHu75wAL3fJzuZSAlxZ01BXykqj4wLt8YNQnoo1RqoL
	 HT1Er9kfb/JIg3cQR0jcBg0kmm1TPsqRkfwy0M2x+BVKrLvX2lnbK8TVFin9iy/q+f14O
	 Ug+mg6xtF3aSoTdVdAUa1QZLhTPjupWEoK4uUKwwd25eiHsDNHP+PI6C8TQjzzE3TqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HIYmP/ME";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8630C606A31A;
	Thu, 24 Dec 2026 23:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIYmP/ME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6630E1F000DA;
	Thu, 24 Dec 2026 23:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155063;
	bh=ZbFc2/0q/kWSynYNDLu3W6SFZ5lxUi0ya4gjj/BKvPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIYmP/ME8K/M4+5d/1LBMOtiC1uLu8dQ4noa/CbRQgHXmlN0pH7Fz8i0hsU0gDC99
	 CStBXtja34ig+YINYk/SaNCKw6EMN1yhQD8YiMPS5S9Q4cFKOlLsDH97ULyACBQQzE
	 dfxH0Pnpw+Y7CqMrI9m5JbycYT+RWxtYvVsNwvYwVFmPSS4G2vphpX9ogOZJNV828c
	 ukkRUE6oBTXMoLT4mHccuH7BmbjTw/CuCQdfYSPw9Cl1BiVd0A9upqZISrdUPdDpS3
	 SonXBPuQXYara1QLqaC34BCvsAmws6/4Wif+Ho5Iq5SQ8aL2TmNEw6bSH8boRXHfD4
	 rUUbzO42j7vQw==
Date: Fri, 25 Dec 2026 00:30:59 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Michal Simek <michal.simek@amd.com>, 
	Manikanta Guntupalli <manikanta.guntupalli@amd.com>, linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: cadence: fix clk disable/unprepare underflow
 warning on remove
Message-ID: <ay2qDhZIHgz_f3Pk@zenone.zhora.eu>
References: <20260918164500.2726242-1-congnt264@gmail.com>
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
In-Reply-To: <20260918164500.2726242-1-congnt264@gmail.com>

Hi Cong,

On Fri, Sep 18, 2026 at 11:45:00PM +0700, Cong Nguyen wrote:
> cdns_i2c_probe() enables id->clk via devm_clk_get_enabled(), which
> auto-disables/unprepares it on unbind. Runtime PM autosuspend
> separately enables/disables the same clock as the device idles and
> wakes. remove() never forces the device back active first -- if it's
> runtime-suspended at removal (routine after any idle period, not a
> rare race), the devm cleanup then disables an already-disabled clock,
> hitting the "already disabled"/"already unprepared" WARN().
> 
> i2c-imx.c has the identical shape and already gets this right:
> pm_runtime_get_sync() first, balanced with pm_runtime_put_noidle()
> before the final disable. Apply the same fix here.

I reworded the commit log a bit as the driver core already
resumes the device before removal. The issue can still occur,
for example, when the autosuspend delay is zero.

> Fixes: 3d36dd1161ca ("i2c: cadence: Simplify using devm_clk_get_enabled()")

I think this commit is a proper fix reference:

Fixes: db3fad841d9b ("i2c: cadence: Fix power management order of operations")

> Assisted-by: LLM

This tag is not required anymore.

> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  drivers/i2c/busses/i2c-cadence.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
> index da8770182a18..d0919593456b 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c
> @@ -1625,14 +1625,21 @@ static int cdns_i2c_probe(struct platform_device *pdev)
>  static void cdns_i2c_remove(struct platform_device *pdev)
>  {
>  	struct cdns_i2c *id = platform_get_drvdata(pdev);
> +	int ret;
> +
> +	ret = pm_runtime_get_sync(&pdev->dev);
> +	if (ret < 0)
> +		dev_err(&pdev->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
>  
> -	pm_runtime_disable(&pdev->dev);
> -	pm_runtime_set_suspended(&pdev->dev);
>  	pm_runtime_dont_use_autosuspend(&pdev->dev);
>  
>  	i2c_del_adapter(&id->adap);
>  	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
>  	reset_control_assert(id->reset);
> +
> +	pm_runtime_put_noidle(&pdev->dev);
> +	pm_runtime_disable(&pdev->dev);

The two above need to be swapped.

I applied in i2c/i2c your patch with the changes I suggested.

Thanks,
Andi

> +	pm_runtime_set_suspended(&pdev->dev);
>  }
>  
>  /**
> -- 
> 2.25.1
> 
