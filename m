Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=GynFsjv1aVQwbhAR056APKrz4yFrCGpPn9dn/9ukPoHPGFnDPZj6HIKV/9ChpBPacDHh
	 JUzholMTb7/fN/Qpg0cNYkPyoFaxXDvU9gL1nuGc6mqRv/CyPqXtCTSdNjxROtuNshljm
	 7UKJJX+QEYaabWYZOgpYE9w+iUd5eUGmshQ2RmYdNDnTEUvgRz5kHvm/Ea9LMRrkfaIW7
	 yL7QpZD37zDKMt/8KwjW1KQ3A+mJjzyAD5ndqmxWLkjRoMtH40Dl+3dVKFOmxOj4ykMQi
	 R5eeeAsUHc3LW9rTD6Mcl8MCkB/CftrczhpuiE4EK/W0MLjZFvv0v0oovboNyHdLZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=d091zAbzOqkDtnVQ6AINl3szxJx8pSgsy6wZ1j7mZFk=;
	b=ImZrepHobqA0sAeOiY3CpJwjf0UG+VxZFJ0v2AOKhq5wFMDReQgnSI9Yc8sLVO/m19rO
	 gd0rp2zspDZ3EIKVCfiiysBMLfD2so/zYWIqQfWV9S9Qrg5jLiYHDhaH+axs4xu1rYnch
	 yuR5ukTNmpmTi4aJPTjh2GXhmO0khdbOdGuABs3bdwrAUPlHLTx6SIaC4EnrTM9PNizIT
	 djXp1NiDC9U9xGCST0Fe0NWuel0IRZGd06w/e/poagFr0Um+hQOp+q5Z5B0Q+Do7E/lIE
	 6s713RPItS5vl2vqO/+DjhqLs5hYhbhc3V9cJ2Bhy58rmwf9aNsLaQmrAPLf2cLIHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FGWK1Ldn;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7409606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7409606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FGWK1Ldn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=d091
	zAbzOqkDtnVQ6AINl3szxJx8pSgsy6wZ1j7mZFk=; b=FGWK1LdniqxnSDR4Ge0c
	m2NdzXEPUGQPV9M+YE7IggMCsyBWxjNnPDSGCTCk/NSmVBtpbRL1r7QLuS2TuJ/0
	PMt2BFywFv3eFk8bDfqWySinAgyX74LVS3Hbgcw/NZeuulR0YxtDWp+7e8aV6Ru4
	eWuAX1pSm/o/vUpTO01iWyIHQ1xh91Xe09MuMh1mpDc5XgYxNQKocr7h1OEt0Zs4
	u6MYo4yjB85rGB6Uo7ttTmWg05Ct9rm4T5WeKaqJAWUVpDs4rdyu2nD+HpTCizAD
	543uFVQOwfCCoQM/sIg7thz5EAozvt+FI+B2ssMOrvRG2pJBA6BhPdBZSiLag3Br
	4A==
Received: (qmail 221378 invoked from network); 18 Dec 2026 09:43:52 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:43:52 +0100
X-UD-Smtp-Session: l3s3148p1@mozzgeRiXswujnuQ
Date: Fri, 18 Dec 2026 09:43:52 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 7/8] docs: i2c: i2c-topology: add section about bus
 speed
Message-ID: <ayTySL3sl_u8J5Cj@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>


> +This is probably a bad topology ::

Can't we remove 'probably'?

> +
> +                     .----------. 400kHz .----------. 100kHz .--------.
> +    .--------.400kHz |   mux-   |--------|   mux-   |--------| dev D1 |
> +    |  root  |--+----|  locked  | 400kHz |  locked  |        '--------'
> +    '--------'  |    |  mux M1  |--.     |  mux M2  |
> +                |    '----------'  |     '----------'
> +                |  .--------.      |  .--------.
> +                '--| dev D3 |      '--| dev D2 |
> +                   '--------'         '--------'
> +

...

> +Supported controllers
> +---------------------
> +
> +Not all I2C controllers support setting the bus speed dynamically.
> +At the time of writing, the following controllers have support:
> +
> +============================   =============================================
> +i2c-davinci                    Supports dynamic bus speed
> +============================   =============================================

This list will be outdated soon. I'd rather add I2C_FUNC_DYNAMIC_SPEED
so it can be even checked at runtime.

