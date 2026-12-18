Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582976;
	b=T+PA1AMfdmTGT1+IpxZv6nSKeesEmoa+OdnYL761T1n2Q9ULpZ2sIMQmhoIGo62u5tVf
	 WZ6IyKSmcE7qT8woe9k1HPXuD4anwcvgpdcuILxVY68uGNsL5IjTIxB9YWcWqXlqhpP6m
	 MRY6Oj7di3H9Td6tNTPegQQ9ogdwOIpSg/pw2IZH6QUjp7m64eYKad8NwThQwUu2D+qdR
	 0aITTWp+r0jX0zk63ieu+IcV4z+6A077hoJdUhpiSH59hi21R0x5EGu3rSOh1JkVKkxm2
	 MWRW6wGC47p7hlIXQM9CQfs6QDZFPRyLE8+JmgcJtcbt4X0lv+MD/itImeV4GpvErnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2G+syLnUdnhhKrzH4xynJEIk2uklShJYvgCKEtWOeGQ=;
	b=n+Dw11D2yUYX8QTNXAn8JzY2XbCq1ny2/9TIui6t79Hn9+SjYg1dI2etjzJfDBY8bxE5
	 XJvtg3YoBHKoNDZlMndNGI4P0X0GI7RpinDFJEGTjqqzd8QoLIasDJtLgEXUXRiK3q2c8
	 7ziM8k0DPFyUw8vW6knEJcR3DjvuCMRvlUK6s6fNF3tVxmn5BmAYyNuYyg/f5Au6JFjIX
	 99/hd7bf5YSJUYhKpinhi4nPj0leZZBU9vZ9vG59Ivw3X46RknNJyBJpUlFnanQAZwdqR
	 Q2ACkoD/MjW3e1zExsVYMUbslAfeYWAmGtMZyoJWAna5kZiLe3e5lS0op53CL3N/cww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4xBf17j;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C75606A331
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 08:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C75606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4xBf17j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=2G+s
	yLnUdnhhKrzH4xynJEIk2uklShJYvgCKEtWOeGQ=; b=T4xBf17jp6bfn9x6kqKo
	JELfveTu89x2tr1jNztKFQviUkkyAt2EQwDk1W0tVux7BkoOMOE4tYeix9JjDQYL
	Kr9nFSc52o755jOdNqaUV0apFGewVIjNpLASy/7AGuqeS/E4O3cwCJtHkk5eCpi1
	08tUEEXf0GGOgmJ2b57hFA4vXWaXEdtxL4fh8DUaD3J5Nn7Zm35I5hvpBx0zDEf0
	yzGkJcFIiebfvBPWmMX3urBKNvSxiuVRwxSKvK5HQxBVFIpF56fyp9zOWvwScjaE
	tgRTQp0fLp6O9gIgefPk8/Q8TXYfY2FeRJtLNGMCYYl9zd2bbhCDEFxDMQultHKM
	nA==
Received: (qmail 218466 invoked from network); 18 Dec 2026 09:36:05 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:36:05 +0100
X-UD-Smtp-Session: l3s3148p1@1GQcZuRiqrwujnuQ
Date: Fri, 18 Dec 2026 09:36:05 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayTwdT_tktKzde8a@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>


> This patchset has been used and tested heavily the last months
> on a custom board based on a da850 (DaVinci) platform.

I assume the drivers you changes (ltc and pca) have also been used in
this setup?

