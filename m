Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993147;
	b=vzqVjVpKI2PYxq+VI9KPNuv9h4/P264r6h/C8HMvCCN6SWlMKaIZc7cUizCbkapLDzgl
	 d4AfckiOx4I4kTCeGo4TwQj4IC1iVlnFsGRxgBsVmvDL3bEYrS1wYxJV1s+RW17aTKmst
	 4iLU/PB6rAwa2f6C3q0UfJaKWoUjap4y1JitAbFxwwBWRXlEKZfY1Irqmf4aw7psZcc8P
	 F0MtOPmNrILIrV9EA1FvDMcGXLwiw9oHPS8UVqiy4JWx8hkZqlekaiYkRvWMTcvgSobC/
	 1v3QHn9iCT1dVluNKx0AznpbHIuQcJWhq2sAAtDboPhfazk2h9yC+ZloyW4PjpKwiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993147;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hM6g3kjBC5qDHml5ybFT3bADQPdd76vnB95S4Lv+/r8=;
	b=P5/EZKwj050u/xG7uUokI59mJfnIjsLREGVAQr0Fo13SzAa9XkFcAmPy9UD1x4I1xTgl
	 YgMTLmRJ6qBqKMuR9B+XRInLiWWZCSwqOuKnMU/oVIfNcGzFFCrXDk2aEc+WA6WpYXup6
	 Xw9ZMNPVP5D7/eYghDUHWjiSohZ48ZGxOnjtGEHf+Y7UjfU3lX5YJuTsTCtU8e37Kyph5
	 ANwSX6GarLsiMbPYTdMzaFkWJ1yHghz+lTZZixprDRwE95BSa0/MIMD9nw+SEUhciicOX
	 yaOb1waXTsYmj7mhiVWU2rRpGIbasgnji8i7bJbHn/vBSUNMrGoHi/kEhBHUUn7hcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dO/eLbKq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C123A606A31C;
	Sun, 29 Nov 2026 22:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO/eLbKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1DE81F00899;
	Sun, 29 Nov 2026 22:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993147;
	bh=hM6g3kjBC5qDHml5ybFT3bADQPdd76vnB95S4Lv+/r8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dO/eLbKqQEygJMvwrh0BTfoUz4UaOvwDz6gj7XHZgC0gyR2ZlS3hepeVv+f1+yIZG
	 5M+FyVpPgKTXVciYIt+RPepC1DFSWKdxtitadTJnEegZuxjQxyk4+KVhSLzRqYLgdl
	 FZKh/CNgRoN7NzO3lb85Id8t/b/3P9lHSlkgZLKsiENT8JNiWQZODSnFXPCuiHASXT
	 084ppmlDP+1LX07do39EuOxM5Fnpi5A1XH46mdW4Z9ultseliVCj9a3fkCz+Ybcx6f
	 Ab3Bc2vXp6RSiwF5puE9VHmgRAu3IoN7YpxSLKKNTN6pzZBD/VeGZUTXrPvtLz+5KA
	 li4MzRa6w9HDw==
Date: Sun, 29 Nov 2026 23:59:04 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-i2c@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Update I2C Designware driver maintainer
Message-ID: <awyuHiE5SQuOzSMv@zenone.zhora.eu>
References: <20261111122808.1302491-1-mika.westerberg@linux.intel.com>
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
In-Reply-To: <20261111122808.1302491-1-mika.westerberg@linux.intel.com>

Hi all,

On Wed, Nov 11, 2026 at 01:28:08PM +0100, Mika Westerberg wrote:
> My @linux.intel.com address will be going away soon and I won't have
> access to the Synopsys datasheets anymore. Heikki kindly agreed to take
> over this driver.
> 
> Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi
