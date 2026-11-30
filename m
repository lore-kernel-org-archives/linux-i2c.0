Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998782;
	b=1V/4EvZfyt1A7QPp2YDKdc9NvG2CEeWLljeLzsC3fpw3ExWLTkhvdl/Kfb8Qb+/7FQzm
	 8rlA/Xhh+hKa/tlJJ7xZb0C4mLXfgGCCq80HsH17Ojpq9v1E004EMeVwGb0FsaTwlncIO
	 73N+TIMMxtnY8gWDppOADBYK+Q81JIGAK5FgyVbFmZTJBMRpf2UMAs7kZSBeNZJpC9BQy
	 TmCv2KrG2gb4W/vG4iyQ5zjf+09eFyjnNmW1ze6pe3qay4dd1UzMvy1QITYs7mzxqFZjR
	 oTI1iwo3GuZswpJlQj9JdzJTiBd9Zn+OTvUXbTIFTnW2p74asjSkKI8gnozphg6gpMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M1q9oJTmAMTanclIYXjqQl6dWLQZdJ0i+GlrJrsEvz8=;
	b=vRTZVLEhF9bb1s1dGiVCBERo0ITz/KoKdSR6QEoduM0YE6QY6enAaIPES7DtARjxM2jz
	 dqNTCGdFDDLK6eXGt413NyvFPjtmstE5qg25NusGe26YGdFVFlivEktTZ1ic6fOgg6nzF
	 lR18mrjyff1HuzV1EzGo8CgnPyW10cE2BEj3KmSIH6vnX+IuklBnA9jkwA9WCLvodu4WN
	 9yAdwck7qIiWXcROL53lACAeoGv2XJbuZdmoy6jkZ06KLkLmLjE8kzTo+PDCMM0quTBsX
	 SgQYDUtCG1Ai0sZJX49ugR9ZaPZeUYJrvUVN6HdoIt4/odQvCx04ln/O9YIoQp0FB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPOvwOWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44896606A31C
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 00:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPOvwOWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF961F00896;
	Mon, 30 Nov 2026 00:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998781;
	bh=M1q9oJTmAMTanclIYXjqQl6dWLQZdJ0i+GlrJrsEvz8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QPOvwOWMv+s0JhcNwKOqrQw9gGCi3MoMfvrdAU/4EpEgqSgbGEk8n4lL1Z0ThAZuC
	 jRHxMFYQwbsN0WrfoUBBog8rXaQLSzKgGm+tq6jlJwUeISzJ0XNXfZJAVhanHm1nAE
	 4hojgt18bPR0sKOuZNZV1yFwWUvDirI2cxqt2HJxXxVd5rYcK6W21C3xCGw7F19yHZ
	 4xKAH4/OVTXyFk0HFm36f5L6cxAQlSN5RlWv0ZN4HorsBxJDv2TclqeHdfspQM3HjS
	 zuVS2qtMcSPnbRrvDvHjMb6a0aBujRNHl+57XToPzqkASxDcxrIXJ8JIxCfz+INZ7g
	 5yy0EYqXaYmQg==
Date: Mon, 30 Nov 2026 01:32:57 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wolfram Sang <wsa@kernel.org>
Cc: linux-i2c@vger.kernel.org
Subject: Re: [PULL REQUEST] i2c-andi-for-7.5-part1
Message-ID: <awzD9YS6WcA0T6zT@zenone.zhora.eu>
References: <avmjPNGM-m-glmTq@shikoro>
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
In-Reply-To: <avmjPNGM-m-glmTq@shikoro>

Hi Wolfram,

> here are some patches I reviewed and think are good to go. Feel free to
> pull this branch or pick the patches individually or whatever.

thanks for backing me up on these patches!

Merged to i2c/i2c.

Andi
