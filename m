Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029872;
	b=PO6CoJzE8f1Zqrr3Oj1yc6oZi+gXal9d1atTLbY+kQDbtx/IQfvF+0F09ezvzKNilL+N
	 fKAluqMNDdg74OcHhBQtF5JdMQquxyXYdXxJCuu5MYqptNoSvD1mOpWCXmL5TjT3h3v7M
	 1wBvgVU5H/pI5FvanM5XHqBbL9T6lvGO1SUF+g7QzdBnVPRwVvvPgm8GMO60MJl9xQAzr
	 PRa1U7XgMkT34OrUUajgkGjIOQjHEHa+d/zlg8zdadJY5BKkWdomDv60yY3z7BQPqqy1T
	 ciCyCVFPXelTxPDNUxuGL7SsIv8k7svmzK456APj0GfYwsIMJKArqskU0yLYr7VzU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029872;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WoL6FbNl9rE4egmHyxUf2RXFJrLuUqKSUJTpuV8HT7I=;
	b=15sQzuQlzKuJbhlDeH4i5/z3r0fNluFiULZjrnkWdVULEYjIc4t/G4nj9plYOiA385N5
	 fHwPgXtRfoq9p+zVi0Zoa9z301E7E6pQhsZe3aY0SAJTjwORptfuqRIhMhuVUaAYV5I+W
	 0VCVavjHufxEYMy4lU/jQP5c/QWbO+URyKJXKzaeYF4JZLTaWT2TWi8v53uNj/tAI5RBc
	 AYgWDQO3zUdUMrvBW6brbdRfqRSKD2X8ruBZjwHrq77KP05WYPmIqquVqXc3f5lljC0yp
	 +CqjFw945HpbqmVJ9WH0u/yCEvlMaDNiXtx2XGr3I+4IMnFpDRylprwSNtPPRN9kL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yevzm36/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F97606A336
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 12:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yevzm36/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECDC1F000D9;
	Wed, 23 Dec 2026 12:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029872;
	bh=WoL6FbNl9rE4egmHyxUf2RXFJrLuUqKSUJTpuV8HT7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yevzm36/h2NKrtvYtN0Bg7AIXsk9YwN1wh49HjXvg2kwTeXbQXcIg5u3p0On5R7VE
	 otYle6Sy3Dw8e73oMscFCIIKZgTr4fl/p0yHAzqMqD0rIkIB/nHl0CupT6kstLgoYr
	 CL0EnzkCyZvFp09N0pEcIAO7CkqkwNK+Kt2cKekBuCLVLTy0E6pBVlFvJs4bmc/xwc
	 Ky76iVANQJEURNa5/B/XADHxV/RgwlJ5O9Hu8t40nmlFueMCA4+xrhbkSGLkao3Tc4
	 gHigdFLx2jc33dlIuLu6CyxxfNFUyWkn+7QYAPyEjXaGgf3+jhZO6VJDGR9XY/Ia9n
	 zWZFv7YJTKvkQ==
Date: Wed, 23 Dec 2026 13:44:28 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Eren =?utf-8?B?w5Z6ZW4=?= <erenozen@protonmail.com>
Subject: Re: [PATCH] i2c: piix4: don't register SPDs on the AUX adapter
Message-ID: <ayvCDJjaJ42SuxMa@zenone.zhora.eu>
References: <20261123041947.9411-1-rosenp@gmail.com>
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
In-Reply-To: <20261123041947.9411-1-rosenp@gmail.com>

Hi Rosen and Eren,

On Sun, Nov 22, 2026 at 08:19:47PM -0800, Rosen Penev wrote:
> piix4_add_adapter() intends to skip SPD registration on the AUX bus,
> since on some platforms it reports all devices present. The check uses
> "port == 0", but the AUX adapter is also added with port 0, so SPDs are
> still probed there.
> 
> On an X470 board this binds ee1004 to a non-existent EEPROM at 0x51 on
> the AUX bus:
> 
>   ee1004 10-0051: Failed to select page 0 (-6)
>   ee1004 10-0051: 512 byte EE1004-compliant SPD EEPROM, read-only
> 
> Reading its eeprom then fails with -ENXIO.
> 
> Check hw_port_nr instead, which is 0 only for the main port 0 (and for
> the main adapter of pre-SB800 controllers) and 1 for AUX.
> 
> Fixes: de4f2f52f932 ("i2c: piix4: Register SPDs")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

sorry for the late reply, pushed to i2c/i2c.

Thanks,
Andi
