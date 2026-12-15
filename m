Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370020;
	b=CT/8bO5yiu7H0EFJW1kbg2o7ks8wtbWlB+H8Olu8GtEhAlMLVdjFq2HLe2EDjDY+uosx
	 b4nYwnfhdt/moYsjv06GebpJSN1CN90DsMDQf5Vw8Iyu0lUKu0cptFm+3T6MNwl1rkrr9
	 FSOpOBZ0mnD8vLCw63yIulf10+1tU9x2whsLgq3daM5n5FzKdELghpRFXmvyxn5GG5rfY
	 0ooNDYZYwJd384G97aNGBtxGGqiBw/F67k+mL2kf4iv4HjRhhEBMC+c6/+IHr137S0GZI
	 hGF6oKFI49oXVfnO5ehILYN8RxxKMUsIxWnVRT2jf+TeoFrwohQPFWRGg247fSexSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370020;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RHeBqnKUNtrj/8aJHGEMCc9jQBJuBpucJ/2dqxyMvlU=;
	b=t60Us12nMv1htDn+pIIiyjQNAPKba+mul5ULka8Hwm6XEpskpK3A0B2XXkyN2Jv5REg6
	 PI7aHRc92+nMDYAdi/9ItP5ekh7ZEn1RnvyO+djP8m9ETvzHs/PmJ/JHxbcRbqppKwIJf
	 zusI8Sko3y3OAKfcqeFGabEg2O/yC7iw4i1qYFKhhvoZ06kEjiirXXaQjkjkI3WUh13Yy
	 aEmlqfq/rPbiQtgkVVgnpQtLQrouCQ6EG0tpT+Xi6xT56swWb5RK5xxTtWINTXaYh04YB
	 QsaqTIzlJD28bWIUoA38mLoaZwi0bquJVfPhc68aL0xsGBK9zgVeRtVcyXWFVc+APmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Hkwx21Hw;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F0D606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 21:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Hkwx21Hw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=RHeB
	qnKUNtrj/8aJHGEMCc9jQBJuBpucJ/2dqxyMvlU=; b=Hkwx21HwmB9L851K/vf7
	KyVKefXh+eYtKODw95fcNU45sofN+E/yW+e7OIRdFNp0U6r59nxQe4oOTwhXVWfj
	cRgvIv+d6kFIyHehhlDb10L2gjiFZSzMFd5kVCi6qADAbQ9lHXJO83Q0vk3xZVQv
	ONd9AxM178XRnFwEYdicGAlMfzJP58+Hp0BL3yLrG9638HTX0kcc5MXNndJtr3CN
	U299J0wai0+dvJCf8HB3+U8/jOjApAYjwYL9g4NP4EfiaTsnUdd7nMohNFUrQdX5
	1zTdw+cldZ2PPsbQ4zf40+GRcBKpeaff++Kc6KlYEGNTUTXW7ECLwiLYLSQrjEU9
	7Q==
Received: (qmail 776847 invoked from network); 15 Dec 2026 22:26:54 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:26:54 +0100
X-UD-Smtp-Session: l3s3148p1@gxQ80bJihrgujnuH
Date: Tue, 15 Dec 2026 22:26:54 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayGwnoIZA94appxy@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>


> +struct i2c_bus_ops {
> +	int (*set_clk_freq)(struct i2c_adapter *adap, u32 clock_Hz);
> +};

I was wondering about the seperate struct but thanks to your excellent
cover-letter, I understand now. We can keep it. Maybe it can be
reafctored away in the future, but for now it is okay.

>  /**
>   * struct i2c_bus_recovery_info - I2C bus recovery information
>   * @recover_bus: Recover routine. Either pass driver's recover_bus() routine, or
> @@ -744,6 +753,7 @@ struct i2c_adapter_quirks {
>  /*
>   * i2c_adapter is the structure used to identify a physical i2c bus along
>   * with the access algorithms necessary to access it.
> + *

Unrelated and unneeded change?

>   */
>  struct i2c_adapter {
>  	struct module *owner;
> @@ -760,6 +770,7 @@ struct i2c_adapter {
>  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
>  	int user_timeout;		/* I2C_TIMEOUT ioctl value in jiffies */
>  #endif
> +	u32 clock_Hz;			/* bus clock speed */

If the comment needs to explain the variable, then the variable name can
probably be improved. I think this is the case here. 'clock' can mean a
lot of things, what about 'bus_speed_hz'? I know that DT uses
'clock-frequency' but I was never happy with that name. It sadly was
already defined back then. I also understand that this rename will be
quite intrusive to your patches because some local variables later are
also named "clock". But I think it will make maintenance in the future
easier.

>  	int retries;
>  	struct device dev;		/* the adapter device */
>  	unsigned long locked_flags;	/* owned by the I2C core */
> @@ -774,6 +785,7 @@ struct i2c_adapter {
>  	struct list_head userspace_clients;
>  
>  	struct i2c_bus_recovery_info *bus_recovery_info;
> +	const struct i2c_bus_ops *bus_ops;
>  	const struct i2c_adapter_quirks *quirks;
>  
>  	struct irq_domain *host_notify_domain;
> 
> -- 
> 2.55.0
> 
