Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036478;
	b=e0EerAtKPSwz7brnQV0qrI6VVbwJyh8lmfVQoL/2LpDLqBQahx2niQChF0nsOnN/Vsxb
	 UknjhiEHJD3uvNlh+odRWROm3MXhYme0IApaO1DNIZpyw6uZhNC3AtLBjUg0MuS91nQ+z
	 g9sPAVKGXjzEGTPHZXvuxDg8RnotFsniLls6nYAtB1ejyrVQEZaeF2wfbNgAXMxDjmrpc
	 +QbsJjU39kogVoP2Fh7bnasUQHsn4V/7sX8JIAYSewmx6hoD6LfU7PcJEj0xdfxUQ+/Io
	 e7XTycQAJ0n8QO1wInreliH8PSxx59D8Vfd3333GpZHEFNZnYpW0DuDPhea+Zdvjsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036478;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NBheR4E2Qy1ikuFB6ZUFkGgER8TNNJqHO4zntAm8OTI=;
	b=1kk3skxh77wH7Zskgq3ZjnoAJlaHU+fCPjPRXr/ZOmL9qUbELeDhoTBdhwqfoIn6mDkF
	 Y+cgRjrT3ZTHH7GdljMXuinVaqnWeYEIapBsVJaJXsB8sIbjaUhyw1D5Fp/ZwQxCStO5J
	 3FApQW2mGFR9RjqSu+a3Vw4pUgiV+Vd+XhJ9i4CsJeXYrgQbXV1BkuILqo8tQLSIIg5mH
	 zLESe6Vt6W0h3nxSiKmL/m6u7brkQErsE9M/nZTXCtpMktdn/WeH5UgdGk8rkd85IJa0q
	 I95VI78CMtVb/4B66q3liOKUYXEKj8PsEDDFGDmKpMzN7pEhBbU1rBgJL38XudzuDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLM8l2C2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD72606A327
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 11:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLM8l2C2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070541F00898;
	Mon, 30 Nov 2026 11:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036478;
	bh=NBheR4E2Qy1ikuFB6ZUFkGgER8TNNJqHO4zntAm8OTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aLM8l2C22O/sf6trynXnOuYP/BNLnoZRcVXCbWuOJcNaq0X7grN4K9ALBmCIhn+w7
	 aRWX1sRj3fEUYF5uKo2aD9OIifK7I2YEPsvLX54jSD/2RASVoDknScDrUCnWJ7THBg
	 OFHvIWOKMajwYk0TqSrC6evoHREshm9BZgL3SFl7g8Qh0JJ95i/6V4Y1F+zYBJdGYE
	 eRSjntn0NPd9Ayu2IJda+uGwRq7hjKLZZrTB/MNHKclgDbYvjgjM1VfkEpEvq2VJgs
	 /tNtbomPXxUEtQ4FLWdNjlC5K1Hp6V3D4LHRoUU5bPguEFqCPn3lDFWay0tg80fJBE
	 qvfavGfHXTjdg==
Date: Mon, 30 Nov 2026 12:01:13 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Felix Huang <akafelixab@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v3] i2c: diolan-u2c: Use __le32 when reading serial number
Message-ID: <aw1XXh58H0Pq1ZPD@zenone.zhora.eu>
References: <20261128-i2c-diolan-u2c-unaligned-v3-1-a1343865404b@gmail.com>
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
In-Reply-To: <20261128-i2c-diolan-u2c-unaligned-v3-1-a1343865404b@gmail.com>

Hi Felix,

On Sat, Nov 28, 2026 at 10:39:24AM -0500, Felix Huang wrote:
> Sparse reports:
> 
>   drivers/i2c/busses/i2c-diolan-u2c.c:290:26: warning:
>   cast to restricted __le32
> 
> Cast the serial-number buffer pointer to __le32 before passing it to
> le32_to_cpu(). This makes the byte-order conversion explicit and
> silences the sparse warning.
> 
> Signed-off-by: Felix Huang <akafelixab@gmail.com>

pushed to i2c/i2c.

Thanks,
Andi
