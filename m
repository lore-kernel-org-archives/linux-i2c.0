Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944054;
	b=mJMTZRWUM+gdVWT4XHW14UkrCJ7ydbpfa5ASEMhS3jDuJN6ljkARuAfB5KT1sWrSQIzp
	 4WJj2kcvOzzMvsV4ea63uHxqLZgh4zm4MpwFkMM8Xs0QJ9Xr8dEbz46fwtQQ10U7WyWLb
	 ZCsKnY4oGLolaVpsdCKPWX7bS7dqcNuD5xV7a5Yg0O216JmhwuvFN0GDZOfFOuIdp/+rU
	 XXZWc5D6TNWQ8TtLawvkBFuA6Acw+/s0zRmVZPp7Gf9I0FakVVDGH+Act/V5AqxWVSxQv
	 H0rDR5YQb9byXn0mlIJ/mB5blfSqVBueGn/VKdWrNv9hxubLD9sBqP9zIxKpZlJCl7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944054;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JU6VsCQGhIHdGs5cjOwQINk9qdIAq6/sCxmF6mHbGhM=;
	b=eSAJU+gCy2dtwt1CwnFlxg9qt3oGZpCzrJdSGfOv7+BwTFJQSp9VV8YhsrAb80GKiL6O
	 w1izG+gBcDViYaURws07xBFSmeoB5sNxmUPHfvW3/+MLT8dWkWSpG+u5HH4c/Pkw/l/yW
	 mmY/khmfl0CP4twdQ9aaNVTray160/21Wz52me0knbYwUZ1mwpkYyES2D4U94AQNYJHig
	 ReCx74Obq7EvJSMFZO9PMd3lesvrbFw9WAZMl4cEtj7YxIZTzRL7sKplpuxzWYDZUQmzd
	 JY7PipQUX3ZFD7Mdp691f6OGHV6W2lo5d5Wy/FvSXmmYUzCt0qwb3Wqy1GQBoBKE5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zz2kBYv6;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4416C606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 23:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4416C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zz2kBYv6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=JU6V
	sCQGhIHdGs5cjOwQINk9qdIAq6/sCxmF6mHbGhM=; b=Zz2kBYv6DPmIea8noUaV
	Lz9EWC8I6nB6BiAoVBhYsDZ4yfFcNnm1HuxcifzFXSQFFaOaDlDVns30+D/VaLwX
	edtFmn4rVFMhQMr8wQ+ifSw1lsoaUaePb9s5EIm6B7cZibvuBEZi8i2WjQIuOr6n
	ZDT/9AS1fxGutJ2Mw+FK8UPscpYSiLtiEzZn2dAXyTsCKC2nTriOhENM92kW2/QP
	7oYUu54lfHMG0zrDQQU/c7GvFRZPO45TX0/Lo4dTXlGbvJDPg29K1UxJl7BcgWGY
	Qvg5QcL+0q5xB6DnWZvFyReWKhift9i4XWQA+ctBtdoJiKI/E4/Km7J+nTME9eg4
	uw==
Received: (qmail 947868 invoked from network); 11 Dec 2026 00:07:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 00:07:25 +0100
X-UD-Smtp-Session: l3s3148p1@oGqEo09iWIUujnuq
Date: Fri, 11 Dec 2026 00:07:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
Message-ID: <axswrTeuVHPLjFzF@shikoro>
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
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
In-Reply-To: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>

On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
> Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
> LIS3LV02D accelerometer. This model features the same accelerometer setup
> as neighboring Latitude models, enabling proper sensor initialization and
> functionality on kernels ranging from 5.15, 6.1 up to 6.12+.

Useful, but with 6.13 this code has moved to
drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
adding it there is still a valuable contribution. Do you want to send an
updated patch?

