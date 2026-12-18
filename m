Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594244;
	b=lhu+HZurcDK8CGfYDwYsrSg4EPJ8DqLTOP1q8tV16p6hS2siNQ4XGDH7ootqEsB9RjIH
	 0NqoZA6NgjIe1rRMQe/gL9pLcpFRgQxV35+7JLi3Nz+K2HjMHWEhHMKJtU7ungHeQVvI6
	 Sxl/2bVNbaPFSAOBeSAKc7QX1e7/nqnqoHUdGMI5T0hYWbCdDAH5ZQVxTMYZgGZCHBR2q
	 FPCPSVQyzWYc3mR9OAzBWlBdRjaQ9hZuQlLNxV4Q1D377TGNltpVjB7vmZNGInM16EDzL
	 S2O693SzXcKma6BTHXsNVfWHWsXHRFXAk2uHJ2kNs1qsJ6tZLoEmsPfvlY7Hwukqsgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TclJGIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=;
	b=S0U4YgJ1ZT443erNxltRRPRjCR+RbaDr9+9iZ+P2IHNSxr5c4zBFaD5vi6rfVW8kUiN+
	 e6bIDExfzg8cBrh3a/4GGIniqatMrCRpSmczTWKZx3/1f72kYHQwSxzh/QMh6A33PBHlN
	 53dLLwCMUUeB0jacSFs3ihAs17Uv90UZYVniNuh6pIOyW96Y8N5rOwhn187DPjAYp4B6P
	 QheGSCeD+oHICWHQxEUUi2Gwh6d1rDDD4zPCpzkUHzNte+K88gRyrPYSLSVM3amzbuoxo
	 Kb/rqaOl/2gRPJhDQgv3MDKsY4Q5hpweBOrPuZr+qHMYdJEYaR1nCJRjgZn1zch96xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G4o6l9Sl;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32C8606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G4o6l9Sl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=TclJ
	GIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=; b=G4o6l9Sl9Hu5aybSwLH5
	m+Bl3nV2RfXd7Ph6HotredFqdYfORnN2k8eoX5lRr90zbUYISgatgyJ2ZKNxEwcX
	S4kYPe2IhplD0/vZtP7ZBPT6/qLos2VHp/QPVLMFdosl5TUBseSeyS96zsvy1/U4
	4uL9KHzjLEF/TPcWlLkNYIT4ZPzq68TuPieHVfOAmRiyRjcps9VEedhUBfl/hSQ4
	BArg5UAV7KCo9fpwRtp3LCf3yK8iIr2fvIk6iOxKBNiMQERP5dguVgrIi41n8CpY
	9No0IMLf7cz90B+yDMelkxDGStQcCS0zn3zesT+yr/GTNVkoagE6oatMBy9PS3og
	qQ==
Received: (qmail 286755 invoked from network); 18 Dec 2026 12:44:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:44:01 +0100
X-UD-Smtp-Session: l3s3148p1@bnYvBudimKUujnuQ
Date: Fri, 18 Dec 2026 12:44:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 3/8] i2c: mux: add support for per channel bus
 frequency
Message-ID: <ayUcgIlNx6OusNv3@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>


> +static inline int
> +__i2c_adapter_set_clk_freq(struct i2c_adapter *adapter, u32 clock_Hz)
> +{
> +	int ret;
> +
> +	/* Nothing to do if the requested frequency is already set. */

Minor: I'd think this comment can go, the code is clear.

> +	if (adapter->clock_Hz == clock_Hz)
> +		return 0;
> +
> +	if (adapter->bus_ops && adapter->bus_ops->set_clk_freq) {
> +		ret = adapter->bus_ops->set_clk_freq(adapter, clock_Hz);
> +		if (ret < 0) {
> +			dev_err(&adapter->dev, "Could not set requested frequency (%uHz)\n",
> +				 clock_Hz);
> +			return ret;
> +		}
> +
> +		/* Everything is fine, update the clock_Hz to the new value. */
> +		clock_Hz = ret;

Changing function arguments is error prone. I'd suggest to avoid it.

> +	}
> +
> +	/*
> +	 * If the adapter is a root adapter without .set_clk_freq()
> +	 * implemented, this feature is not supported.
> +	 */
> +	if (!i2c_parent_is_i2c_adapter(adapter))
> +		return -EOPNOTSUPP;

This logic, I do not get. It looks to me that for every root adapter, we
bail out here? Even with -EOPNOTSUPP despite set_clk_freq() might have
been called before? Am I overlooking something?

