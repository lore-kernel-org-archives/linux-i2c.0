Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228154;
	b=Fal6hq+AQkuAubBLeUDDbNcnuM3fj2A970XTh1rzumMPqejLjcmBW4/8rDtdYX/3a1Nt
	 Zn+L4ocLmTLtcod8NT+i89mh1+TFdIi//enUzvH+gUOp2EZl5HpC8ISZXzkT4opV7SNeQ
	 xGmMGFykYY+Chp8jwqdBQwQf5GRk9ZUkD/2UC2CqjWbD+vHgvhwRGpj0ve3nWIx48NPSt
	 GR3eSahOnh4GdVZvRdjNnPCDhD5Ztpt/FI5/MzQ8QBuJQY2/tw2DDFvzaCbZEKP3vz6jH
	 uK6Iskh2iyoOmnYbI6KWhoVml+A6bkTUnrDjZToMDBKko88E8QQqHj5pSlR5c8XinAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228154;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FrvIkdrfrxjeFcHdnk/PQ8BWSvYWLc6jBxmOQiwrImk=;
	b=PpxxzAmZovh1wA2TGrVdBUZQLqLfaqCYUFoC2QjuPZWWN9gveGNXMCIxzKU3/sm/83Go
	 mT8pLBvoT2Rt62WdU7VxwTmiJXF4Xz5RP/nfxlsOVEmYCXuIaGYm41cPZrhMTyDXQZpBU
	 O0Aq+NLoYrV04GPAIHEfT9O6ccoQEBRQTnsOLzvn3hqZQudy4kuv4Xr4/9o1wUqGlJ7lb
	 Dy9SDdBQU959MXuIX+VwCsco1U+ZKNHOxtF+gAC/t47sh+zeVYkg0IGvVGDZ+T/uSAdvb
	 qZSNc6WH2aB0XVnw0DPmY0WUHLuXqAH/rhoKadBF66tSYhfxmWf9GmcWQCL4GMvGh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WIj6QObs;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0D4606A31D;
	Mon, 14 Dec 2026 06:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WIj6QObs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797228148;
	bh=FrvIkdrfrxjeFcHdnk/PQ8BWSvYWLc6jBxmOQiwrImk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WIj6QObsaQSthBHxlUIeUBd9dqbqvGknhTJDNCEveE1PQzG5337zOzeMpQ+xU0xSB
	 W/cV353xc+jznywwNU5fBElVIMM992zoNsHigRuk/AD56IkvfpLdQbHxs5iWoWEqy+
	 wjPBvSpAvuwMXepZJaT0w7CwAFWG4ROWCPD1TKfg=
