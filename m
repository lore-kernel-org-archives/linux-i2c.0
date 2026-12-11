Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988215;
	b=uTm1s+TCUEhxio3Hq29C6Qw4qqXFT8TRXGe53KjWAta7wFPeWrt2h7NyT3dR2igWUx1s
	 esmhM14iQHwzclpASWkq/UubwiR6LM0yF31oMY/EJ9BujEQf/N62MSzv+h/lJtWtyL5to
	 oBCLpwnkUy6eGzwAd/ElMQXfYLBbs7siIfeVTvPzRftjfisaP8AkDdPjexTxXMl/BA+D3
	 HSHVnKegh7fCELbXD7p4HnkVwKAGWTh4fuzKHtZTrgb5GJ7j3W0cLrEgX1P2Fo2vzs0Cl
	 YNNL6ssmayj+/Lz9lSJoSPYRNXqV1NmZialt3b/BTmkBZfWUNZfCgqy4qwI1hSpjcgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IdgpLNZiyt88s71jdr7sLE+c4YN++xr9NSlxKC4Vq4k=;
	b=qb+wEst6ujw7cq2PRA0+UlEeVOmMh2P7PagSOFKwXr1htwz13d3M+9biGr9+9aEuLgan
	 5XhTjYiFenn0P8NxYO1l7rZ/TydZU7rBdMogGC6eU5SdJVrEpff/ZAz9sXws865xLV6h/
	 5kDjSG2rqTZJ/eHwV2C0KIg++NEsvKR+khpP+a1dAB3RoiusK4SljCRZnn9fopnvi0xLX
	 5mdTq5bP5rOSdQadacf79Rove9LTaZmHP6zU2tRiUG4/l0P7q2y1j7bqEUXyMKfB7dohp
	 PmL9ykhAi2z3+TkeuNsijVlwmypC1pi1nk+mbuOsggAGddm0s6NfXJ7K5E9tUO7iTRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lRBv7/t7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FEE606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 11:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRBv7/t7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDB21F00A07;
	Fri, 11 Dec 2026 11:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988214;
	bh=IdgpLNZiyt88s71jdr7sLE+c4YN++xr9NSlxKC4Vq4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lRBv7/t7VgvMbjF4iUZFWQ2NWD1ODag0umU7mZLp7HXjzQiM0pmaHi8o7n+WsRkal
	 Y4Hvi7Eef0TMKb7NXpMfdelRR8pS6vugQHdrjRym0tEFT16SUgywXJ2vXs07Yz5gmu
	 FIcvoxOJ2/z0VRIw/4TLyNCMLII2ZylBeb5VO+A4EXATfzshGr2/NjYvI2WxSwiH9z
	 9TfLMkIH80sMw5hVBtEkfhXFB3dYcvQOW+AUP2JOrk2U1KK5lAKlg/jFSqI/DxRIVV
	 eB0+P4yZSv3gtLkOQdsoqhjPRJkDAlUv7XRjgoQ1wqDH1h5ixXtgnzeF+esvlNTDTB
	 7tweqIUybkyhA==
Date: Fri, 11 Dec 2026 12:23:30 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wolfram Sang <wsa@kernel.org>
Cc: linux-i2c@vger.kernel.org
Subject: Re: [PULL REQUEST] i2c-for-andi-fixes-7.4-rc7
Message-ID: <axvb-0pjIZ8CWRPp@zenone.zhora.eu>
References: <axqV07PY30jDWPCc@shikoro>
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
In-Reply-To: <axqV07PY30jDWPCc@shikoro>

Hi Wolfram,

On Thu, Dec 10, 2026 at 01:06:43PM +0100, Wolfram Sang wrote:
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:
> 
>   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git tags/i2c-for-andi-fixes-7.4-rc7
> 
> for you to fetch changes up to e8cd356c55387d0713f613c906e535fe7fcdda5e:
> 
>   i2c: sh_mobile: Disable runtime PM on probe failure (2026-12-08 23:03:05 +0100)

merged in i2c/i2c-fixes.

Thanks a lot!
Andi
