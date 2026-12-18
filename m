Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591721;
	b=ktQqqSl/2qLk91KBWn1rE/l05+wU0rji4IKCV7KfvWYRV5cZJwd1vXbadzPYh+47YmYe
	 tFFmzCfBrR9V5VBLNNyc9zY312QESeGAQN3/kuMDzV/2DOdVVgVJsY6oS9cBnpIu3tvz9
	 iQGbwWNraTgNyscJoEWifxvfiJgH6IbUSUiU446hKEhKYeIZgcRl53nBNCrsp0SrNqQaT
	 HvmPmIRQ46elAS2OWk3k/EqeXOk2w33L+32EMUG6LxXu51MyGss/ZjKjMbQWX4ca8yvdy
	 Vg8lyZl/vpLp8ocIpEGa1fe0wNwBU6VmhoQuABJ6PKpzQnaaOYWXUnmz/wWYrV13oIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591721;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GAzTaEqSbd7Z1pu0bDJ8PgP8h1ilbZmgNcNOPtqWCWw=;
	b=v1ojvXR3MgePL1PjlICMPW5+FuXBZ1nsFpB3n/ZaMPX0gBCCiT/GlNIJMC5nQ6x57U1Z
	 s91IJzGMA5w1oXrsR35SIUWUwXiF/EPZI2oiLefezfekz/fAxKRRp/BRN32g5Qo7MXnx8
	 IFWaLRggXWljqz0a3uZ7LWjdH3H5+SnMltSI72IrY5v41oqVzkCerQcWYzHi8NzjTXX+U
	 Hv98Rp59PFcCeqcneiiEMIrNwDyqWMZqTzamYKDqK7cTb9Uxle0Af98xiqMWjNg15sLlS
	 +z9oAsn0yZsCCVab7geXZw1iBMNgLzhBG5PfqmCeH6U3WCt1CK6axmdulnrFvqsxHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=L1JUmaLI;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165D0606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=L1JUmaLI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=GAzT
	aEqSbd7Z1pu0bDJ8PgP8h1ilbZmgNcNOPtqWCWw=; b=L1JUmaLIrmek6YM2ZF8I
	54lxr9EUjvze6CMpxEh6fmK0QhdfzOYrDrzn1G9FWR3XUzktas18oLyfg5x3EF3/
	a4Zv6Hq/VVuiCvq6MJZCwReGdRz3LvQzB/l8ENAF8Xa/bxhFGiXXZBcTsmRtX50z
	M71uI42VjFFlCk9pX5NU6s82W3kRojgqWbt1e2L5ILuGalONfIfuP5U8xkGx8rDK
	UihgPVoGplU3O38CtA7YBBPEbhUS1YlOuXswyNyB/mGlh3VafxOHNpdlAfjmaNPJ
	k3PJr4QslJXlSHuWJFsNnhWiUMcmVHdgPGWzGP8o0cCEoc26lFSopzn0HEiNTFMz
	/w==
Received: (qmail 272074 invoked from network); 18 Dec 2026 12:01:54 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:01:54 +0100
X-UD-Smtp-Session: l3s3148p1@J9CWb+ZiVKQujnuQ
Date: Fri, 18 Dec 2026 12:01:53 +0100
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
Message-ID: <ayUSoTEMwQutk5xz@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
 <ayUPzwC-HyvIcDFu@gmail.com>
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
In-Reply-To: <ayUPzwC-HyvIcDFu@gmail.com>

On Fri, Dec 18, 2026 at 11:49:51AM +0100, Marcus Folkesson wrote:
> On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
> > > +	u32 clock_Hz;			/* bus clock speed */
> > 
> > If the comment needs to explain the variable, then the variable name can
> > probably be improved. I think this is the case here. 'clock' can mean a
> > lot of things, what about 'bus_speed_hz'? I know that DT uses
> > 'clock-frequency' but I was never happy with that name. It sadly was
> > already defined back then. I also understand that this rename will be
> > quite intrusive to your patches because some local variables later are
> > also named "clock". But I think it will make maintenance in the future
> > easier.
> 
> Just to be sure before I start with the renaming;
> Is bus_speed_Hz with capital H is okay for this subsystem or do you prefer
> _hz?

I personally prefer _hz but if there is a tree-wide movement to _Hz, I
will not object.

I am soon finished reviewing patch 3, and that should be all for this
series, then.

