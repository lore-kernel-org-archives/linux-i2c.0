Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245767;
	b=m961TI7gRXWczoHOOUPqcNhXfsURxyHrIzk4oyyhZNhV/eMJP2iALoFiN8fsmhMaPfTY
	 kOaLE615jaOQT4y9C3cxkwvMgNinH9If1/LsQ+wLfvhxinw/ut6QQELFOSxg40PpTUoBx
	 esu+uJU0oiT5UhVoiksEg2M5sf/7+IHuBTnxwiZ9hQzAzjsEXtyg/5s4roCHFXJzgLlZH
	 /yBI3cw59x8S5nWrHJVh2pTAHyO5TArk2UT7ePRVo0GDyCZWEKRvaEQBQkqSMpG2GzS4E
	 oe97Frm+s0o/rOCYDnJ+5MYegln+3tsUSrgW/Gpm4k7xzgMne+KlSP2vszxU5bqQHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245767;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s0fxLl3d9TMfWwb+WgRKEWD/edQXz4uQejVjTJsiKFI=;
	b=Pokdh6xI3nrdXnZOsD5kJiLxwf4IEQPkcg0pP2i5FiJeySYqyhTL20QTNBkh/DnMLhzH
	 4Vfe+f8d0Re7NPE3b343Vn4W3koy7WEYaTADP/HftGPB8FlVtxJ+5AV+uJLQDF7l3Lpt5
	 ptFCSEnPW4y+/lTp6DqEnrezvTv2qxWhCu4+BBILZGUOnEonxvkdAfZ4wWUZBFZYXskZX
	 GteTP3lBBVbKOB3U0pP/wSo8LDa8sQKIRJEF2JRQ/MI72VO1sHp7n3wAXc7csHbgD1ZYA
	 C3XZhuQ/30FTvtVA5ZdpqdjZc+HW2T5kVpgN0uH5fs4KDze4Y5Z8bGL8K73oECS5F/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gDm6KWfH;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B290606A31D;
	Mon, 14 Dec 2026 10:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B290606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gDm6KWfH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797245762;
	bh=s0fxLl3d9TMfWwb+WgRKEWD/edQXz4uQejVjTJsiKFI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gDm6KWfHsaau/vHPOrpVIko48EP/TPEL8L5CZH0J52VJKK/1G9BzIJELwhWr9vQZW
	 LYlUvwqHypc7hOjh278JDS2s4KGi+cqdChKIel7E/V69TSNQ8NKuVrv7YfljcdYefz
	 nJFQ3DETxOzGPOd9xv8Ykqlqt12dlHGN256K4y+A=
Received: from [198.18.0.1] ([2001:da8:283:c003:dddf:8b3b:d962:d1f9])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E0003C2D; Mon, 14 Dec 2026 18:56:00 +0800
X-QQ-mid: xmsmtpt1797245760t4bo2nlm3
Message-ID: <tencent_626DE9288ABA609BF3E4C5B1FDC440CA820A@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJMFaQu8zNDBgxNpoQt9fodtZYtsG5CyLKwVRykujej+HNYbdYOO
	 apDmPAScC08kngcpQIP/CXnGlsi6IRizgFbZyDH/ztZ1b4AJi5yqA2zSCwOY1ElBGUFpsBl/wP0X
	 Y/1JfFpLF44ao9EBm0t2A+w/HxqVUr5zT8HS51tUa/cYwlao/96/FQcxHhXBOiq0qbweZL8nHe4v
	 72cES+SufQMZ4S2lyaeFO1dcz0CbZIvIigv49adYtyEjKNXR7edsM0s9ycdJoBx9gjalNnbk+GqH
	 xvdTuw3u/XCMKH0BIgLwA9ZdLCQQ/CdyyXk8Da9zoOf21JlhDKR4epEL7yLtZLrOAG+E0D+eHZo3
	 lq4jBHkbIAJTnk1jkwzhLdSRlzzoqOJdgWv7gzh8Vgd4VMhKODbqMFdWNlNC/FWfRL3/aNPe42rN
	 9LnhqTp9rki4x51Buq/jLnYJuk4zuxt267DUnlyxzoXasrzOanxMMkm9Ct7isg33Y5qkQMgGQ4w5
	 i8ccqH+5YPXbgBEpv+l8OhmN71kMMnY63W4qLgqTj/7ti/UZTp0h/g0DbyioksGAOj5PYAy+IS0F
	 lCHRmVJJ7OTb7nC3PjJN+k4+OeKssQkjhGW3JwA3VgbNGZtJZ6vE+Dk8YD2lE6HvmgtuZsEjVJO6
	 T/vbH4HZX+W4shsMnbxgwEkdN8oByRS9XLnVTqt6b8fJ9Q9KxSpkIykayqRPQyDdOjHgcwO+CijV
	 Uv8fhAp80satrylSELP7d9SgviBN/vU0DAVQmfyZfc4y3JNoXvBpmSqQ/bwpxqZzmOrzpJh7Us09
	 9GrhLHVvq4gUQTafi0/UB9ReK6KuC0U0AbDCz+di84yH/2S4sy/sah1NA8hFE0VfYb9zG2RMNu4A
	 ShXIkEdLGqHEGek98sgrxON5GbAO6ahu0jLANe5t56tURiaD1RXOHk3MWxHdDaT9yz9unGs27rKJ
	 b2XEWdD0Pjg9xauim+3m4c/lHwR/JDqNHBcXHZNHVCnxTBO0zn7eeIdlezboKJ9rR7AzlLpQ0Jji
	 gt6EEjydNO7VGuK0j4E+7c58GJEBF7CFg+pDWiCBxhnsnqb384n9v6c2QvF/qOrA6mrexc1ZmsXp
	 EPuQichJHaO+Vquh2hwbCFwzIzPS6Pke984B2z
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-OQ-MSGID: <73d37d4f-b04f-42b5-baed-aeeef152cfd7@foxmail.com>
Date: Mon, 14 Dec 2026 18:55:58 +0800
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
 <tencent_6D7E6620BBC07E744045EFB08D793CE2BC09@qq.com>
 <TYYPR01MB6603A9BAE197C9D5D095A9A686502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Cheng Lingfei <chenglingfei@foxmail.com>
