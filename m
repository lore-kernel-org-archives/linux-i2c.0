Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240809;
	b=mgqk9GJ3rrunk/sNdpKLTJldLjCFCrXLAHMJaYg7nSsrJGRShugKZ98irAtFU71egHtb
	 OKVxmVmMaHx+vqcFllrzurAACWFAvBo+scT8lm0RsP0/n6MZn79kY2YE2tsYfwc4XGcTC
	 B2abqdLoZD7R05GsY47vgAIhqwuB3mkfojWop1nIzMABLv5B9NTmuHxYjceE9tLAef9ht
	 TzQZegW3dyYoeo8exkYkXMcORTtQn1agwGCOjRIRmA6BSWKFpGTVUmYOfw9OhLiMGHtUl
	 XSB+wKA3EzX5/gx8yhoNWVOCW029/FQ1JbmvPj42wiU8FqoZ4ha9HP6GP80TvQStYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240809;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ibYGYXp1LaA2J+aCfGvXKFVbn3wTH8lbmO0Wi4M54aE=;
	b=jvRG7RpDxOcgqAqKYusyf4JfC/mjCV1WvY9xzSHiE+/b8rffP7JRqWrxZD9YCb+7M7nP
	 hjmXU9hKe5nzI4O6FAoZHiug+UjNJF9Y32Xs07QCoYivKRIhqdBSkI5XiRsgooUYqN5u+
	 MPThTcUKI32Z7b9UijkaW6R2A9GL9BomOqAaKMcIP+b7O89FfWI2JQerZRDeBw7I6b3To
	 /N/50pyzpa6LVNtgmSxngo/nauQhGyJx8IZudaRhvGITVp5BeeXNLpYkDWTJsti8VWqHr
	 EcmgtwrdOyIW9a18xXPeegGNjeQM8i4PKln+7Phv19AEW/PeyFnLlmcnJfv3lG0ZhcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oBqaZTP8;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A573606A327;
	Mon, 14 Dec 2026 09:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A573606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oBqaZTP8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797240791;
	bh=ibYGYXp1LaA2J+aCfGvXKFVbn3wTH8lbmO0Wi4M54aE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oBqaZTP8ipYW7BklsX4ZLfXofkth/NX2cR5/lYQCn/ye8GVUi/MQz1EzCg8lG015n
	 0HsxRSpR9PfU2wjDmDsgOUXDUIWhe+FsxxLZH3dubtH7/cI57zkzlRoYGp4GRe6SVK
	 kzzYuz4FP8ThwSWX9cTIMXheu9P9vI7EHNpiVtoI=
Received: from [198.18.0.1] ([58.206.201.31])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 848B907B; Mon, 14 Dec 2026 17:33:08 +0800
X-QQ-mid: xmsmtpt1797240788tflfqox5y
Message-ID: <tencent_6D7E6620BBC07E744045EFB08D793CE2BC09@qq.com>
X-QQ-XMAILINFO: NC4p7XQIBeahVz9lHo38JnPsdfGaXS+CTzSPxecwXGkPT4v5XEabPzsMnhyESP
	 BoYuzcdGY/Trf98kzOlM6JWBH3r9QDnRhB+m1TbWR6tQNckeA5VVr3AH9R5HCM6xe/k2v31SbwmZ
	 rAUua2Vo8QzwTQmziu8rE2+mL9Ihu5wa0xIjMFn8A75kp6RPdm8ZBvEOWxYmOj1ohiON0dVBiqQu
	 6/AiDJJIUvXQ13EXpSWpi+2OYgHnYDm6TMLz0TqYsYff1UirbATJ2mxRKrXaUYHL9NSJGpxSyHBu
	 nGhME5Nx0YDujD1Z6nYGqhS68bSY1+Vybn9vwbKyMgWphoP8TJoPcqpM2RRbx5rvOi4qtUtD+1is
	 hXGMrswkT4EMacwRjuI4+H402jLlDPiyTnRDudp07fJLOYj8QOneoyHYBe5Iz6daWtg9Tckf74ZE
	 Ys8A9iyeklMzKXmIrPkJ4Zg+jHoiw84+qQ5FeghK2ecYp/pMcPvQvNalTI4jDWQGgnUhkMVawBBk
	 oRFI8/TMW1YHakR2zRTpjJ7E1PtfRhjMzi1jZWeLpsjYTjJN9L1u6eg72VMMUHiveAAd8MJOQy/r
	 yuaEPnZF+Koz0Clmm2/i21VUBn/+6Q26s1/4PqTOXIEl7MHSGSqGhUUr2KxdazwUDtbL7BJ4OqgF
	 r6zpfz9cpMSBeMz/FHu2z9+07FVBHtQb67xx5stFPFqkylHxBjc5j36UhmldyflICDbjS3GvTBg0
	 6Pi2JBa39GBOPRErRQH78p40vuMDtWjo+GIuK81nDYYHYdjhhILJjOEtJYJUTY/OZlA2lick0Ppw
	 6mnuAyWjiLIY4pbkz1oOii7ytVijdx9hEQnkgnvyXdRzwI1pXNwyyyFs1kvtOFrEjordt1c3Y7b8
	 PCZVCqjmObZtoyLG/2g9iZ3nxeMOy4NZDsm5KsJrGG/09sZfxha6lo2Goh5FXZh80ynmpsGmBhT2
	 n7OfuytU+wzf8/9+AGPTe7zXrehdz35Cz7z/SC9HSJsdbR5ZVT8F4l0oQOY0NTiRmySf9UzyvxfT
	 O5P2TlCIMuWKScs/CAbuhu8Qsa/YnJPxnKcbUNQyHuI1Az9nBUimKy48gz8QPtABJZeMoei/bmDT
	 oK+XdOvcQQeXPQpsOFbETH+b+N1R8XaMwDu4s+
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-OQ-MSGID: <6a6b81a3-84ba-4a21-8174-94162a9fe98e@foxmail.com>
Date: Mon, 14 Dec 2026 17:33:08 +0800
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
 <tencent_0B2EF6E70DD20E0C42475DB414DB81673F05@qq.com>
 <TYYPR01MB66033A7B04534933C7C1878C86502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Cheng Lingfei <chenglingfei@foxmail.com>
