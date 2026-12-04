Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376996;
	b=eEAknHPPecKNDvNecwNpcjjzdyX3Yimf0eMeGSgmQSPThqG6VTJsHgRz+FCyfaJijcwr
	 eECCtfGawFIu59ntYAZo0jdsMJSf6sS0izAa2bM683U9EOXGgjH1lWWlqhRx/L0eRxIpj
	 4kh463f1QUk0KZvcyB/RDXbvpiIpMMsY3firgM105lQ99jQdWTOnWbTxNmcqAJIRq9WlG
	 qjso8UDd0qQgdxLi+qI16nV1X8XXNs14zHgx6dkH4LEE8s2M/76T+JUlC6LCvT1EllKYa
	 WXt0Vwy+G/rPL9M/HnElA8+vvF/uaFGOJcqCMGP+1nbVrMM/v4gv9O5jkptkoB4ovPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376996;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=ya7uGmC5rJWK10+0lDO6BS0w0upuOKNmxR0y9TyMPYMKw+tj4oBO6+yhEVL8CU6lrifV
	 4+c4tEVuqgrBZzK/5KzyL7oA1vxQgMu+YbHO8LO5gTCyFuQyPXmpFQfoICnoHk42sxD3f
	 mcI6Fy+vsSp3q1lTzClStVmvu/OmVzdmGwrrY+b+3CCIaBFkciRgH9ITiPYLO0yFmV2GD
	 dyfM1WaxosLHX6H75Tic7Ix9uU9t3/gdpiveHzBSc82/Go/ebAtWV7fHeMS0ynUtKnb/Y
	 aRU31rXUyPOlaUBxWDtMrRRS0Yh7B01+sxvl5YarRO0uiFC+Ev0k/nHmBKKCg1cka7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0463606A32D
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 09:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0463606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 913B3C026D1;
	Fri,  4 Dec 2026 09:36:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5528603C4;
	Fri,  4 Dec 2026 09:36:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D22111EA187F;
	Fri, 04 Dec 2026 10:36:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796376993; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=nKrGXqfT1gMFUViNDYhkN5SwYDtV6E7GkB4sV0P2jpD/8Y4ysIwAVbdmv2xK+wLnysZPEb
	LlaCydhQQKxUZBr5Jh44KJsaqsMekjsG4QBCsPR+J/ZstmOYrRhkh0zdGfPfa3ezKaKPlE
	2t7ngJbIbK6U46aBN9zAjfnRASGoAMtSjM45ss4eEcxCNCFTwXDiuw4GPqjftRdTYODGzJ
	FzFoI8IKtkgN0cyak6F++2cND3qRVyiuBQIGmCGbz71bPINzpsuGP4cLPv3zqViVIjEWHL
	aVLUja3LvUOA7hcvDrBm/09hOGooAl7q534pMqympTzCMEbmCBP9+z5C8ClBMw==
Message-ID: <5044bc7b-5e72-4a64-8ad3-ecbb78dcb875@bootlin.com>
Date: Fri, 4 Dec 2026 10:36:30 +0100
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
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID and
 adapter name
To: Peter Korsgaard <peter@korsgaard.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
 <axAkO0pVqJYOlm5x@zenone.zhora.eu> <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 10:00 PM, Peter Korsgaard wrote:
>>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:
> 
>  > Hi Thomas,
>  > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
>  >> Obtain the bus ID (from the BC point of view) and adapter name from
>  >> platform data. This allows the specific definitions to be removed, leaving
>  >> only a generic adapter definition.
>  >> 
>  >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
> 
> NIT: s/plateform/platform/ in the title.

Oh nice catch. It was not found by 'checkpatch --codespell' nor Sashiko.
Lee, should I send a new version, or can you fix it while applying it?

Best Regards,
Thomas Richard

