Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594422;
	b=V78f56FuT9yML4lsvNicFT05nFc4sjvlhol5vOa/XYuIAugip4M5AzQJQvf43jY+jyFZ
	 NrSIwDvjXUugKWsd0u9yQdmEBrO9rq0I7KIF+7OnWqQxCHh4uTywDfKWZFQ3ojLoxbAB5
	 pXhAWERxOeryxKN/pbpSYyZ0rGjuG72bK0BUzkLLLsiRqFtojL2akDK9VE61LML7wDnMT
	 /Vvf2NSuX2aZnqnTsNYnFilYimyQntGXdr5py/V/0+IGlYwKACcOSqCLGyJHen4nYmDPJ
	 gs+yKwquJQhNeQn6nBwesrry4V8XDeht6fauB4hHCN4t8cVOYXEZtoyFJv/bUU8auCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594422;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AMKFB/AnGgnUeyqRqO8JApyfowx92Ej7RMichwYfiGM=;
	b=bnDar/WZW/S75u228Z/5KrFwCgfPtaeXWtbLkTmXvxs6ZKLO1nYzdUtZ4nvzLlgkIVmz
	 eg1qlEyYJOgbdU/qcZnE0baHQZJiipxp4YxxqO7p978WrgwWouUuIkqEgWcihXWd2YMkl
	 Rp0n1p6YnFZiv1Q2FqPGI6A5BbKWh5IdxVNjLx+uVA8TzzC1ySCLn5YIZvTMrQvmPZ9xo
	 SNHTGWyv6nwd+Pf8jUD7brL7JP2G3A+VsDLP7tVZphpjmKQ4DLFkVZZ2+9oqcx1YkXyqg
	 LmQ57oIKNkF5NtpmcIXPhSXa2Iesbd+h2wtfMsPwGi/Zi+RZyMXUkAeVfa4N0pIxIqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Sz6JazOM;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D591606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D591606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Sz6JazOM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=AMKF
	B/AnGgnUeyqRqO8JApyfowx92Ej7RMichwYfiGM=; b=Sz6JazOMHB+zYPWdJ2Hi
	Hh08WvONLZTJldqmDttUAWP/naSulTTSOycJIgc/Z/HuEbbDtbJGRCcKgx5Onj83
	BaahHQVgwXH8g78znm7TiCdqto/WeI30TdOkzGYWtYZ1kttvIGSY8ohk7QQOyD84
	HnFJprdUYR3zha7RffeOG7oN2BeSZuw5FFXO+sKtTskGUb4QOe/Xb1jFdRyjy1mn
	TesN96sXwkzstUjFxMsGwMiLoyI9SfS7P2TH5FlUIwpUmKWHK3lBzMVBhRzSkZdC
	NDLOmLPj6zmCb66zUqbF3XkQEZQAsLsZGpp820T6VRaVH6zBw3YERG+mZ3yuCoOO
	lg==
Received: (qmail 287813 invoked from network); 18 Dec 2026 12:46:59 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:46:59 +0100
X-UD-Smtp-Session: l3s3148p1@yx/QEOdigsAujnuQ
Date: Fri, 18 Dec 2026 12:46:59 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
Message-ID: <ayUdM1lltr8CJVOQ@shikoro>
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
 <axswrTeuVHPLjFzF@shikoro>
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
In-Reply-To: <axswrTeuVHPLjFzF@shikoro>

On Fri, Dec 11, 2026 at 12:07:25AM +0100, Wolfram Sang wrote:
> On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
> > Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
> > LIS3LV02D accelerometer. This model features the same accelerometer setup
> > as neighboring Latitude models, enabling proper sensor initialization and
> > functionality on kernels ranging from 5.15, 6.1 up to 6.12+.
> 
> Useful, but with 6.13 this code has moved to
> drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
> adding it there is still a valuable contribution. Do you want to send an
> updated patch?

But if you prefer, I can also create such a patch adding contribution to
you.