In-Reply-To: <TYYPR01MB6603A9BAE197C9D5D095A9A686502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/2026 6:19 PM, Biju Das wrote:
> 
> 
>> -----Original Message-----
>> From: Cheng Lingfei <chenglingfei@foxmail.com>
>> Sent: 14 December 2026 09:33
>> To: Biju Das <biju.das.jz@bp.renesas.com>; wsa+renesas <wsa+renesas@sang-engineering.com>; Andi
>> Shyti <andi.shyti@kernel.org>; Geert Uytterhoeven <geert+renesas@glider.be>; magnus.damm
>> <magnus.damm@gmail.com>
>> Cc: linux-renesas-soc@vger.kernel.org; linux-i2c@vger.kernel.org; Niklas Söderlund
>> <niklas.soderlund+renesas@ragnatech.se>; Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>> Subject: Re: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
>>
>>
>> On 12/14/2026 4:58 PM, Biju Das wrote:
>>>
>>>
>>>> -----Original Message-----
>>>> From: Cheng Lingfei <chenglingfei@foxmail.com>
>>>> Sent: 14 December 2026 06:02
>>>> To: Biju Das <biju.das.jz@bp.renesas.com>; wsa+renesas
>>>> <wsa+renesas@sang-engineering.com>; Andi Shyti
>>>> <andi.shyti@kernel.org>; Geert Uytterhoeven
>>>> <geert+renesas@glider.be>; magnus.damm <magnus.damm@gmail.com>
>>>> Cc: linux-renesas-soc@vger.kernel.org; linux-i2c@vger.kernel.org;
>>>> Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>; Yuanfu Xie
>>>> <yuanfuxie@stu.pku.edu.cn>
>>>> Subject: Re: [PATCH] i2c: rcar: unregister IRQ before releasing DMA
>>>> channels
>>>>
>>>> Hi Biju,
>>>>
>>>> On 12/13/2026 4:23 PM, Biju Das wrote:
>>>>> Hi Lingfei Cheng,
>>>>>
>>>>>> -----Original Message-----
>>>>>> From: Lingfei Cheng <chenglingfei@foxmail.com>
>>>>>> Sent: 13 December 2026 03:17
>>>>>
>>>>>
>>>>>> Subject: [PATCH] i2c: rcar: unregister IRQ before releasing DMA
>>>>>> channels
>>>>>>
>>>>>> [You don't often get email from chenglingfei@foxmail.com. Learn why
>>>>>> this is important at https://aka.ms/LearnAboutSenderIdentification
>>>>>> ]
>>>>>>
>>>>>> rcar_i2c_remove() unregisters the adapter and releases the DMA
>>>>>> channels while the managed IRQ is still registered. If an interrupt
>>>>>> handler has already fetched a channel pointer in rcar_i2c_dma(), it
>>>>>> may use that pointer after
>>>> the DMA provider has freed the channel's resources.
>>>>>
>>>>> Maybe stop DMA in rcar_i2c_remove() so that there won't be any
>>>>> further interrupt triggering at
>>>> all??
>>>>>
>>>>
>>>> Thanks for the suggestion.
>>>>
>>>> Stopping DMA would not stop the interrupts in question. The handler
>>>> reaches rcar_i2c_dma() from
>>>
>>> Then can we configure some register that stop Generating IRQ in
>>> question? Probably disabling interrupt Sources??
>>>
>>
>> Yes, ICMIER (and ICSIER in target mode) can stop the controller from raising new interrupts, but
>> a register write provides no
>> synchronization: a handler that has already sampled ICMSR and ICMIER in
>> rcar_i2c_gen2_irq() can still be in rcar_i2c_dma() while
>> rcar_i2c_remove() goes on to release the DMA channels.
>>
>> Synchronization is what disable_irq() provides, and the driver already uses it where it needs it:
> 
> This is disabling line interrupt. What I meant is disable source interrupts from IP.
> So that there is no way it can trigger interrupt.
> 
I agree masking the interrupt sources inside the IP (ICMIER, and ICSIER 
in target mode) is what stops the controller from raising new requests, 
and clearing ICMSR drops the pending status bits.

The remaining race case is a handler that has already sampled those 
registers:

   CPU0: rcar_i2c_gen2_irq() has sampled ICMSR/ICMIER and entered
         rcar_i2c_dma(), copying priv->dma_tx into its local chan.
   CPU1 (rcar_i2c_remove()): disables the interrupt sources (ICMIER = 0),
         clears ICMSR and releases the DMA channel resources.
   CPU0: calls dmaengine_prep_slave_sg() with that chan.

Masking the source and clearing the status do not wait for CPU0 to
finish. devm_free_irq() removes the IRQ action and waits for any 
executing handler to complete before returning. This provides the 
synchronization needed before rcar_i2c_release_dma().

If you prefer to also mask ICMIER in rcar_i2c_remove(), I can send a v2 
that adds it on top of the synchronization.

-- 
Best regards,
Lingfei Cheng

