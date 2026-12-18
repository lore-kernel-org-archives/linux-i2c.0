Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595204;
	b=UoBZh60TaPWts2Jo4k/sd7je1zc+ffJdsO8mPo6aBSS0VeCQ4MNpfy1or8qKTd4FPRHp
	 X7IUXO3PNk6Esj98Ng2wYfa3yc1wdv45l/uR9fxVN571w6d9j6HCibi9YPqEpUgOpT16E
	 T/5YOcBScT/ofVIZemruRJ52PsOZU80v6WFOSX+kImlO8wm+oykSAGlD81w4C5R/LsivU
	 gIsPraOw+Wsg1Nn9RnbJJaVSwtiNmPbsCjr5en2JOQI/eQPhVZ2eSBUXGeccBQkQpLr3v
	 UpkhUQNn4NotHyZSsi4Sb7mbdcBxi2bcG4H0CKUiNLSShlZkwJLyeupcz3sn2SkKhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595204;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hxrCQsSrbpXWBUwxDiYA0D8cGp4RGGYs4lMS6wK2dWQ=;
	b=5XtFAN6uA9SdQiN5TGo3QumG6dRZ6b5nC3rj036rLlB4te/+aa0S+D1t43bxb/sJol8O
	 G/7sMBLOdlIjHt+j9uTlOA5tvjC89Va7oEq8dSfbePKm0bk811hLYGoWyAlBbxERLYwPa
	 oYNjLKCleqgQ05UQmBIq/YFrbu3lsS6xWKRGMJV/XAbBrnBWuP9G0W34zyVov0t34fGRr
	 A+XhpiOfNJBhJdIL5jgZChKI2wUStaHnIUd7ZT9rhPAl4Vu8FmKmSATQczYKbfOANK9s7
	 1frakL/4rpZjs9tiYCDmEDobNKU4XyBWBi8UQ25xoe6hz0qd0Wz7mJH2NfDw7cCcOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=F2pHKbWL;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C01606A32F
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 12:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=F2pHKbWL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=hxrC
	QsSrbpXWBUwxDiYA0D8cGp4RGGYs4lMS6wK2dWQ=; b=F2pHKbWL5lqOQ5QEQy6N
	vcz5R/Rn+AfgUarjnPfNLqxw1wykwy+MrU4awXDRjF5b797wlliSKvjC4RY5RNIt
	bLa5N/gzSTfDDJvblNNh43WoYkYAe+6FKc4qeKMsunJmQxbxtWRrv2trBo1dBc4i
	ju874YJN6t7jIjreTw6UnVWEa1NYqNvJUdm1rlS/GORLZyTBoeaSRD/7n/JDh9MA
	mgMYdizBiRSWoNvH2iffOt0Lxs8UnF8DOp6GtX3HbNrep65pYNCeeRw+k0+0GKiJ
	jhipYDQSmr9nvsjpsF5h9kxX+GnyLDdb74u3/03pLTdtSNtwkb7ciLetOY+bKj/I
	/A==
Received: (qmail 291412 invoked from network); 18 Dec 2026 13:00:00 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 13:00:00 +0100
X-UD-Smtp-Session: l3s3148p1@+IReP+diwIoujnuQ
Date: Fri, 18 Dec 2026 13:00:00 +0100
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
Message-ID: <ayUgQIqpnEyC_993@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <ayTwdT_tktKzde8a@shikoro>
 <ayT0BLcnzMCeEt6T@gmail.com>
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
In-Reply-To: <ayT0BLcnzMCeEt6T@gmail.com>


> > I assume the drivers you changes (ltc and pca) have also been used in
> > this setup?
> 
> Yes, but with more focus on pca as we decided to go for that one.

Good, because the PCA changes are more intrusive.

Even better news, I just found out that one of my newer boards muxes an
I2C bus also with a PCA9544. So, I can actually test v14 then!

