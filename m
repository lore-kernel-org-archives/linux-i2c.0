Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370339;
	b=iPsJR16OQiUx5+lw1Dqwi2gixKY92NfJaiVUzVjGp3Y54U1lJg/4w6yyazQYOsf4RGFQ
	 mNrq1TeDlyo2mVjEEyEXN6JHcnrPRmDGA/yDtqXCYvvawkMZW9P1oN7WeLsp9INCIgjqN
	 udXodoqJH7QFGKgNkh1De/pEubjwq0uP+Z/AN17tj3IDOxUT+ib0NtHrtupkiEXB+ZTyh
	 C5bZzPUWt3DXVoZ2Hf2VYJYqm/L9z92cidhw1MYihP537Rus3unxS7xLT4Nck4peYEhzW
	 eJsZIrvePKG4mTyw3AgI1nTRwNRXOSyEBeOGRd2t68L5W3/ITgDGOA7JH+re0WAKzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370339;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BsKGid+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=;
	b=kal6lt0oxM6ISpuM46QMVVuwwut2PKxPOcWLiHk6d1z9PnOJ4tWKz6wj75f/dMt+NrFk
	 q6Ohwt46f/RudBfan1HNfgYRccRMfKhyX/QvdlzSJzzs143q5sVcehMSNCP7HQnxY+F2K
	 9WETCcMdSZlIcGXuWvifExIYdkl3Zkxst3+Wlo34d9QP0SIGswYeLtQ7CHrC2rJ2Kbx4f
	 N6Vtm0vAyZAN0yAFUVBLSZq4BUIs1u6rpYInY0QuQsKUQzCRqgYJwntGbGyNxKkenNz97
	 /TpRpQZ4DqzY/4x3keKyYVtXbLN/3FamobejluzhGjmyL8uU4+kUAJyG3QcAE9W8/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=drKtmZU4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165B6606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 21:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=drKtmZU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=BsKG
	id+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=; b=drKtmZU4vSVOx9qvX0tr
	oU1WJXI1juiRM2TQ7rWQW2Tt7LENJ/r34cC5GN4F8ZBvEu3l/Omkiq67O9MOWO67
	9sY2aXKij7ODZ9sQCs9BIxcpypSRJ30at9/Eo5YbuY/7KcDcu3VKcboTfkex8M7F
	5E9Q/If80+LeCtH6mp4OlFg70TiK6VdUE1QqVbkEM8L9low5Wtdq25jcUTXTotn1
	GTMi7IpgN+0DTaGasvvAikUr7GJC2bKWC0onAlFp38atVs6R/xNgVHN7cHvFHPWc
	gx5t3ofK2ACtrxQroj60kXfFHwF3vE8univYqwk36qhQ13K9CPkG26DiO2b2KEDN
	OQ==
Received: (qmail 778130 invoked from network); 15 Dec 2026 22:32:10 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:32:10 +0100
X-UD-Smtp-Session: l3s3148p1@gIwM5LJiPLQujnuH
Date: Tue, 15 Dec 2026 22:32:09 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayGx2ThOTEi75Ubq@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>


> +#define I2C_MUX_IDLE_AS_IS      (-1)
> +#define I2C_MUX_IDLE_DISCONNECT (-2)
> +#define I2C_MUX_IDLE_UNKNOWN	(-3)

Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
-1 to ease debugging. If the default value is -1 / 0xffffffff, then we
can see easier when states move away from the default value. Also, if we
add more items in the future, the default value is not somewhere in the
middle then.

