Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950941;
	b=EhVJKPSWyt702jIM5K1rgrKYqr9QaDmbdLAYuF1hn+WuCFS9nYI4sfVOrnb5GJr2tWbI
	 oQ1W85viTURYWvk1HPUCfDUIQTKljUfpvijNzHI0AFtvBN7tDNnB+q7ykzRUyr6KERhD1
	 LYrGuwAIWnSnurS8H3881mRKOU1Nutd7WjzVhG01lQoIsM7sMoKoSoq27ymVQ9D0VvjDJ
	 hYZy81FmDtd5WAdU7Vqjcx415NAz1hDwkhy9h71a/mKuAX5EP+37LcfK0aj11UIKm8UYI
	 CTYAot+ddzi362LbHaynFkrFFr5CoQ4EQC2T6h4CRSLErNUGSsN0QLtCyE2HsGH6V7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950941;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EyuEUV8DJf9tLxrdHI6DKSpU0LwXOV2HO485IPpEums=;
	b=SVp2+USjz3q+QIBHIRVX6YAde0T0+0hW9Eb9c35EP4JXDA7qwE/MCY3RB6eFc3iSfkHU
	 unghuakxfCLoeg7bWYJhw1P7Mj7hZCJ4+DJqrHgCcdIOHbm1pvPj28biZgvrYIuasF5Op
	 MBF/+2/qvLo9FKqpc0Y0kIgjKfkzC4KvulrDoEmfXnTYhVCvuFDZSMM7PBm3qkyfUZyaS
	 1960NIGYuOwxFcQR+vPZ3OpyTh6nUfI8nybLi0rm3FXhzpmNAa9qKfx9zSyXTP2bolSjM
	 MyniLXgJYLGXvxXHUj75P2jk1/5bu4bqMHcbEkgKMJaOu+gXWqwzAZSRqfD4BaNjGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzhU8Yhh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A08606A31A;
	Fri, 11 Dec 2026 01:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzhU8Yhh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D5C1F0092B;
	Fri, 11 Dec 2026 01:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950940;
	bh=EyuEUV8DJf9tLxrdHI6DKSpU0LwXOV2HO485IPpEums=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jzhU8YhhHlIft9FzBgeV5Gv1rPjEt90JxSPGJG1brwUzEIzFvlQuy3RVsOiggf7yD
	 soDleXvMZ9ObbMCzfyveU6Ltd18DgCMDxbjE5yO8j6DE75UcB7zLWg+NLem5vX4iT6
	 6RdFd8g6wVPk/XCYwCsnqtHHcglI5aqFJnazlm6j5EFbFmVmTMRcc6YxBKUW1DSSzM
	 uiVmQ2uWuni/FHkAoFdkuaNmeUpO6aSpfLIsNSh7BYvpRKYLbpLTiFK7bbvAbHKMUd
	 SvuL9VIaSKps+RdwKV1cvl6SYnzmC8iC9/lzwmEnDDDuedCUl/ghesn0Mv5gRJxHtt
	 kCfbzl175Bagg==
Date: Fri, 11 Dec 2026 02:02:17 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Junyi Zhao <junyi.zhao@amlogic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Xianwei Zhao <xianwei.zhaol@amlogic.com>, Junyi Zhao <junyi.zhaol@amlogic.com>, 
	Markus Elfring <Markus.Elfring@web.de>, linux-i2c@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 2/2] i2c: amlogic: Add Amlogic A9 I2C controller
 driver
Message-ID: <axtGamIxXCnKNNR-@zenone.zhora.eu>
References: <20261126-a9-i2c-v13-0-926e2072cc4f@amlogic.com>
 <20261126-a9-i2c-v13-2-926e2072cc4f@amlogic.com>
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
In-Reply-To: <20261126-a9-i2c-v13-2-926e2072cc4f@amlogic.com>

Hi Junyi,

...

> +static int aml_i2c_xfer_msg(struct aml_i2c *i2c, struct i2c_msg *msg, bool last)
> +{
> +	unsigned long time_left;
> +
> +	i2c->msg = msg;
> +	i2c->pos = 0;
> +	i2c->error = 0;
> +
> +	scoped_guard(spinlock_irqsave, &i2c->lock) {
> +		i2c->state = (msg->flags & I2C_M_RD) ? A9_STATE_READ : A9_STATE_WRITE;
> +		aml_i2c_prepare_xfer(i2c, A9_FIFO_FILL_FULL);
> +		reinit_completion(&i2c->done);
> +
> +		aml_i2c_set_mask(i2c, REG_CFG_BUS, BUS_NO_STOP, (last ? 0 : BUS_NO_STOP));
> +
> +		/* Start the transfer */
> +		aml_i2c_do_start(i2c, msg);
> +	}
> +
> +	time_left = msecs_to_jiffies(I2C_TIMEOUT_MS);

where is this 500ms timeout coming from? Looks a bit short to me,
if you consider a transfer of 4095 bytes might require a bit more
time. Please do the calculation properly.

> +	time_left = wait_for_completion_timeout(&i2c->done, time_left);

You can use here i2c_update_timeout().

> +	/*
> +	 * Protect access to i2c struct and registers from interrupt
> +	 * handlers triggered by a transfer terminated after the
> +	 * timeout period
> +	 */

...

> +static int aml_i2c_probe(struct platform_device *pdev)
> +{
> +	struct device_node *np = pdev->dev.of_node;
> +	struct aml_i2c *i2c;
> +	struct i2c_timings timings;
> +	int irq, ret;
> +
> +	i2c = devm_kzalloc(&pdev->dev, sizeof(struct aml_i2c), GFP_KERNEL);
> +	if (!i2c)
> +		return -ENOMEM;
> +
> +	i2c_parse_fw_timings(&pdev->dev, &timings, true);
> +	i2c->frequency = timings.bus_freq_hz;

we could check here for !i2c->frequency and either set a default
value or return EINVAL;

Andi
