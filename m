Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032906;
	b=efgCP7s9x9YJHePNizG0ePq31pb/KtvVMu1CEc7K1OOm1BlVa//yNnbPwxrMafSQw+xR
	 URHqnxMf4yxEpK6w30cQjUFqfZFegeNrkW08N151X8Fyf3BiERXXAY61FGrq4QxwV8pvy
	 dkE853cEp+5AgdzD5Oz/QeNEnGGfIekLznhajeBXnITQrTPITK/LQkUdDztCRYKtSW5tb
	 8ow6IU3kp267Uy3MPvsCfEFTGdGGFk+b+WJAZ6TBNvQvISRNmCmjo4qTBKg9jaoWCaYia
	 ad+bzpqtAL2wwp2mst2W0R7ZqJqbI4g9ulnUW6sb9jebQCF6e2mB1Mc/vnxVjZoIdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032906;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iF/eMnGeeNl0jqcInheT6oy1ykC6DBL7saXqgTX5pss=;
	b=wZ9Cuziwh93oUq/K2z0l1SsGw1UzOWlj8OUNIfUiFhW1TpWpHlVph69wJvTZOvl/lMMx
	 /s+z2z3GEkkrQf9ZsNTQEz8X/Gx8gVErLPksTBAVo9tN/0M8BN9oQqz17KAdc+Rbth9/8
	 tb7dhvKAzWV+ptT9NBk/3bGCtFVeF8vAUM7FBDY7qVS9WMdnv0wgGL1aDh//9lK+gJRaa
	 a3WOXAzL4ViKTfECj1dF2tE7Nd29BgG1eHurJRZctakpRE0LX4iQHYsSFNnjEr0Vospew
	 /t1+PnWn9iUAC73+nM/54LnZJwZtnQtMFdskvC5f/wra0rKrx9/XdzMJjb8DpUzFSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRNLFQcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5A0606A31D;
	Fri, 11 Dec 2026 23:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRNLFQcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0BA1F01562;
	Fri, 11 Dec 2026 23:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032906;
	bh=iF/eMnGeeNl0jqcInheT6oy1ykC6DBL7saXqgTX5pss=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bRNLFQcJNp2OstI/ctWPwr2s6fqE/ygvFaohiYOHT/eO8W5F9vovdywSIeNpsPj9j
	 zCHx9dRtMcuYwDNx/ZwdySZoTFzFR3B9Eg3ho92twQRr6RJuMuOaNAAUdlb8Y7FVlb
	 7NOpR7Jt27meg5ra4IHzYeVCUlQ0X1ker0Yh/aWBB331JVwu7GZh1N7/HKw9/I/2u7
	 7WH24HBkvVAPNdXAlKutLvk1hAuxMXBsQZOQWhXMbttvUGcbo9aF0ZDQ2t1pQ1xtah
	 WjpfyJHeoA/YGuH/sbL9jrJ0GLTPEEdV10nRVMXg97fUAKr6FDv8Ys1lNZ+DMD5hok
	 C9n94M4uko5OA==
Date: Sat, 12 Dec 2026 00:48:23 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wenwen Fu <wenwfu@qti.qualcomm.com>
Cc: mukesh.savaliya@oss.qualcomm.com, viken.dadhaniya@oss.qualcomm.com, 
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: qcom-geni: Prefer asynchronous probing
Message-ID: <axyLpSdttQHIC9dO@zenone.zhora.eu>
References: <20261111090955.3378623-1-wenwfu@qti.qualcomm.com>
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
In-Reply-To: <20261111090955.3378623-1-wenwfu@qti.qualcomm.com>

Hi Wenwen,

On Wed, Nov 11, 2026 at 05:09:55PM +0800, Wenwen Fu wrote:
> When built in, GENI I2C can request serial-engine firmware during
> probe. If initramfs unpacking is still in progress, request_firmware()
> waits for it to complete, blocking subsequent driver initialization.
> 
> Prefer asynchronous probing so that other drivers can initialize in
> parallel while the firmware request waits for initramfs unpacking.
> 
> Assisted-by: Codex:GPT-6
> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>

pusehd to i2c/i2c.

Thanks,
Andi
