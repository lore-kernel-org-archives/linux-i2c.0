Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239162;
	b=2nfPaLufs3OcEc00qmW03op46BDwGZqFUHAa8bS6OybUO/5rENgSC75BjssrWamaYg7y
	 6MuRI0omB0Rt27Zc41WzhynjVaNfUqTm2iKPWcNHXO0v0YzjjhqdC026IFIPQHd6kbkiV
	 OSA7s2ZTj0b8Qy1gMPfuzOBWNzGqorhOIxzH4u8duk79o6cyKf5iUCSLWbC3BAfXk6g7J
	 hJHeXO1dbfpuddshqsl1cJDi5iAIL4BL7tleb1V2Hn814sOT0/HfkrNXtETk401RSdp3S
	 QLYKUEEEeOa3Bu5qPuavkDASudntFVY7aSKgK2W4tt3Hhl6ZHCxZS12DwezLbxYbvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239162;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8uZZOORpo14msO7rYOcC/w9mj8KqGtX+jTnNvpSrIqI=;
	b=kfmnV0puMXsmDjY/+htSIRDTKJ3dgaG5quZjVPM3SWtjpP/8dElxmma+zgGM1wVhJbQG
	 8Z/CxQGGSuJj/t4zwL4lPeeUpHoOePBVnwxa/ns/uYoTIMVupKCB+og/2B9dJimmUP/Si
	 n+W9ZrVgOlatUWOrLWoYagIIvIeMGozO4MU+KsOBFk3iMcX1PfqstXltVuEzh9wt50a5R
	 1In7loSEMT9EHqwRT0KY08sxTP/wlnwZM7iEZFVrJskwcvpmd6vZiCl3ZW3M7c8mdf9nz
	 eTsx6gV+uolv7YFZn/bm09jdqdtRu93FvxNT+MMadrolTY/WmhWD5620ZP5qFNF2yDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfZBV9Xq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA57606A31A;
	Fri, 25 Dec 2026 22:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfZBV9Xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907B91F000D9;
	Fri, 25 Dec 2026 22:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798239162;
	bh=8uZZOORpo14msO7rYOcC/w9mj8KqGtX+jTnNvpSrIqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TfZBV9XqroxqZuK2XXcB9a0O1YXnd/PTU2F76CvDF/YXjW4Mcnnaywtl8mrzqPD0l
	 BMDRIRqamisWNv+4nDmWMrCftEQaeNxcOvyv72zZ9dGB/UdD0VhBuYmzFTCXQwtNi8
	 ASx6X5VBKtGixez18F8VRNOxiGBN5h/euFeJnW7IL3QQ8LDkM/HMzuRl3lXbnIz2W7
	 RhBT8G9m0H36+ltTPqyWzQYZGGC42JbX8RdeMWaknB8zeOM+7fxagLnzL2oj7ec7Hk
	 V8YEGYWAuzd4i5uuIwROtv/+LvOGYFv2ciqtkrdP+2CfD3zYXUdG5IeeeXjmcVSNuC
	 8UOFwx/JGUKQg==
Date: Fri, 25 Dec 2026 23:52:39 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Chris Babroski <cbabroski@nvidia.com>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kblaiech@nvidia.com, asmaa@nvidia.com, davthompson@nvidia.com
Subject: Re: [PATCH RESEND v1 0/3] i2c: mlxbf: Fix master GW corruption
Message-ID: <ay7zdpIB0tdJOz5N@zenone.zhora.eu>
References: <cover.1795203929.git.cbabroski@nvidia.com>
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
In-Reply-To: <cover.1795203929.git.cbabroski@nvidia.com>

Hi Chris,

> Chris Babroski (3):
>   i2c: mlxbf: Fix master GW corruption from unmasked SMBus flags
>   i2c: mlxbf: Use GENMASK()/FIELD_PREP() for GW fields
>   i2c: mlxbf: Remove unused slave GW PEC handling

Because the last two patches are independent from the first patch
I pushed them to i2c/i2c-2.

Thanks,
Andi
