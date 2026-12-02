Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180747;
	b=5oZ8PCxoSkknAtzkD/AAeummTENK9tUVJNVM9CjIUK1f1C1a4UCThYg4AxAj4eTgTpfk
	 q28b60MTZSkBEKmEPeun1q2reRPLzTD/9MLfrJlxzoQT1gRMIuBXUnX/i5qAG2rdBPjdA
	 4NLWjX4luUIXHpkcEQls9f1GAj6QapsazByDA272C0ibqKKLzhedkqizvamu6TMIFzldH
	 5RyMsMirEQQeq1tyx3SFjYlsBki+d6A+lFVqrO6HIYFkbeVZdOTY/JqmKzys7VOgak6ZX
	 RHCY1ocF5aFEtzm01ebUTXLD0hrDMynYNn+aDTm2UOCiBhMn4e+LuEtUrDGv0BvX5Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
	b=z0CoaaCVJY+JGpnVX1ggle6nM22xT3DEevR/hf6SSgprS3Vi10NbEewzmipSc2dYtSqM
	 y1YsB87X4c3MCVbrarfbh1sb990nlRdr5aNeKT720N9IwHjMbuQB+HTxz5oSvCnVFuIFl
	 zD9gUa074fbPZZAn0YF8zTahTqyUwJRHoPs/dKpn0RQUSzhb/5m3VoYLM2JMPRjYbkB9E
	 yJ+bBkkFlddLQEKP8UX9i3I1A18zVc22cf1/ik5ys5ad/xcNqIDKKxcRwlzAb0c6siiSp
	 9p+DBhHOa4zONdCbK5psyE/ljic2pUfwRxxCutvCavDf8i8uYnG8T9ZhFSg0iM186fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4173B606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4173B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso5770229a12.1
        for <linux-i2c@vger.kernel.org>; Tue, 01 Dec 2026 19:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180746; x=1796785546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=DwwpQkqDU2sDoCC6EsL593U7UNnemiCJA6UsXge3loT7S+aWuVxu9TMxoL17q/vqZV
         80ePDBhtfP+60WGIB7mJuR1WSZmc7ioo49xvxuosE/DD4awetpetUBiaHx/3NRpCBuKt
         gyQNZeRHk+2j1wp7uqy87BHPaoZeOQQRFoA0nL4gdbCoQoFn6XvKc9SMUGXXC8xz0tfq
         d0cpZnHdquZqhU2tWkaGV1CvWYE20FUrXQj+aqHMRSpu4oO2Z50kxw9MihUIoz8WyGLv
         gj5BaPgPhxuc5AH+FVRJEkKJWZw2ohXKCFwQcuitXSTh0bcPEBU7ID8CSBENVPuDGWVf
         T5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180746; x=1796785546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=cOeIP2eaAxlvd2F5C2b6+Zei61KivPnW9VzgXw5wahpnllkmcqi/MyiBL4imSGp68B
         Qfv1TH5V4aFoGVyyg6SkWJ2T5xvY3RpWdg7ZzEQXbyE9Q+j8p+iUcF4pLG5yTH9aqsrR
         n1pJJrJQbCET3s3yKRmpmx7NafAL/MojGa1S5KM3AKgVEkA1hqrJUsI+iBqMRLcdKiuo
         ZuBW9zh6r4BRthLZeSQdmsT9iE17Xm48j2Hyy2YBNzo8j6fNI1HD49yT4XM7Xldweoch
         JKrUqvv0xzQHWIDgIi0sStLImoncgDy1gQPAuv9JhLyRsr9ER0IoGI2jv7OaPzbAQBoO
         wOgA==
X-Forwarded-Encrypted: i=1; AL+hErHIIVXJFZ+PEBCxvnGApSNbDeT5qLnmhrxsVfGJUqtBqIFQhU4RRtDMUVYKY+bRK3qRVFTU8X9RydM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AX5cZW+OpS710ZieezZksldFCZq7LChyWwfcsM1aPuSDW90Dk
	ao/TmwJPDKdvYK9B6Ft5XrfulKfMjrQrbwnQex/XwrqOwB/6ds9UPOsO
