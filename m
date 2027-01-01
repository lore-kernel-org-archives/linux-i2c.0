Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766597;
	b=kh7qVKv55sqtCJ8xqyuRcAsYz+yY46KZP+C6p6qeSG2hVCdjjxMaTzAQqvBeTfgfD5N3
	 aZN/PbcGft+JyLY0WE3XIVkuWiKn7bRZACULbDsbv1XlkZ6WYgKDRQhUBKwiUK8xRQtrA
	 SNHIr7JuSUxqOFKPC2Ar1xXtp2+AObYAZzxHZQx+18aBMuzc+5D0eV4qC9JibBZFDrRcq
	 ZJp65kmi9pczwokS55fu330ndEDABrD4vC6ozPQ9eu2xi01OPYoMnDHfF6H/5ORF6KlmW
	 8BCR4DoKNpXs7mwYWVT3XIaZucQsLwXNm6prramY6DL5kCaeWPLozffsm0ArV8rUG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
	b=L2grhsk7AdeKHhJaq6ZwL8h9cZYX0Rx3/KWe6U+LwzQsHtiUiVlorM7twrA6OIV3nqke
	 vStccuucb4BF2ho4lxfzubl1QYGT0ejfyZ4+xP0pXpeTJS483FA59dlmx2sbZciYK3c+s
	 /lLLzv17Czk4RdgnvYcBQJ+607AkfdGVPm2uvlDelz0oPhGxjzhMbPCm1E6YjUTusPZxF
	 k5q0FhBtJ5agNUv+CK2tWnLg+W1/wGkzBVxsS56dVJpbD03mCcDKJ7tfcDIUjyjYz21Y9
	 7yCuwwwjiD914+SAvxN+BR3CE+mzaWWQ1uIXXB2Jd7Nco2sokxOCIa+KZZ33ssWGjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egG3Sijm;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870E2606A31F
	for <linux-i2c@vger.kernel.org>; Fri,  1 Jan 2027 01:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egG3Sijm
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56081eabcefso73988061cf.0
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 17:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766596; x=1799371396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=egG3SijmFgKyDsg9LtINdS0OSdSJiuV5ZDdVaL/bBACOP+f9cflKeViIEP2sWoiNU4
         SBuWzY52gA+W8czSA1kLisPdaQHRdRpioA6t/NcHL3QN2UuKrFtEbDDHjJqCYrk9LpI+
         ZCtOU0ugdKSvUj89boNXO/dF3pjaTci976XsAiuoRAshovn1PhRU7ZYH5aRXKGMOudeG
         RzVZAUz2Vg4P0XjiSfnolt2xrItZH+EXAeWqwWlRk6UOe1t0DPuq3aWl+zlB3TpuHoUk
         ZCmBYOX47Ev7mEdkE8jZ6u1WykFIgAcGE9iBpHuNPTbVWESKRI+fhzjFZ6YnFgcFTsiV
         tsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766596; x=1799371396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=JzYYp1cBRqDrL7rVEgtf/K0dK4CPINPvHoBABtHQOtHFr0ZFOvs7juFbt/hhM6srdJ
         Trsbc8HifV0L0xhAb8h6pndqpHpOq1+d5fJnMSN64hZoR3hIeUbwfiUvQrCYKfBB30Sj
         8VSJMyFioJhFNg0fuxBYsfaqOsBTI5nVCuvioOXA38cb1dnNSlETHzjwaB02skc0NVMt
         p83MONwzSlYSyZbusNUf3VjiJdkfmbTKa4XMjuVrgVO8Hc54PSJNSFbYW6Z7XepEPRhM
         kYQ5OVAg1ArWXMS3uLcbVH8879Jy9n77VXA9WAo3gml55hP0cv0yktwbMztieO7etYQD
         Ht3Q==
X-Forwarded-Encrypted: i=1; AL+hErEw+i9cxVewJTkpNEZLijZ3Pp8PA/dZjVCq6ls7odlmJ/qruQqr0H4F91bR9pGdVkJCiVaUWVkkv4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE3iIqB3vqMAfSMMvREFrYjHLcp2gPDRNCTHwF6c75BrzuMXvz
	jsa47OR8xH2cQWvSrCtdYNCtc4HRWAPhmeASdUmhoxeA5TKqy+5Mam0c
X-Gm-Gg: AZFdTZfVAVA+adFIXfm+JLaIn3ij9M+/n1jOR3/yizbJgGtGsk5HhvS0okr5GB9tFiq
	HnzkQ5RjqfADaGrOugfl06inZhbzITnWLtHzT0qCkIJ7zsrcHxorlR8sDOov0e9Fpt9kX77+69y
	lR33g9PPeIB+eGBnB/d2/nqF/EbdjISJMkduAKCGhCrsK4eUi3JjG2omIWHCkWz08k3ThVU0kbR
	WdmCzkymB8jOtXpjTuXpIy6ZVbFpWEla2XoPL+sTKHzjBd0m25dn3xxe35M4dNUDHNdq/6OqQF9
	5HDSstqH0pTAB09iMEdQdnixeSlRCMT/K0ZDyUaf8V/oXRheUUYxjASDAEM3vY6Fkxf5dvVDOZy
	uNRSU7VWX9ABp59UwueTq4FyUDH54kqS6n7h9fM9obt0b1pzqiNf+oHr4geTkx95AWTbhZPh+68
	me2QHx2MITk75WobN8ytXD4FFEdte94hblAyrrPc7uNGm25wV/r7iX0WGTsH49IEu+mxY/mLToP
	4LZaGTlSqGQ3iet4X/k+QlA1BrL5A6RJiYCzYsGOQQICOdK7hozZ2QoWUs6V/3NWWhBGwtGbEkf
	xRO8lybeFT8cC4ZhQL0bQzf3V0AV0N44AC89OKQbSrLGeLnn/oou5GaVqDwD5CapvzFYFBGtR2l
	VxS0=
X-Received: by 2002:ad4:5c82:0:b0:921:d630:9b7f with SMTP id 6a1803df08f44-9249fc311cbmr592637916d6.2.1798766596496;
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm205327216d6.38.2026.12.31.17.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Date: Thu, 31 Dec 2026 20:23:15 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Wolfram Sang <wsa@kernel.org>, M'boumba Cedric Madianga <cedric.madianga@gmail.com>, 
	linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] i2c: stm32f7: reject an oversized SMBus block length
Message-ID: <azb_kenXM-opOY9z@fe-arch-pc.localdomain>
References: <20261228060746.4082487-1-liuwb@xiaopeng.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228060746.4082487-1-liuwb@xiaopeng.com>

Hi Liu,

Thanks for the fix. One question on the oversized case: after
setting count to 0 and returning, nothing clears RELOAD or writes
CR2 again. Does the controller then stay in reload state (holding
SCL low) until stm32f7_i2c_smbus_xfer() times out and returns
-ETIMEDOUT?

If so, should this set f7_msg->result (e.g. -EPROTO or -EINVAL)
and issue a STOP so the transfer ends right away?

Felix
