Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288099;
	b=lKv7iv2nv774otrt8fyo367MbHxnBism921/rhnw6zSJF0xM6hiZelFx5N1TpMvusLNp
	 rdtiSxumMD5qZREkG8rSdTdSDiNfQ7Hz4wRD8tU7pilAdU/kUD2WzuW31MHy70lHbpxID
	 PhxXAzV8/2ChWpsfXmn3CehJ8hDPB+8UlmC5O7rkPNEI27lacY04PWviFMs0c7fUmcm71
	 Z0QtJh1VpbWr4sM9jWDP1v/hBFKx3oNPwbzdHfJ+Xc0O3bLWmac9JUJyGn2LLi8x5t1TT
	 xPrCjIdGc31qtkyyIOulPw8Ar8TJ22qTUo4dDv8/pyn8NYAmiPK0vhEpDS+hIRXZgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288099;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Auga0CuqzJRWge5DG9iuIULLKfH34/Xy2lf01ztFsu0=;
	b=Q4UzcbnjOWXi8OzTYi69xo2tVb1NWhpVptpw74H4dqJ3BTNJByNrYdrQoDQcyCxNaNdO
	 hYx6DcsUY+VWzTnVDiMicRVE72tJhAKIZEqx9dwWlYa8E+PwYKEYnPwS123mwZTzSoAtG
	 1loEo9vUQI5f+Dxm8LecFaKauDpfeZ88mutYMZEt5p+WLN+JcHhciKFMx9uSIG6qI5LnT
	 7TZGhncpz8WsE3s/MKsVV/Kf76No4Dov2OOiFo3sGPhsgvMJLq12IGOYATfYEUceSRUVl
	 3ZyO0IVhGoKFGAPSZcnKs5OVjl5FT02aYfLtEywVwkeSrtZmUyb6skNVUKPTZfO6OZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEfI23YI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC06F606A31D;
	Mon, 14 Dec 2026 22:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEfI23YI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA0F1F00936;
	Mon, 14 Dec 2026 22:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288099;
	bh=Auga0CuqzJRWge5DG9iuIULLKfH34/Xy2lf01ztFsu0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IEfI23YIkQcalQmyHkz4HGL2XF2vLz3TT6JalwMw3olYGiB3KpxAwhwnYNtWcj1WV
	 fO+x65PSk7Ddq91mXGElOMFbKybkbHaRST8v7dIo24KPLrZePHqJ9Yl+JPX/BUilb/
	 zpUzqjUQi3o6yxagH9wcc4hNOLUNRy1SCIxjpxoJCB78fg3yyAHhISyvNbQ33USbvW
	 4EAYKaT7RSHJzp4GD6MQMs5aDml4oBe5kF4NVXCdXe2BDBvvLT99XsQ/1ac7bpDgIg
	 nv7aBm2DSaDBFZI6E+0ZQXMcIrazNa+eDosmBm68ui9BdKHFO6o+g2hycGj9B2Jw0o
	 VXF26ELG8e7mA==
Date: Mon, 14 Dec 2026 23:41:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
Cc: Peter Rosin <peda@lysator.liu.se>, Wolfram Sang <wsa@kernel.org>, 
	Patrick Rudolph <patrick.rudolph@9elements.com>, Phil Reid <preid@electromag.com.au>, 
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Sanman Pradhan <psanman@juniper.net>
Subject: Re: [PATCH v2 0/4] i2c: muxes: pca954x: bug fixes and cleanups
Message-ID: <ayBv16Fl8mnmAuJi@zenone.zhora.eu>
References: <20260903234410.1896930-1-sanman.pradhan@hpe.com>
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
In-Reply-To: <20260903234410.1896930-1-sanman.pradhan@hpe.com>

Hi Sanman,

> Sanman Pradhan (4):
>   i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
>   i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain

pushed to i2c/i2c-fixes;

>   i2c: muxes: pca954x: use sysfs_emit() in idle_state_show()
>   i2c: muxes: pca954x: constify pca954x_irq_chip

pushed to i2c/i2c-2.

Thanks,
Andi