X-Gm-Gg: AZFdTZcAN3fVUBGPzCQtXN3HHh49C4H7KxKD0nHgeBd+7+lxpvGxsEtaphUA0TpaGDM
	s8JYuQqha1LEx5joGZPj9qkqNv+RAUEYAkmTrYGrDhtBEIn8HHFiDqZo8LVauieRLXB0P5XRR/8
	ePeAkkdaPZaiFP0ovdRw6JzTO8a2N0SkQnGG5t/G55F1fEcoKs9jHqQ3V94C+y0xP8tkJfjseMD
	1XrXwjJ3Tm+vochkqxR0SFpQSgtJsqjViNoX77jNMJxGltjiZbhiuKIMMsN5na8Hwx3axKFAZ1F
	CRDIG5yPJ8c2R0nIJbcl4imDmyMWxlTYnoQiVrQ/iUnFthFtBefOsGzw7YtmljPnwUNwQNsCUaY
	W8JRk72MsAhUModI8Ny8O0BzW7ljYH4Ocgeif36kAbghvftgU3o1v4o53ZSq+pliX5WXygLUIGZ
	8iQPj0T3nclqgpaQbxcnAoaEuPMoAIhVl3XUMNqgu4B7bwbrFcEJP2q2Yq+iKTt3paUK4aR27ib
	CknbigUZ32a9SrZPllj/FqBnYPVEqAjpBWHaW0GUFACBd9oCVDcFMvwEpyp/1GeNHsCrP8EJxq2
	DSj7e4KJlYGXaFJl2P/hW7lmht9P3RDxvJYEXKDz7TpGLs7WoumG5VJimRGJmHmlg+rDOX+6uQ4
	=
X-Received: by 2002:a17:90b:390b:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b41c56f34amr27231967a91.0.1796180746425;
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm61139445a91.2.2026.12.01.19.05.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Message-ID: <543b7682-b18a-4fe3-be3a-53639c95e43e@gmail.com>
Date: Wed, 2 Dec 2026 11:05:42 +0800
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
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Philipp Zabel <p.zabel@pengutronix.de>, Andi Shyti
 <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Philipp Zabel 於 2026/12/1 下午 06:25 寫道:
> On Mo, 2026-11-30 at 11:23 +0800, Zi-Yu Chen wrote:
>> Add I2C support for Nuvoton MA35D1 SoC.
>> The controller supports standard, fast and fast-plus modes,
>> and provides controller/target functionality.
>>
>> Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
>> ---
>>  drivers/i2c/busses/Kconfig      |  13 +
>>  drivers/i2c/busses/Makefile     |   1 +
>>  drivers/i2c/busses/i2c-ma35d1.c | 800 ++++++++++++++++++++++++++++++++
>>  3 files changed, 814 insertions(+)
>>  create mode 100644 drivers/i2c/busses/i2c-ma35d1.c
>>
> [...]
>> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma35d1.c
>> new file mode 100644
>> index 000000000000..29bed9eb28f6
>> --- /dev/null
>> +++ b/drivers/i2c/busses/i2c-ma35d1.c
>> @@ -0,0 +1,800 @@
> [...]
>> +static int ma35d1_i2c_probe(struct platform_device *pdev)
>> +{
> [...]
>> +	i2c->rst = devm_reset_control_get_exclusive(&pdev->dev, NULL);
>> +	if (IS_ERR(i2c->rst))
>> +		return dev_err_probe(dev, PTR_ERR(i2c->rst),
>> +				     "failed to get reset control\n");
>> +
>> +	ret = reset_control_deassert(i2c->rst);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to deassert reset line\n");
> 
> No reset_control_assert() probe errors after this, or in remove().
> Is this on purpose?
> 
Not really. I can switch to devm_reset_control_get_exclusive_deasserted().

Best regards,
Zi-Yu

> regards
> Philipp