In-Reply-To: <TYYPR01MB66033A7B04534933C7C1878C86502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/14/2026 4:58 PM, Biju Das wrote:
> 
> 
>> -----Original Message-----
>> From: Cheng Lingfei <chenglingfei@foxmail.com>
>> Sent: 14 December 2026 06:02
>> To: Biju Das <biju.das.jz@bp.renesas.com>; wsa+renesas <wsa+renesas@sang-engineering.com>; Andi
>> Shyti <andi.shyti@kernel.org>; Geert Uytterhoeven <geert+renesas@glider.be>; magnus.damm
>> <magnus.damm@gmail.com>
>> Cc: linux-renesas-soc@vger.kernel.org; linux-i2c@vger.kernel.org; Niklas Söderlund
>> <niklas.soderlund+renesas@ragnatech.se>; Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>> Subject: Re: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
>>
>> Hi Biju,
>>
>> On 12/13/2026 4:23 PM, Biju Das wrote:
>>> Hi Lingfei Cheng,
>>>
>>>> -----Original Message-----
>>>> From: Lingfei Cheng <chenglingfei@foxmail.com>
>>>> Sent: 13 December 2026 03:17
>>>
>>>
>>>> Subject: [PATCH] i2c: rcar: unregister IRQ before releasing DMA
>>>> channels
>>>>
>>>> [You don't often get email from chenglingfei@foxmail.com. Learn why
>>>> this is important at https://aka.ms/LearnAboutSenderIdentification ]
>>>>
>>>> rcar_i2c_remove() unregisters the adapter and releases the DMA
>>>> channels while the managed IRQ is still registered. If an interrupt
>>>> handler has already fetched a channel pointer in rcar_i2c_dma(), it may use that pointer after
>> the DMA provider has freed the channel's resources.
>>>
>>> Maybe stop DMA in rcar_i2c_remove() so that there won't be any further interrupt triggering at
>> all??
>>>
>>
>> Thanks for the suggestion.
>>
>> Stopping DMA would not stop the interrupts in question. The handler reaches rcar_i2c_dma() from
> 
> Then can we configure some register that stop Generating IRQ in question? Probably disabling interrupt
> Sources??
> 

Yes, ICMIER (and ICSIER in target mode) can stop the controller from 
raising new interrupts, but a register write provides no 
synchronization: a handler that has already sampled ICMSR and ICMIER in 
rcar_i2c_gen2_irq() can still be in rcar_i2c_dma() while 
rcar_i2c_remove() goes on to release the DMA channels.

Synchronization is what disable_irq() provides, and the driver already 
uses it where it needs it: rcar_unreg_slave() wraps the register reset 
in disable_irq()/enable_irq(). devm_free_irq() gives the same guarantee 
for teardown, because __free_irq() runs irq_shutdown() and then
__synchronize_irq(); it needs no register access at all. Therefore, I 
think the current patch is the minimal fix, and clearing ICMIER on top 
would not change anything for this race.

-- 
Best regards,
Lingfei Cheng

