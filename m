Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948797;
	b=h+4WU5D5ptYP7zkeTOsp2PMlY93i+3JV64hKlk86m1+jvKZIo11hAnxJNhvF9dGj/lhc
	 eanekU4RSNIZo2NJSaGsrgtCmE5+rm3nuFFw6zlA+DkkTL8XpO7+5jFTY8WgTbPNE/RtT
	 w76jbTPuNkbELpUm0Z55lINwE8X1sItRQ/K869JE3+bODXdtbaf8r7N8Ce8YRmIqdeF7X
	 /bcow/hoVaxx3swXuZH2yHVYb9LxBbhP0mvg3XvsDmUu2UxGQFjgKaNGEMrqli1QN3Ei7
	 q6olMEMcaqqjxL3UkuzZ4rgaEKUGzGIpbuFdVm9LmDQtwC0rkBUrQ+QaEY33fKtT1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SLSe23vjPLP/G5X5R5VVuOcO7zBGwNYoV3qYuNQHwuQ=;
	b=IekbxhnI8z8ogb2Hc/1M7L3SGjWdvXYlWRYPizW2vV4lLEXwxn67ihtvpmeg0LyaR+F1
	 iZEvqZ4I0rY48eCQNSMoqGH4AGnp2Th6Ljk0TmMr/8ZJoRGfnFKiVAOEhUI9UmZ5M5GBt
	 4hpFZfdGCNcEdNuE3b2lbJDCGsrWzGR9/8vPAFLFpUIveeNJV3FdQV/Okoid7YPGfcAsx
	 q8ImjNBIWkTv+J5tkQY3zbiTzBwCnMlMBZklfk2U/KnEfrXs4GW4UO/KZFDbYRntaNcCq
	 6mVlwO91Gvf9e5ERREkT58ya3xwAjGar7fRzuqdar0kw0Q3592+q7czluCQjaGdTqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohhoqTiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470A0606A31A;
	Fri, 11 Dec 2026 00:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohhoqTiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF6B1F0093B;
	Fri, 11 Dec 2026 00:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796948796;
	bh=SLSe23vjPLP/G5X5R5VVuOcO7zBGwNYoV3qYuNQHwuQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ohhoqTiDf6TMtf4aPmh/ulQTRHl8yg/y9zB7dRv7fExUA5ILauhX3W13nGP3cAEmf
	 1m3E0cHj5JWgRD8oJFQ+AdImKUK+99OB++BaTDR64eryUKE7YWcALFm2sdZ/x147AW
	 BzTymvml2zApy531GPK2TnpvjO/HPQyNpCvK04tOGMUVRsV472JLbmVaX48EhfkWh0
	 t2MMqk68xhF8yKlsz2/o9jp1jH1QykrY0F8e3OMacWEOIbA9fh2BiMH5iYsny1ihgD
	 bgpa83NXt//IBrw0KCUJBBtC+4KSN29VbpXbUtFUyOK5XF/9yyAaHp1eiorAcdTuIL
	 XOo7WgB8UlEpQ==
Date: Fri, 11 Dec 2026 01:26:33 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	peda@lysator.liu.se, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, vikash.bansal@nxp.com, priyanka.jain@nxp.com
Subject: Re: [PATCH v3 2/2] i2c: mux: Add NXP PCA9641 I2C bus master arbiter
 driver
Message-ID: <axtBr8CjsZxN4G4O@zenone.zhora.eu>
References: <20261127093013.2857245-1-shivprakash.gupta@nxp.com>
 <20261127093013.2857245-3-shivprakash.gupta@nxp.com>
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
In-Reply-To: <20261127093013.2857245-3-shivprakash.gupta@nxp.com>

Hi Shiv,

looks good, just a few things.

> +#define PCA9641_INTS_BUS_LOST	BIT(1)
> +#define PCA9641_INTS_LOCK_GRANT	BIT(2)
> +#define PCA9641_INTS_ARB	(PCA9641_INTS_BUS_LOST | PCA9641_INTS_LOCK_GRANT)
> +#define PCA9641_MSK_ALL		0x7f

GENMASK(6, 0)

> +#define PCA9641_MSK_GRANT_ONLY	(PCA9641_MSK_ALL & ~PCA9641_INTS_LOCK_GRANT)

...

> +	if (data->irq > 0) {
> +		pca9641_irq_start(data);
> +		irq_armed = true;
> +		/* Arm before requesting ownership; BUS_LOST remains masked. */
> +		data->irq_cleanup_pending = true;
> +		ret = pca9641_reg_write(client, PCA9641_INT_MSK,
> +					PCA9641_MSK_GRANT_ONLY);
> +		if (ret)
> +			goto stop_irq;
> +	}
> +

Please, put from here...

> +	deadline = ktime_add_ms(ktime_get(),
> +				jiffies_to_msecs(max(1, client->adapter->timeout)));
> +	/* Clear optional disconnect, priority and initialization controls. */
> +	data->release_pending = true;
> +	ret = pca9641_reg_write(client, PCA9641_CONTR, PCA9641_CTL_LOCK_REQ);
> +	if (!ret)
> +		ret = pca9641_wait_grant(data, deadline, irq_armed);

... to here under "if (!ret)" and get rid of...

> +
> +stop_irq:

... this ugly "stop_irq:" label.

> +	if (irq_armed) {
> +		pca9641_irq_stop(data);
> +		cleanup_ret = pca9641_mask_irqs(data);
> +		if (cleanup_ret) {

...

> +static int pca9641_probe(struct i2c_client *client)
> +{
> +	struct i2c_adapter *adap = client->adapter;
> +	struct i2c_mux_core *muxc;
> +	int id, ret, release_ret;
> +	struct pca9641 *data;
> +
> +	if (client->irq == -EPROBE_DEFER)
> +		return -EPROBE_DEFER;

This is not necessary, the core already handles this.

Thanks,
Andi

> +
