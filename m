Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258934;
	b=5kFzdO0bt49u/s62vPxKYB2mg72XRgp2GmgfXEt7kT0bsNQu7gS4IS1l6UGOV8tQ1zZ5
	 RlDlKpU963CXdKpfqObaoyALbGyYXToDLmjwnRU5rrhiUYAVYOp8q0cufYgTNKgYl6RqH
	 NmKlX95hIMyMv1RrQqHWgKgpYx0PydQr0SB4W1eUi/Z6Cy8o/jYLn0gcBVeMcXJDgb4L7
	 aAbuS9yV4lThL+qdsesayKbUbfEg5P0XvHNPHnGusfUFMgvKPRBRByMUmoqkScAzb/HQl
	 /MBuDlBGpmMyYILIvpM9reFBrNRb96CD9wYxl3UWpwPOMZ7elpdcH+yueRGy8MZAVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
	b=tGhTa5Bv7M31JsYYiYR/bB1w8zeoLDCpRlreFvoVd0tjuHnnXR3/HTp/vY266S5tX6nl
	 oO8+1Qjg8iAnTXaGiGY2aN7nNrdZO53zcAwCBb+f56dDs3OGFbWYvBM1fJwGC9GMZ/0fF
	 ijL2cFd1ezICwRYDPM2A+qSeDzChLgDel+efvXAXTkRnv82t/g1nHb5a/PAkULVrbH2dh
	 uuZmYaVQK3wCAgPqvwYEt0Z6PraXPHcj9UXgmpgePtIZY/H7O6PgytI035Okh8Xr+wumC
	 DyEi/kE2sdu/z5bIdhoUUnBkjZgjiJ6ZmtZJeGhRdlLS+3qJJA2WvXPcrdVeb/wEnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A470606A68C
	for <linux-i2c@vger.kernel.org>; Thu,  3 Dec 2026 00:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A470606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2592827a91.3
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 16:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258934; x=1796863734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=ZctO9qj+34pVHoDXMUV60TJ6hkHgldx6HZ3gdyQNPN+qAZWOwRLeEFVFvR65dFu7fa
         ON636qn9IupKcjHmc/yyzCtHnTykcKJsq9ZvmaVh9LLKKLvWEfsbDtZ3xVd3hdqdCfdn
         oK886CWkeUEnnKiJwEyqbaDWHxFYJiCHZVKZL3fzaM+LLGG50aPhW6T3qsDpjz3qPBvN
         vW7TY9fGyAEqcws47nncRv4QLYIBqWMMeZr90BXc8QDWv+7Xt9yRjGzoZJN2ycll6eEg
         T4GhL/ewOX/C8QGAQgxXbc1PwPMEOWjFx4FZ6dZQ7zLGwAheqleGACsC111BbNGbCIS0
         r38A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258934; x=1796863734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=ckR+MVe7OOIx/PlUTaTXgH389tsHEXYRHpTLvFDZCRm4eLo+zyOrhj+OD7XxeSoigf
         swaPdoMEOEFIC8TxHOkxZObLvm9Mc67CiDN9HJQ48lWvNKYasOA47H2vJBgW+CfVyDA8
         ECSSx064JuX96GbjO4E0mU8IREZFfhzO6u5NvdiK9asXymM+F/1xRCSgn7NzlFdGAgBi
         ue/fwnZTRNgcDHBTS5L6Rq+G+bLMNgMaAPrUQF2PhGdsIEmuWHUGlhoIo0Um7N3bwNwK
         EZJE2JvDZShuVV2toEY2YBiHZZxL/CBnOhzWS/R5vxh5pdbIcGxKjzrL83rTbBlHWDEX
         Wa3g==
X-Gm-Message-State: APuU4Z9/KpfPh2ZboXo8aaGruqOsKeXk6ffoQVj4EQYeTro+jwQNhPpQ
	y903EIs2ZnjMyDKDcyVHKRBTr0MBPcHPZHktH4XkPGxf2fhN3FpWY3co
X-Gm-Gg: AZFdTZeX/HCFxxxZnfsVijWfEgnAUfMoCBtlUDRCDH/lOs6QXMY3AWAH7Kg8PuaAWEh
	zED6N1ga6ZRNMq3XcFMKC+eBmKnP+djoXW+XFh6acR9YlRClvZH4IB3HENrYrt7hM8dMVtSRZxE
	SJ9a/5u7InsZsTqyKX0fFzLhbpNQWxrKk44DQ8KBU1U4cL4up30SYtsL6c59VbUgawrd2F2c6ws
	KEWx4Isq3V9FceNQCDD04Ajqt8Wi+4GfePalDIPEuHW8o81+cP0LlSyA6Zzvf8MK/XB6Mwfa9zE
	MniINiFeGBgtcJVVbejaWoNjudkDrBzDEOL2jQ/pSo3yhwwRixqqOEct0GQQHUNbI66sA+0OUPk
	H1J8ipfvOZa5zbIb/cG7ybETF9sIiBxicMK8SYO5R6qOXAq1syIz0IViKQ6uH7YP69f7HV00g3D
	DpaHBDh/e4LTZXuOnElO6GeMg0MdZhiWLCdefla0+M7u6VSA3AKKEZhOKu6rfjgfBltenrX+hfq
	2TtSPpvfggreR7qZ/xNgZB88xfRqd5T7Ipsn6SW99MFM5DM7B+kEXD63t/LNHcOzL/jWiSNV1TU
	+g7IQsgUyav1p8WgkA428JeGJiI1cc49PxHJBZEW2phhObDsSbJaW87BqDES2VmW1yYLq42KHZZ
	Q
X-Received: by 2002:a17:90b:4cd0:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b41c925a85mr43768792a91.24.1796258933559;
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm1482778a91.5.2026.12.02.16.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Message-ID: <ac11805c-241a-4740-abcd-86423573e518@gmail.com>
Date: Thu, 3 Dec 2026 08:48:48 +0800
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
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Andi Shyti 於 2026/12/2 下午 11:09 寫道:
> Hi Zi-Yu,
> 
> ...
> 
>> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
>> +		if (val != 0 && val <= MEGA)
>> +			busfreq = val;
>> +	}
>> +	/* Calculate divider based on the current peripheral clock rate */
>> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;
> 
> I would use DIV_ROUND_UP() here: rounding the divisor to the
> nearest integer can make SCL exceed the requested bus frequency.
> 
> Andi
> 
Agreed. DIV_ROUND_UP() is more appropriate here.

Thanks,
Zi-Yu

>> +	if (clkdiv < 0 || clkdiv > 0x3ff)
>> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
>> +				     clkdiv);

