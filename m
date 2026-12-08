Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696838;
	b=AlnxTCbpT8vp7vUAXT+GHmQsxbUKx5vDnJpc8RrrzyFzmDMX0WM+HxwFk6h1gOEymTl3
	 fh3UdibWKCDdbu3riNsxOsojpHkXjpdMuKbOODitmBu0agNj0cbsQuX4nAP/MBy+xrULr
	 mkpm6wxGgCxrh6IaEd1qlzRX8zsi5w/4HAu3t5sKm4dvd59PXksv2f2QobyKgwvPL94fK
	 3dxVMwXLySWsxBL7sl4p7f8evjfpPcjX3RpoPuhFHYU07SNqwE4Wv57yYnkfvlgo6MLl9
	 Rb/xQXVz0FipVHqzi8Vlw0pIxWfjYAAXtV5YS9tQPboDSutgtHWdQp2i/6Iahw3Zy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
	b=mjNxBh7FIDQ/oyM/kTDQZbF2W9LmlQAFKPq0tOkACWFH3/NPvK4DlQLzDzvQTcFkU10H
	 DYU12SPcYmmx9YEUiB/zBFMTarwTpzEtCvsco2NpnOh3KJeLF6GI3l/OVOGJjWA3gxGpx
	 1QKVDCcuD9KxRMKEhfutkxwoth+aOGEnpqDufqXEy3h+ShT3AzX+iR1lWMKdLacgDUbKR
	 Mszevm1frqxagjfKoJuOXTPHsWMcjcGqt+E+DuDNl+rBl4uYQTU1nLDVCFJG6bUipkwbV
	 MhqSioUl9LZzUD/Te1miOgLgcpIornJg1HEc89Vl0dsnDHExFD9DCNFuxBUzEVhXe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceZ0Gkz7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E236606A31D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 02:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E236606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceZ0Gkz7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso596318eec.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 18:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696837; x=1797301637; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
        b=ceZ0Gkz7JFuZrLfgZB8rSshyYQmENSUKZ3C1SrVtzYfL4IwjV7CJlVC1idlWsrIv7W
         1nBebZub1fcR6NWwmaJNBdfqW+kyjyYFeAmMgq1FD1xrcHbCCB6y2UuQPCvrTHYMIhtP
         2k103JX0B8Ojw+KPWP9U4HCP4kk9Fkjz3YTcSbGEf23uAmcdfPWg6+XiM/85a8Ib5pIu
         AzUfKs8fhaU3rPa3JEPkbGEvJ+CAEQ9Z8eYc5VZFk/wpfurFLLieprijlH64lHEolw7R
         M6YjBHdgMuZcYfbbqRHL5My30PwVJvqTh+RF7jhx6HCqYYcf9A90bagxIB3r1bO1UIuP
         rc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696837; x=1797301637;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
        b=2qMyCvYwyg492SSOFlktuRAzTqGgvK5rwqv5+UpV5TnXCMxe8or/abbEtzdzMdk52D
         6TAkDug+l5+rI9lbm4Qr/KwIIMwu2d5j7ZvIApyON7KslJd01kLnEuYALLiwO08boILP
         Z6SZkw003GM80jK01YobY1Kom51ezxWwcsoUr2t32NL1ztWov3BnntR6634c+lhRga+S
         +McBbCmBb3qG3MzyBZinpMkPPM9NYzo2FU9gsMSh82LiLV2lifCcokDPkQ3MJ3nuWAAF
         IBHkPEg/Mww9RvXQ97ov4BJK3b4npwwI4I6i+eeOuBP3sgJnnqBgM9MHp4ORSHeLQ6qg
         JZPw==
X-Forwarded-Encrypted: i=1; AL+hErEWrDP24Gq0Vw/NbucbsDuKay6rIvGuVLj4YRvbV3APasluDVl8obyZwrzybtZNBYYZ0hX22+xuIqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM4+HpZ79QjWliCgdnXdX9E+aIhWYVsGeX7b3DNxX2ihrRa5RK
	ZJe5kAC6v+VkTssltZw+bIois8pXDxydEQoC2BnRulTsox0BoxxWIzD7FvBWGA==
X-Gm-Gg: AZFdTZfdsRsI6x0b93Vi4QVUSiKl68Mtp5AtkVRaq84xPCTOM+JLwHcU8xj4XAO4iQs
	L8YFAdcJEjIwVtaf81qB428dg52FUytxqMlP2/WX6DN7LnqOxX8BQPlyuRbMdvv8BDyLsln/OLH
	JHf91+nI5w6n85YJ+OPnQkRuV0QphDZAIMHB3iwCG/w650jiy0vfe4c8OpuB9+A8oSHhl+B6ni0
	zSEwQrtll55aiVzw4qWHr5nIP7JqcSEQ6w1qdWmCUxHgfqyOyPyMuB4fSgkfGa92t1gYb/mLp7N
	F9jWzZ+V1XxonRA9/MeI1WkvMsOHdGkHWtx3kxS0dsqttCQ4wh2FnUZ+sZo1s1V08moglplZCjL
	9PxI6yKZjGkCYwVs7EKs3DA1fTAy9rSfZV5P0LgytNETVhsyxZvbYt8CKMqSKbhafSRR2iC3sYB
	Ve8UHeUt2jj8D7alzxpHgFVo6/Ehu06StcQTKn+UHe8Ff5VkrJXhZck5U/g87xw1Cwdqow+31hx
	sqv3BdHIhuJcF+iP3ZXguMezx/IDzT42bzpYyTHPqNxk9hyPb8u6IRVqPsOkMyISuqyIcd5jjal
	k44OHS+yT8VRO/astDOgQJJVuOJk
X-Received: by 2002:a05:693c:8110:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389abb3ddd2mr1310070eec.0.1796696837319;
        Mon, 07 Dec 2026 18:27:17 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm48352829eec.8.2026.12.07.18.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:27:16 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Pengpeng Hou <hppiscas@163.com>, Jochen Friedrich <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
In-Reply-To: <179635151046.74470.3710088250720310471@163.com>
Date: Tue, 08 Dec 2026 07:56:32 +0530
Message-ID: <o6awv76v.ritesh.list@gmail.com>
References: <179635151046.74470.3710088250720310471@163.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

Pengpeng Hou <hppiscas@163.com> writes:

> The KM82xx board pin table omits the CPM I2C pin setup for a modular
> I2C_CPM driver. The later controller driver still needs the board's
> open-drain pin configuration.
>
> Include those pin entries for both enabled settings. Do not change the
> pin configuration of other boards.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 9239c89bc9c5 ("powerpc/82xx: mgcoge - updates for 2.6.32")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built km82xx.o for the MGCOGE PowerPC configuration with Clang 18 and
> W=1 and I2C_CPM=m. The preprocessed km82xx_pins initializer gained both
> port D entries, 14 and 15. No I2C transfer was performed.
>
>  arch/powerpc/platforms/82xx/km82xx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>

Thanks for catching this.

LGTM, feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

