Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239077;
	b=WBhQcWu6iBKve3ERizwKcqqhvFVb2Yk7ynfVsglji8eHxuOsQbLt6y1sz+/6NU74z0Jg
	 Pcd5t6Azu82uFd4ZLjT+Ckcz6cDUpmYjwnDkjBqrq4ZgPVH8cDAlk+kROvqILCIbDDvt/
	 deHoIsuqhPSWzmlzUCdaHaAl6L6PSbBJLqTtWcZW55If5vtuR41AMZHPkCGOs1rz4+OWl
	 GjO25MJDL5WQcp87qN308zt4cFiv37BaJy8VQscJny9qZhNlPkDWxNOlUg8Rl3p0ayTRL
	 IBATKWzq3HgLUKYfXLHCKjsNrsejyFrN8fltX8WQEfIA7zVoXw30HpDWZyY35EQNLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239077;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zx2j/+EgUS1yNjvksiuWlMFHe8bneZy2QQpxV2/3aQg=;
	b=DfezsbMDMX/jZWvnRtrreyLm3bI7S5NJy10o3igyiqQNdbnEx0mZY13fiNFM7PSvYi5W
	 54DZKACqxaQZeRNf7CDaZThaQKCWNnTYHTHaGE4zDEiNHj/4kO/vkxWSC5TRQ+LtETy85
	 dS88bBhDscAvBSvWjIcldpsOfgg4dicQ3xWyGnZk2x5B1imuxiQCWyjduBhBhyHb++09y
	 DlojAwgonNREavXVQVkTmJIsRXFq81pAd2jtUHie24kfaDh8t7sqG71S+SSP0vyEmEYSm
	 VoCasi+NUVXA0K7uPSfDQvSkBg0M3FDb9TWnUt6wcZ8spj9NpTzj/b186a/Y+YXRAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nANybf3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA10F606A31A;
	Fri, 25 Dec 2026 22:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nANybf3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90521F000D9;
	Fri, 25 Dec 2026 22:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798239077;
	bh=zx2j/+EgUS1yNjvksiuWlMFHe8bneZy2QQpxV2/3aQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nANybf3nsdhLinUf2flguXzxIUTkaaogD3vdR/JknvqATBzRIurixS0qEzr8HlinL
	 CLP6vBHzjGfNc0I/i4MPAsNe/UdjzA5zDRmInNGmfxJfcmg1wSq2RQN5P37/gGXY1y
	 izdVPa6hkiejoAPUCL929cb8mtOfXNM87zLn8ZMKVsPaNlmXrzjvHuolPocqRq9aqF
	 f37hraq0ds+7jxh4XtsuCGN/IyoeRt0Ev1JaF0urzj2PMNyKt7oBAXSlQ0TiG5DRPm
	 TIszD/9cbo/2f7spclgN4kQ2z9X4zuuT8R3EweEnk7SQzUI1BRsd8OWdO05CgX0jIt
	 iiCWktTkAABBg==
Date: Fri, 25 Dec 2026 23:51:14 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Chris Babroski <cbabroski@nvidia.com>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kblaiech@nvidia.com, asmaa@nvidia.com, davthompson@nvidia.com
Subject: Re: [PATCH RESEND v1 1/3] i2c: mlxbf: Fix master GW corruption from
 unmasked SMBus flags
Message-ID: <ay7y_B2LAC9Oj4-O@zenone.zhora.eu>
References: <cover.1795203929.git.cbabroski@nvidia.com>
 <326154d0c86433d5eef5aa2c4b937dbf2af1d8a6.1795203929.git.cbabroski@nvidia.com>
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
In-Reply-To: <326154d0c86433d5eef5aa2c4b937dbf2af1d8a6.1795203929.git.cbabroski@nvidia.com>

Hi Chris,

On Fri, Nov 20, 2026 at 02:50:06PM -0500, Chris Babroski wrote:
> When the MLXBF_I2C_F_SMBUS_BLOCK and/or MLXBF_I2C_F_SMBUS_PEC flags are
> set, the flag bitmask values are shifted and written to the master
> gateway control register instead of the single-bit flag values. Shifting
> and writing the bitmasks can corrupt adjacent bits in the master gateway
> control register like the slave address used in read phases.
> 
> Convert the SMBus flags to boolean values before setting the master
> gateway control register.
> 
> Signed-off-by: Chris Babroski <cbabroski@nvidia.com>

I think this deserves a Fixes tag:

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Cc: <stable@vger.kernel.org> # v5.10+

I pushed it to i2c/i2c-fixes-2, please, let me know if you don't
agree.

Thanks,
Andi