Received: from [198.18.0.1] ([58.206.201.31])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 998FC28; Mon, 14 Dec 2026 14:02:25 +0800
X-QQ-mid: xmsmtpt1797228145t59m2swk4
Message-ID: <tencent_0B2EF6E70DD20E0C42475DB414DB81673F05@qq.com>
X-QQ-XMAILINFO: MJf32pulH481IQcSlMVUr1e/9BbpGaj74v1WJnTUS9F3cFqq3hgmizmA0GiD6u
	 dIOI1guAiJN4KbfPkPEC5FkKBhuVmkRSVSbYwrNJVFRU8o7hJpoLH+WHix3lBzKuil4WkdtiB3Nx
	 0rM6WdV4zblFYjWpQMoZHzaUKekNfkUr0gCYPwjXTLYcldFEVc6JOgtaGbdwwUAqkgdhcgVVphkF
	 Tw17D0rwiUkk38lguX0vqb+rahxdOGCHiwlVD2OMWGr4Jz2JCNDcBpXF/MU1KF+c8RwnqhpipEVF
	 hP5fbobq263sPUr+n3UvL7Em9Kl+Po/ys4ZAOWa0uWMhrTopSrVWlNt7Ey1sEtdEnrQIZ+L2STxN
	 nkerXvsnWsq3b7bFs8OKUtuk6YuFHwaX4ibkKbZsgDL1nliPTrmB6ZPD+RF9w/hzHljJhaRvrp2C
	 ikQpdfFik22OiCDCV1rlIy/cC2mnwd+CMINjgvojkWhNvWq9A31kunGv2OF1192Oc6naDU0M4TaB
	 g42Fso20SA6ZBkyMMkisusilY4DY5GwXsLaMwgrgwCoksu1re+sTTC34ok5olSNeXnhN6PmIB09O
	 +LRbiEt6c/f07jUng1NFodMx5wCM1MV0PRt9nau7Llt5QC8tmHcTxBg4aKuGbRX4+pIn/AbSE3up
	 i2C9QJPSOtgGA7W/zKDwl5fAdnHiJY//O4avSf7R0ApTlJosfGYkrXtzysO2W6YGZa3oOG07c1k3
	 dQaxWls3XYoTFA3iNIx0bZwjN1fuTTZmCHKBi8PT459n86FQXPD+ytV0QgrPuG8tgyT0CsNyUcwH
	 bwJknCDjthOGCLA401KlgsiKA+FvNuvEQW/aH2MJ/TII5bMaM0qIV9fn6Sn1e51HTI7FSxue0vOE
	 UIvdaozuESwyadI/3/TVjSi2j+ED+gtM3fM9zezgwuK+uml5wF2gpu136ipHd53LGZ3vV5uWh3R+
	 iuVR+EdDG/tVOSrUtOHoWW8Qss6ZRM/0VU8XPSJgMGJ4OpdSO7mXmGWmjUmWIOydQBN/amzOucZD
	 fWuqRYWaAFOLcRw2M2hWxQp9QltGgxWG51JgpItcf0a36o5NlfmySTSwkxocY=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-OQ-MSGID: <24cf2833-4374-4e2b-a8c6-6d59f729a06b@foxmail.com>
Date: Mon, 14 Dec 2026 14:02:24 +0800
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
Subject: Re: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
To: Biju Das <biju.das.jz@bp.renesas.com>,
 wsa+renesas <wsa+renesas@sang-engineering.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 "magnus.damm" <magnus.damm@gmail.com>
Cc: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
References: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
 <TYYPR01MB660364578C1D80B1CC34870286512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Cheng Lingfei <chenglingfei@foxmail.com>
In-Reply-To: <TYYPR01MB660364578C1D80B1CC34870286512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Biju,

On 12/13/2026 4:23 PM, Biju Das wrote:
> Hi Lingfei Cheng,
> 
>> -----Original Message-----
>> From: Lingfei Cheng <chenglingfei@foxmail.com>
>> Sent: 13 December 2026 03:17
> 
> 
>> Subject: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
>>
>> [You don't often get email from chenglingfei@foxmail.com. Learn why this is important at
>> https://aka.ms/LearnAboutSenderIdentification ]
>>
>> rcar_i2c_remove() unregisters the adapter and releases the DMA channels while the managed IRQ is
>> still registered. If an interrupt handler has already fetched a channel pointer in
>> rcar_i2c_dma(), it may use that pointer after the DMA provider has freed the channel's resources.
> 
> Maybe stop DMA in rcar_i2c_remove() so that there won't be any further interrupt triggering at all??
> 

Thanks for the suggestion.

Stopping DMA would not stop the interrupts in question. The handler 
reaches rcar_i2c_dma() from an I2C transfer interrupt, not from a DMA 
completion interrupt. rcar_i2c_cleanup_dma() only stops the DMA side: it 
terminates the channel and clears ICDMAER, while the transfer interrupt 
enable in ICMIER stays set until ID_DONE. The driver expects interrupts 
to continue after ICDMAER is cleared: the DMA completion path calls
rcar_i2c_cleanup_dma(priv, false) and then finishes the transfer with PIO.

The handler has already copied priv->dma_tx/rx into a local variable 
when it calls into the DMA provider, and dmaengine_terminate_sync() 
waits for the DMA engine, not for the I2C interrupt handler, so it 
cannot stop that call. devm_free_irq() ends in __free_irq(), which 
removes the action, shuts the line down and then runs 
__synchronize_irq(); that is what makes it safe to release
the channels afterwards.

-- 
Best regards,
Lingfei Cheng

