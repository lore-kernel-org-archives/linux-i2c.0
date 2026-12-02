Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225416;
	b=DDzsMMFZujSXYJARMSDvvlQJRmouX0ldSKHqeRlDxSYipbqKEromD4Lsh61lf/vPRQPa
	 M4kE9c6Zu69+xTPu2XBAMjKhtUq5M0DThpCNFrG+A+tzT/SyR4XQVm/EFJLyVsDHufsZ1
	 Gd4guzV2RfF3uDABEgIPgnMsoxaJfiXdDzHklShsTEr2Esnb+K64ovH/+x2nTFQNwzPQ1
	 vdodgwOkmnGpEs82htSEL4t8f7yQIpfkloCPhjiYPl88SnvxSfb7mCkVNZ3k2yXKdyCV1
	 npLduGfGgrmBJdfqLpQu+ETD/8+vt3HgQNAqNKf1pHe4Oh2FUu10h8HcliNvoxFZtNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225416;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=eXCNXruv2afbYXJuWtXnWzjbA76kWP2svc8mwzgD/pU=;
	b=0mRvfox7H+5QWKsmjZBCurjIUD+/FmvjzPyE4fdgEIkXuNgPNKwNZf8TmNWYrVaoFUud
	 BLMA4oBM7Lpe+rqDRXGvj5LA/dR143tgwZ7ng4FtJIT7H39hKpajZ+80DfR27MkIWKRGj
	 NdrMsGmw+vRl1QFraKii//McRVa7RLqB+Vsd0lc/G7mtQoNOvXy7m3JDRtd+p6Z8O1M6j
	 WRLQYq+Z67lfpypjGsOQUAyFEU3xvumdnJizAMgGi/zI7qihtQUZshPtWGoclCULS2hFK
	 DXgorTC5R9MJ8wPNNzxC9CwLyqBkKrjkzMZ3Gr/iGwedLzbHGF40RStW8AYPGL8IA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FlotrXzP;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3F1606A329
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 15:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FlotrXzP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9713D1A1785;
	Wed,  2 Dec 2026 15:30:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 635886075F;
	Wed,  2 Dec 2026 15:30:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3497011EA1B92;
	Wed, 02 Dec 2026 16:30:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796225412; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eXCNXruv2afbYXJuWtXnWzjbA76kWP2svc8mwzgD/pU=;
	b=FlotrXzP8mtzhUsBb3dIjuIPHJmUqOR3hy2euLMTK05yLt4Mu5kljgp/Iw4hVlzRsC2z5y
	Th7Mt6BBVDSW1C3Xqy8pElA2ywMDsIJqLgzXeUEHGJyanyqhci0sOtURmUZjBOuZ4Spbr1
	DJhT9cBN6pQfSYyujRVL08Zdow7FGgRJgnLJ9qbNHNo+nT6sUt5Awm3yyxi/91GvJROlYZ
	V01BedKTNN7HeAk9WtrpZV/0NSA93jO32cVjmp8GPPiVeKIvC5vacT6PmpOfxxdSr0cx4t
	+nKYk8rhLlJRivr71WMVERWaoBsayWI7txS5NRB+S9bMCeKafKgSXLDZMzIYWw==
Message-ID: <1aca5233-ac0a-476b-8b4b-960919dd86a8@bootlin.com>
Date: Wed, 2 Dec 2026 16:30:08 +0100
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
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Markus Haberlander <markus.haberlander@rosenberger.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <axApzd_cVguO1VWn@zenone.zhora.eu>
 <a153e246-df84-43bf-b079-b9b28df77636@bootlin.com>
 <axA1iEruty8uQSYr@zenone.zhora.eu>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axA1iEruty8uQSYr@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 4:15 PM, Andi Shyti wrote:
> On Wed, Dec 02, 2026 at 03:29:42PM +0100, Thomas Richard wrote:
>> On 12/2/26 3:25 PM, Andi Shyti wrote:
>>> Hi Thomas,
>>>
>>>> Lee Jones (1):
>>>>       i2c: cgbc: Propagate hardware errors when polling read status
>>>>
>>>> Markus Haberlander (1):
>>>>       i2c: cgbc: Fetch the status of a write transfer
>>>>
>>>> Thomas Richard (congatec GmbH) (9):
>>>>       mfd: cgbc: Fix use of negative error code as valid session handle
>>>>       i2c: cgbc: Use real I2C bus names
>>>>       mfd: cgbc: Add I2C platform data
>>>>       i2c: cgbc: Use plateform data to get bus ID and adapter name
>>>>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>>>>       i2c: cgbc: Add support for fixed frequency buses
>>>>       mfd: cgbc: Add virtual I2C bus support
>>>>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>>>>       i2c: cgbc: Register known I2C devices on the bus
>>>
>>> How are we going to merge this series?
>>>
>>> While we agree, can I take patch 2 and 11 through fixes? They
>>> look to me independent from the rest.
>> 11 is independent. But patch 5 depends on 2.
>> The read_poll_timeout which is modified in patch 2 is also modified in
>> patch 5.
> 
> If I take patch 2 now it would be merged in -rc6, so that you, or
> whoever will take the patch, will just need to rebase on top of
> mainline.
I'm fine with both solutions (you pick 2 and 11, or Lee applies the
whole series). It's up to you Lee.

Best Regards,
Thomas
