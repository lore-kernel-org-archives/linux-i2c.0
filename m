Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903894;
	b=UmxQxkiAAO+4fpTn8QKStecZDVMo/0YxcB02wQarsy/UFPCstit/0WuCTv8vTjn4aXsk
	 eIySJhhlYSD4Cdn0zg3oNXNIbcW5EgucqUvPGoOSQzlXsqoW9+LMF7CpXwo1BZoCFgCWr
	 HtqeLQLZFIoj0b0PFUJAiYYjS9KI7tGtq84dG0AEGg/id+r3RxYNudD3jFPBB0imIV/Mt
	 q+mUUX6fHl2NwJnGXT5rxTxrk9TVsEbd/B83JLE6V1HaJtHWyqRM/ETo88qLcA5oNultW
	 79QSKorVE8opteeywUQXAKY/8IQdvbOiLNBKN3vbK3dGnisfIpAm2m751lHKXvUDyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903894;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KzxllkxEP8M8dJhV7IHvafxVB+49hj8qBpYNjC3DPuk=;
	b=0R2lW7vvQny8E+G0XZFmOwwgPLlcrSWPK+bkPiJ6y0GNfu36fR+MWVtWD0iUV3bRZlKF
	 k/Ojh3KWkpxFqQ9fJ8O5nYBicuc6lpY2HNIzs2e7RMKX+6Hq4cfgwbf4H5aeUFqTf4EWB
	 KjYbKjYxPjqQZiJBZ7gK7798g/PWhtMs1G+isPIuchICsuAovBUKY3rUE5hDOp11jgBgW
	 AoUnmP4sgTdfiNdG5oBknGz40ctMYKGdsotWrYXKqI1WP4+X+gzOn1HSVwct3NiN8YPbz
	 D+A6euIjSL8EJOniQlBLpKPyVkx277f9LTGig0B7PuH5V2Wou6e9ry8kWVKPnAus0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFkYsJIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEFB606A327;
	Thu, 10 Dec 2026 11:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFkYsJIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7DE1F00A06;
	Thu, 10 Dec 2026 11:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903893;
	bh=KzxllkxEP8M8dJhV7IHvafxVB+49hj8qBpYNjC3DPuk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AFkYsJIhrAamjzJK8V51XumsA3hlukVDLCMRtITMVAJPMCg6WKo9FIKsBBmstEikm
	 xyWN93Py+vE4/WHLg2FaX/wSOOZ+ShSW0Lg1TqaDdiawqaeH2GMI4TrlWP3Ro0KwYt
	 0OdESkoEM/Mq38E4Nh1SPmwhtDpqWcV3b6Xx9xuvau2CXb1iGSsDfajF+KY9y2BHXQ
	 dWgnNGZDkClS3CFZ/FOrrrTWyKJhqmkQJteST8yWLnT2Fl8TDGmxFohl+zFAXkDI9Y
	 ddU5pAoFOheVFh3N0b02k3QUsI5DsG9gd+N8rZvoGhftyKdpQ4K90R7Ww9s6QmWZNI
	 keIdrJuqnYGoQ==
Date: Thu, 10 Dec 2026 12:58:09 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, 
	Shashank Gupta <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>
Subject: Re: [PATCH v2 2/4] i2c: octeon: Add error state recovery
Message-ID: <axqQJvu9flEf_hyS@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
 <20261113134128.58826-3-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261113134128.58826-3-paul.cercueil@bootlin.com>

Hi Paul,

...

> +static int octeon_i2c_recovery(struct octeon_i2c *i2c)
> +{
> +	int ret;
> +
> +	ret = i2c_recover_bus(&i2c->adap);
> +	if (ret)
> +		/* recover failed, try hardware re-init */
> +		ret = octeon_i2c_init_lowlevel(i2c);
> +	return ret;
> +}
> +
>  static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
>  {
>  	u8 stat;
> @@ -265,8 +276,9 @@ static int octeon_i2c_check_status(struct octeon_i2c *i2c, int final_read)
>  		return -EOPNOTSUPP;
>  
>  	case STAT_TXDATA_NAK:
> -	case STAT_BUS_ERROR:
>  		return -EIO;
> +	case STAT_BUS_ERROR:
> +		return octeon_i2c_recovery(i2c) ? -EIO : -EAGAIN;

The issue I see here when sending a write followed by a read,
where the write can be a command, is that returning -EAGAIN on a
bus error during the read makes the i2c core retry the whole
transfer. The target could then execute the command twice.

I would recover the bus and just return -EIO for the failed
transfer.

Andi
