Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118026;
	b=zhWZ4q5vWVdEmJ4YAxNjjLnrDxnQnxjAXNF9E2bDWoQJ6Hy8rj3MSB6ALmkbEXMxJzTV
	 NrQfof2s0iOkeTAQyccGFW0eq/dYBqNlVHVRBQvL51Ikj8Br5/wvEGyp0HE0ezAqGqJc9
	 +FKEiatD8igeMLgrDoVpHpgJzHvZPvLj8OwS9Ak6Umi/dZTT99g2zCUo+t/DgFETXH+eU
	 qhulYWTwR2hegBzrR9z9VHSkMNUT/4oedz47Ao7cGP4dAb8NfCHatVDVCQFUc0yqzwVbD
	 UUfzZ/ky9AffLORUsEe8XBTEnRxa1BqEL4RWCZ7tNmmTiiZUHKVgJnwfByLbKF5tdCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eColjrnywb/iN7a9lww2lLOJfhiOlReAAGRUrwa1pLE=;
	b=xfLO28yQUjFI5FR8qyWu1GHW3JYf/nSlVxux9CvIBCsylvqsTpACX7FMdy3QLyudZdei
	 aTofwKKhG9mgFAzshxvnw+JfyI/Z98h7B7UtLmXJSz+erBCQJSP2dVa4IE87S+5HoBlj+
	 qJ241CuJJHwRjlTMrEDYK2C8b8OJXEUWpxcCAoTN6pq9tPFMRUGH/VFzRpKy3sIToLMQX
	 G0AFigTsb0WaE8i2eFP2hkKAYRdQ2WbAuk21l7E0peialr1kt32ii0LrUUOKRsfjR66zj
	 NDjx8LrLdsxXGWWlT5W9BVcWx0t95/6fqMypsItpUzz4QVNKzZDhI1FW/9hz43rs6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSrhm0WX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55340606A31A;
	Thu, 24 Dec 2026 13:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSrhm0WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995501F000D9;
	Thu, 24 Dec 2026 13:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118026;
	bh=eColjrnywb/iN7a9lww2lLOJfhiOlReAAGRUrwa1pLE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eSrhm0WXNCa+RchrYbHKYHLb1z+LYJv/eGXMsoPdAC304dnXjcBjt/5n6r7qU3L5m
	 4aNvlJOuEP5A0/bHyBLdzmZ48JZ/vXgYX01I4myWSlaI8i9p2l7FmpoPbSh8G9B6Cz
	 e1sJxRUJZX3ViumNWOyuHJOn1838u0A2JGm7MNu1V/b4vHnv5viWdglsGerVMq8UhG
	 xJoafia8ViTqgV9nJSGw9RxPnhvuzMY2gMJ8g7vi+0dvPOw3PCN41oKtdcAgUzpo07
	 dK5EvIwJJNv6ReM90Y8jqtRxEsZT10cBpbeX8tY/o3rF0o9UaF7bQ/8r1+tAEejiGP
	 mCORInaLb8hag==
Date: Thu, 24 Dec 2026 14:13:42 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: ocores: delete adapter before disabling
 controller
Message-ID: <ay0aYITf7Rn2ltqQ@zenone.zhora.eu>
References: <20261102080327.1466598-1-matthias.goergens@gmail.com>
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
In-Reply-To: <20261102080327.1466598-1-matthias.goergens@gmail.com>

Hi Matthias,

On Mon, Nov 02, 2026 at 04:03:27PM +0800, Matthias Goergens wrote:
> ocores_i2c_remove() clears the core's enable bits before it calls
> i2c_del_adapter().  Deleting the adapter removes its client devices,
> and some client drivers talk to their device while being removed:
> lm75_remove(), for example, tries to write the sensor's original
> configuration back.  With the core disabled, such a transfer cannot
> work; in interrupt mode it times out after a second and the write is
> lost.
> 
> Delete the adapter first, then disable the core.
> 
> Sashiko, the AI review bot, pointed this out while reviewing an
> unrelated ocores patch.
> 
> Link: https://lore.kernel.org/all/20260813153155.3953577-1-ruoyuw560@gmail.com/
> Link: https://sashiko.dev/#/patchset/20260813153155.3953577-1-ruoyuw560@gmail.com
> Fixes: 18f98b1e3147 ("[PATCH] i2c: New bus driver for the OpenCores I2C controller")
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>

pushed to i2c/i2c.

Thanks,
Andi
