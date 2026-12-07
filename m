Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.79.152.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628042;
	b=KN7ICiPL2fq3omK6stHBClOgeT3XzLCqD0D2tAncanmCTQSbraptsv7ogbKyp8FWtRKY
	 +z/agYZuzaIJRWXaBfoEILgZZaiSdcxgBhoem0I6HQ7+QvJsP/UU5uxdB7iNtEtjrvryi
	 tfmVdi4zFQI8dCJ6XsJMuvjiwj5A/1xBi8DprjgAGBkJvJEzRYDa6Ww+zit2Fg7h9JYKd
	 VSCBUlYXrQpPnu6FmLFqUrGG6RK1SUK6XVTt6ORwl5MVaUtnC+m6P1049Ae9Kn/vez3vt
	 8v4L9oR3r1Rb/iZs50FUETlsnZZpIp+RW2EA2sEEDf4q8/tRBJSesGQDCk7LyOkHRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628042;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CRM114-Version:
	 X-CRM114-CacheID:X-CRM114-Status:X-CRM114-Notice;
	bh=4k9jRhjnMcDCzBEyq5e703mYZ5i83KETz6Hu0CilkrU=;
	b=oZLJ1iGB19DSuitVdBtKvdWL3n0aYh82bqepjGgy4GFTDCF77y6LBSisCUBZ57UOXHJd
	 lCODKa8SBtQHruQma0laZyuWFeu8Oq9yT6P40byx1NvVPA8vOmuc7VGQxBzDUPf8Na7nO
	 mPhKQITz/en2PN5/KbourFWOsPxO8TYjkNoQ1KC5IMVOzLx6GNgxzJm/2us6ETWenW+KH
	 mMKCe8NtysKLSp2f7t/oRDt6NtiFN6fpux8Vqn5DIQ4UOAMNrar3cttPPgxlWnqvk7U7n
	 CLam/ZFYk7V5NeUGdDDgezblRCzczrEr6YH+qa8sQRkp5pdDfksWsWenq0oclPvSF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mleia.com;
	spf=none smtp.mailfrom=mleia.com;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v;
	arc=none smtp.remote-ip=178.79.152.223
Received: from mail.mleia.com (mleia.com [178.79.152.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60377606A31D
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 07:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60377606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mleia.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mleia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796628039; bh=yIfJH0FysmLotGE+lRiV9IXmDxIu5/iloOYll/77z2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W6WzKs9vMunXWdqWb+HC32VEWwmjjX0u6i9cZg0437RIpU+hRoR5rny1abKAGsOom
	 iMS0FpsPPOTCF0P2Mc8IoyjpDKdwgBCm7c8XNN5xm7q/iKUj7Vp47oPH3VJkeqXV0t
	 K3Jc1C3/NVWB+L7Nwi6QKZ6RnRjbOpxpn+syMbRqlc5gp4/XCAAluGiASTdxISZB2a
	 xL0MrcPXJkQyE6GAFlJw32IITGeQc/6Gk8NvZVnzLF5MahuTigm6qWEFLDOGygzCUz
	 PFvtSEb2IHiI5glP/+T681f4omIoo5lhVuk+3vTv9L7jnDu6Wd90tjL/2QerWFcvNu
	 uZ9ObQ6iwXS9A==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id CC09541726E;
	Mon,  7 Dec 2026 07:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796628039; bh=yIfJH0FysmLotGE+lRiV9IXmDxIu5/iloOYll/77z2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W6WzKs9vMunXWdqWb+HC32VEWwmjjX0u6i9cZg0437RIpU+hRoR5rny1abKAGsOom
	 iMS0FpsPPOTCF0P2Mc8IoyjpDKdwgBCm7c8XNN5xm7q/iKUj7Vp47oPH3VJkeqXV0t
	 K3Jc1C3/NVWB+L7Nwi6QKZ6RnRjbOpxpn+syMbRqlc5gp4/XCAAluGiASTdxISZB2a
	 xL0MrcPXJkQyE6GAFlJw32IITGeQc/6Gk8NvZVnzLF5MahuTigm6qWEFLDOGygzCUz
	 PFvtSEb2IHiI5glP/+T681f4omIoo5lhVuk+3vTv9L7jnDu6Wd90tjL/2QerWFcvNu
	 uZ9ObQ6iwXS9A==
Message-ID: <e842369a-4a9e-4586-bb17-2f00a0f96742@mleia.com>
Date: Mon, 7 Dec 2026 09:20:37 +0200
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i2c: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>,
 Andi Shyti <andi.shyti@kernel.org>, Robert Richter <rric@kernel.org>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, George Cherian <gcherian@marvell.com>,
 Peter Rosin <peda@lysator.liu.se>
References: <20261207032157.15535-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261207032157.15535-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_072039_854107_DD048081 
X-CRM114-Status: UNSURE (   6.21  )
X-CRM114-Notice: Please train this message. 

On 12/7/26 05:21, Ethan Nelson-Moore wrote:
> Many files in drivers/i2c contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few formatting issues
> noticed while reviewing these changes.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/i2c/busses/i2c-mv64xxx.c         | 7 +++----
>   drivers/i2c/busses/i2c-octeon-core.c     | 5 +----
>   drivers/i2c/busses/i2c-octeon-platdrv.c  | 5 +----
>   drivers/i2c/busses/i2c-pnx.c             | 6 ++----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP PNX

>   drivers/i2c/busses/i2c-sun6i-p2wi.c      | 7 ++-----
>   drivers/i2c/busses/i2c-thunderx-pcidrv.c | 5 +----
>   drivers/i2c/busses/i2c-xlp9xx.c          | 5 +----
>   drivers/i2c/i2c-mux.c                    | 5 +----
>   drivers/i2c/muxes/i2c-mux-pca9541.c      | 5 +----
>   9 files changed, 13 insertions(+), 37 deletions(-)
> 

-- 
Best wishes,
Vladimir
