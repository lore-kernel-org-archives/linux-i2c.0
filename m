Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742232;
	b=sepB+o/lhO94hx3a3l41ygkNQz28Y76n48nUyKXXcgeAmzFqqaIouUNl5Q2FQG8TkYD2
	 ntJ4koW9EynfU9lYhiLg16roWZdroxyL21gIzCPWEtTogz2kSVNqiO052Fy+XQ3nX9kgD
	 kvKRoRScxBP78HmmuzTWZBAiOUIXO/Z/LpoHOBGDjYFcMlFQpUmL2AcC5JYXYkjVQE3Ga
	 RTVuyLoeiRP6KTgxeh/r+zv127Zj4CohAPeV8tqZsKDBcEwVxm8eT0TiwE6lIj8nzk6Hr
	 jUJs7lS934bvmBAl3rpJ2opwWVBR8bGo+HHMEo4SY1ocs3YQRnCtDhaOkr2xEyKLqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742232;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=snGxr8+5m/vm7HBRz2UyLMMI9yNH7GCk2PCY1exoBHQ=;
	b=FViZ4wbdwT52Wg8cwpyKkkBsBveyI+eC4Nf7hxZJza3OX6KyOiUmUUyZIFOANKvhiRy/
	 M/tp0Uf14c7SYN0RXXxUyBtYWIlCGqEF7QtfwgVb9cC0aB28gn/8YjCvrtg5TmIvGFheq
	 8rS5dPeZf5hmrRWGZS5W1eMsYFCk4ktHTiC8xyY7n/HjWTXfIBwDqZV57SuXEcsHOfCYh
	 PrjlLajxfS47lbxmNT4zzWaWYY+rfTJc1pfzNyoUfL8omwN4dhPa56z4m3u41JLVHXVJi
	 6okuwSSgefoC9DP6RzQ5QOdQHlvwxxXNXDGQvVdMJzPx4eXISsoMwWTRXJlxbbT7BrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIaT60Hc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 48404606A32D;
	Tue,  8 Dec 2026 15:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIaT60Hc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 439A61F00936;
	Tue,  8 Dec 2026 15:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742232;
	bh=snGxr8+5m/vm7HBRz2UyLMMI9yNH7GCk2PCY1exoBHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mIaT60HcA5YMoh2CQRuc0eigwJgmIgMUX7mRbQMa0A7L3gR+zfmPLhVGn305NFkw9
	 OpuLR16p6/bq3g4UUwjXVwZb6XpV4krsQ7y+TRTcxEIWePV2afKioc/Way/5o/M/1e
	 DChF2n/rv+8czaA08/Q1spsFzx8MHOvyYgc5EpfwpiXG/UBwWClaLJpToo+YZETdMn
	 Pk2rA4dstmlsciKm3Pj+cG/KmS2ZwZ5Vu2/0b5K3eZZefcTU4TVaWHDCxRzmu6iIWI
	 e5V6lz1ygumwWuJlQtBcRTdK6/L4wRuIAMcbEKszZaylkvCJSG3w2JB12oNqNSj/t7
	 rkxiS+OWjTe7A==
Date: Tue, 8 Dec 2026 16:03:48 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Anatoliy Oleinikov <admin@wizle.tech>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Markus Stockhausen <markus.stockhausen@gmx.de>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] i2c: i2c-gpio: Support buses with shared SDA
Message-ID: <q4pedh7wj7tnybczamefjrpvj2heqsr2clwd4j4qdosabflcx2@pk6dmzxbpcva>
References: <20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech>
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
In-Reply-To: <20261202-i2c-gpio-shared-sda-v2-0-7b6afaa5ab2a@wizle.tech>

On Wed, Dec 02, 2026 at 04:15:45PM +0300, Anatoliy Oleinikov wrote:
> Some Realtek based switches share the data line instead of the clock
> line among the I2C buses of their SFP cages: the Acorid GLS7700-24F8G-4X
> has an SCL per cage and an SDA per four cages. The second patch extends
> the shared SCL support of i2c-gpio to SDA. The first one fixes a race in
> the release of a shared SCL that the second would make more likely.
> 
> ---

LGTM

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
