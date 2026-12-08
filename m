Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.201.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727151;
	b=ZFlqSt/IxWKD7ZYPB/JidU9PalJAdSi5UXJcy3P2I4NoBFXDlc/9Gp9M4jNpdDCbj29n
	 Bqx192k2LEyA1pNnGj/5xWoSNfgJM0+d/zYCCQ2fRbk6tDdSpueSFqPIhPqQVWy2+jdPh
	 y7MalrEj8PhrxAbDhi8xie56ceElB4f4eZGV7CToZXM46bBzhGEe0NiPb8U7T7g7AW1OF
	 PM4SYhQ5yV+VydkhAvGTKKdmpvaZZwJASpzOdgDKRfoesDU5utVZDWPhXII+lxj1OrvjL
	 FUeMzyuElJsP4rqHtWXOQSCVFbJNG/vDVTVtI/P4zRIS8GpkuZI3JGAzE8MS/g0zhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727151;
	h=DMARC-Filter:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ZLMpGHuTghejLeuQ5qQ90xtPJTqT/pX4NONT+lU7FQM=;
	b=MOBPJtoE/0kdesV0VuB5u4O7VRnUpqIYeToPIcPRutreRNygkvj0zTne0svrxWPQzomP
	 UeNXDwbn4s1n2b8+jW72KbS3+nv1P9isrvTCL3BIsCd15eiuM8YqeQ+WygPs2PtJxAh2j
	 XU+BTj2e7P7DOXJuCQ1CfKBMNW4vudsO4FoXegtM8/psgd0uLdYwVReXd41r8ap0OSimv
	 4yfgtqLY6s6eAj8jYRb/nAa4GOjuxj68twCE1Pz3OfSXcBVJkL49w+T/5vZbsiXFbNXhC
	 R4d2SmqK2fGyYYLiIyOFEi9ZCxlJIJAauJxTGywYlalgqU8Hq5MsHDcUJ8vXUhry7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=walle.cc;
	arc=none smtp.remote-ip=159.69.201.130
Received: from 0001.3ffe.de (0001.3ffe.de [159.69.201.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22317606A32D;
	Tue,  8 Dec 2026 10:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22317606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walle.cc
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id C8A8619F;
	Tue,  8 Dec 2026 11:52:22 +0100 (CET)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:52:22 +0100
Message-Id: <DNFAM6E6I98Z.151QOHTLHFT62@kernel.org>
Subject: Re: [PATCH 1/2] i2c: imx-lpi2c: fix SMBus block read with PEC
Cc: "Carlos Song" <carlos.song@nxp.com>, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, <linux-i2c@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Michael Walle" <mwalle@kernel.org>, "Dong Aisheng"
 <aisheng.dong@nxp.com>, "Andi Shyti" <andi.shyti@kernel.org>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>
X-Mailer: aerc 0.20.0
References: <20261104121108.659820-1-mwalle@kernel.org>
In-Reply-To: <20261104121108.659820-1-mwalle@kernel.org>

Hi,

On Wed Nov 4, 2026 at 1:10 PM CET, Michael Walle wrote:
> If PEC is enabled, the I2C core sets msgs->len to 2 instead of 1. The
> length calculation for the second receive command assumes it's always
> 1. This will lead to a short read and eventually a timeout because the
> PEC byte is never received.
>
> Take msgs->len into account when calculating the remaining bytes.
>
> This was tested on a board which uses an IPMI SSIF BMC.
>
> Fixes: efdc383d1cc2 ("i2c: imx-lpi2c: fix SMBus block read NACK after byt=
e count")
> Signed-off-by: Michael Walle <mwalle@kernel.org>

is there something missing for this series? Or is it just the lack
of time?

-michael
