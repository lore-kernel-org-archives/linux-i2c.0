Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720798;
	b=mn/pHtYIWUCTk4LDs8zb8n+TNA/X7c44/DjMEfaIZWWcpvkxyFvdr2873H51CkG0IbSJ
	 kpH+coONQrOiucHqSLd49HOdQr30zWuJzc0fWUDPvk4g6iCAQfsDl/wjdNWcX9OdGzl7O
	 dP2vxmiS/tflEkvqCtL2AJuVhV0vizowk9WFZD6sn+ktUzVFe8F4u354liQmltcXcuPzj
	 nL8/txqiq3FMmcUbEbr5r2fld+U0OQDAqN4EVOR8alsQ5dbAyVn76BI8VvPDgDs15S32j
	 FMyjFatsowMXV0DmaayNRpXJy5h7o2ToJMoklAXbo4AHtz5/Wf+OOAoXS2vJjMxr/fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
	b=3VWULfGCMQGCuHqto3VS17zh66zk3VaiV5RfvHwOJ29MpUMQEHbt8srIJz9g+hmWT6Q7
	 zbWhtLYHNhaZltMXQDECnY0iF9MjdxtfCmg8HRxpYZc54ZE3tM1bUqc8g0QUj/zED2oOo
	 Lk0qZlzgWsQntmCamPZqUtH8A5G1kYb0fEThCY8K1ytSrILCK/MIHVpnsFPPqgdEPr0MO
	 5at+sDJx9oATG2xvCo/N5YdNlAMWN0UWbbKL4ZfIv5Aex0JA8cxtGEJPN87PwqphDQzFB
	 3m8wr87oSkf8tjSsERybqGz6JdtXoQlwjvaFvE8HMHx/IQiPCdsOY1NJ7ceqT5QGk/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHkX3g1L;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142F8606A332
	for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 22:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142F8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHkX3g1L
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1979159f8f.2
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 14:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720796; x=1798325596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
        b=wHkX3g1LIY8awbr/kx8r1VzZxc1JLLFMMlIsBW5fC31p1LFdc1DC7rUekTb3Vc4jaQ
         dmR8/Zdfpk/5dS3/iw5p0U7p4NHI79RDTJQCGiHBJyAJ1dCU65Y2o6gJkNTxkga3fzSt
         K9wGDXS1kcT0BMJfWxS8l407bo2H4T6AEeANcwURAUnw5nfBWbmwu2ffDysnF3BY2oaz
         cP57IR56tXNLtU5BAqrCsC1lM8ijyOQDtebsxOsL8p4vuNFmwOiG2O/OrH9lEo/65giV
         2rVDZNwsFclZzA2W/EZijYEsrVpVkD7s42y1YGmEtP6T6fo1dcwUHZK6UHcFHcyalvX0
         MeLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720796; x=1798325596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
        b=oZxiSqZmW+b94wiz5I6Mg7evy4PvrkQyI4QAihZHc4MzX52zNnG1FxJb6iOfREBeLR
         mUMQKHX5znf+vSi2FSW/7+nMKwrlEa3QSjquyUGSp0wa4Kj/rahHIAThVqCjOC36cvA7
         SJygtEkTt4e1fcJBIj7FDoIvK/a9UkQlfBJ9iqDVKpL/FOUO98yhwwYFQ12BrpWPQIgE
         QRrWXZ8Kfy/Yb9yIgFRicPYbeX3IGIT7LjbsbYw3mnfhBmxrDTHdvz4VKAPOdP+0gZoe
         kf/jK4lj6ejW55V4oCO/3sehqjn5fNCSYwXLsiWP1JVF4zFJC0pcQD7aH3v95nkXoWqW
         iFsg==
X-Forwarded-Encrypted: i=1; AL+hErF+1aOr/naU06T9TYuBEv+1gMWK+1TW06TyD/Fr5VeIIS9c2FnGW7fKNWxOEdDKR3hr9rM8RqvHXk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd9lXce9RGJZMHaNhiBEaPGswBX8fnBQmLNIzYXf6djO9Ijsev
	GA6to0ABdXigbOPnqRXyd4jUCjYQGf919k/c/YChBD22cTHE60F083QY
X-Gm-Gg: AZFdTZf1qpb2M2RyImg1lJRZ/PvKz8qxl2HYbQa8gLMxEaBJy7l6L18pICrGGZGe+L5
	qPwG/VhxmqVHvywco0L1yfCYjb3ame1YktA353QajJFdZPOJO4TasVB4bv8Zba/GANXdRDPWs2z
	GdYxts9dt7YPGDl/jA7eTk0L3mATVD8kfzDl+mIXCbYcCYXJA/8/J8faTg3aW+pUVQEdGmhW150
	SDHwjR7m9AHnCYeEe3/CbQpk06hXdBvbt9X8KCSB5+AK1obiiPHm+FY3zBPamD1rV9THcsIpEcq
	EiczC5FISo7kn9qBSEVz0LLItEdzb+OQJtRJKsG+PO8vMr9nxFZv4W0HeXp2Ibh8xBhmzh8IsV6
	dKvHcb/gmRcQ3DBVzED+RzBSTV0erUN3PKL7aEbFHlNjILHzN9jpYb8mcli2ss/mqScZ0MmuD1e
	VkRu3K8w0ByA2gLBVnkhcvGGdMmJd1fukDsAOpcnjD7bRIubvhv3TEO7Hpn4mO+pHSoOBY4VlL+
	QhOoTnvGnIEvL/f0fdgibl4jn5rUCDxI5sPVcLVwvFsq6c7e7EeK6gimhDY+uEJDiMI8cGfqgZ5
	BE71+oCUSUVaYbxOsY99wZp2ZadTKrkCPzFjh1aGIzpsNQWdUEvT8vJvFNkDqXj67ohI
X-Received: by 2002:a05:600c:8519:b0:4bd:b0d0:3926 with SMTP id 5b1f17b1804b1-4bdb24f8046mr47434555e9.4.1797720796247;
        Sat, 19 Dec 2026 14:53:16 -0800 (PST)
Received: from [10.31.103.171] ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm174692085e9.1.2026.12.19.14.53.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 14:53:15 -0800 (PST)
Message-ID: <7f201fb2-a4c1-4043-ae4e-0088a75ec0c8@gmail.com>
Date: Sat, 19 Dec 2026 23:53:14 +0100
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
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
 <axswrTeuVHPLjFzF@shikoro> <ayUdM1lltr8CJVOQ@shikoro>
Content-Language: fr
From: Luc Bertho <luc.bertho.kernel@gmail.com>
In-Reply-To: <ayUdM1lltr8CJVOQ@shikoro>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Wolfram,

Please disregard my previous email — I misread the kernel version
history and got confused about when the file was moved. You are
of course completely right!

Thank you again for pointing me to dell-lis3lv02d.c. I will send
the updated patch to the platform-driver-x86 maintainers right away.

Best regards,
Luc

Le 18/12/2026 à 12:46, Wolfram Sang a écrit :
> On Fri, Dec 11, 2026 at 12:07:25AM +0100, Wolfram Sang wrote:
>> On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
>>> Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
>>> LIS3LV02D accelerometer. This model features the same accelerometer setup
>>> as neighboring Latitude models, enabling proper sensor initialization and
>>> functionality on kernels ranging from 5.15, 6.1 up to 6.12+.
>> Useful, but with 6.13 this code has moved to
>> drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
>> adding it there is still a valuable contribution. Do you want to send an
>> updated patch?
> But if you prefer, I can also create such a patch adding contribution to
> you.
>
