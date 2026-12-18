Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583133;
	b=oqZZfxlrESq/9FejEDAnEdo1NZkq41O8x8nzZkbyFD0okIFqoPe0TnAT0c9GyZDTRJSe
	 eNhaD0HHnBu3Lo1sYpxMD++kmX1kZaAcXNdAgi7iAyFR5RGZLxN8YXAP1YHnkhgMoETAZ
	 Zu2afhYsjd9syFOYGNLkURKlJH4dksNp7erQcNKzrVsGkEsSXZjFGGqfQ/wkiQ4Yc2r96
	 nVRzk2cK1d2NQufwKpQ5aN2TXYuxkyxsL56P+CeyBKylRU5OyFmS7Cu6aZ4GSx2DGSItO
	 By+rRJYQ+2Z6a+mZi04vYvWwfJWBEHd5OnaT46+Z/d86Jc7Dk2TtYXl8bk0ThltBVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583133;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RiD/AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=;
	b=TMqUSZynlx3nDSt8NGzSr3n6H+t1n4XgR2j1BVXcKdSY0jGaQ1OwmVGwz7Iks/WKyMKf
	 6nCWTMEJuRG4KRdb1drG04oibRcXZPQudZaE+5ZumjQ9iLcPJkesqcrT7NQerJ2tRIFA7
	 QRKLJ99MNRbZcQL2lYnRr1TVS3q28NpLoiSsZL9Lmrj4gf4JGXAzgUQUuIYKJVOpz+N10
	 lKr3N8ycQoMBsB/OPkRsBbZO43KvJzio1c0x3fOkov5SpR/P8bxHWRy2vDS8ORcYQOlLL
	 AfrS3q+big8Ie79N6o7EhVVRifhq8Xo5ijapigwq5V0EJWZviTuqcvBm8HdwoyN06TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="itYf/Q5n";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FF9606A32E
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 08:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FF9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=itYf/Q5n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=RiD/
	AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=; b=itYf/Q5nU2ExTTB0k3W9
	Gw2xV1bEQ6x5YCG1e3K/HLu7VPcEstHdlJdT0Foat39twDHsyQ0hiQv3otYopizy
	Spchj8DX8xl1Wuq/jUFGnVP88A5uJ2DHLnk/lqoFKSILYafp9IDdBFDEEvr8typQ
	e3fERjCyacpZTl4Li+jnRJf2RtxyoDsci9mQi8FNowu9Bwh9NhDqnKMHZDolvW5J
	ZLUuMoCALQdLCcsd9uEw59TPR6X7iJKXFS2GSF7FRZu2/MZgky1J/LRqiMZpiOq1
	zEfV6SFLuHeTrCCg76on5kmrWKp6tdkN23VN3E79MfgbzYKGK9TFLCRncMggjaVk
	OA==
Received: (qmail 219669 invoked from network); 18 Dec 2026 09:38:50 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:38:50 +0100
X-UD-Smtp-Session: l3s3148p1@ijvrb+RiWuIujnuQ
Date: Fri, 18 Dec 2026 09:38:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 6/8] i2c: mux: ltc4306: set correct idle_state in
 i2c_mux_core
Message-ID: <ayTxGcMI3uA1T6lT@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>


> +	if (idle_disc)
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_DISCONNECT);
> +	else
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_AS_IS);
> +

Hmm, while here, what about renaming the variable to 'idle_dis' or even
'idle_disconnect'? An idle_disc is something else ;)

