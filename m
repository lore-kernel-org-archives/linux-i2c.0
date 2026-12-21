Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830359;
	b=b49/Sudb/V6Rw4t/qSgLlFLiS8ZB2nwHMKeAxEZ+eg7BER6+pNgGp8eirdj38kbXT7Zt
	 f8FkmbNFsxegc4aO6PbDT5EFY6GsFm42eq71zBpjfprtwzGEt7XyhHMaVpDxLuoxmfb4L
	 12HqPQJh3EYvx0rsZE8Esda504RTzwqV7dKMbnfcGAoee1qzvos7TCe+BeE2detQ+Pyve
	 GLshlaYxFNABpdtgdJ20Z20IfE8vfFCwbnC5fdfgrPSR6X3K98pM0V0AZjif+U/pGMmGJ
	 nAIpu2DakfQ+P7eEGT+ToNols1611Fe1XnUiKY01eN7a1Q4sXcT/S6ADn64T5gk6Raw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
	b=jM9DsXjorybv39cXQvbUyoxUPwLwDmW3RBXn6wioV2JdvPRvq6eoEb5FVt3dBMf5qpIc
	 LZ7b6yWi9YfqXaX4i9qUW2WS/v8TK5U6h6YaXIN6mFwCToqATzKQnsYIhku5iS+Ndh8Bn
	 SSDrs0d/DQMtvmvncpEDdnT5WARc69dmOvRBWs5PcaHakCZmnA6XiYImg6ZM3/5KfLRND
	 1sqyFy1V8yxw9TQLygm/2DPWTVFJuGsqIOJsOOvoIx2IWxmxYVVV+VC4ZmxoyMynLZw86
	 +uyLvhlBIByt8izJLOiZ3BB+fSKxYqQwtOsJVKyHDhkdKcjnLvK58HDbYzWTSSk+wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5BA606A334
	for <linux-i2c@vger.kernel.org>; Mon, 21 Dec 2026 05:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5BA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2181698f8f.1
        for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 21:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830358; x=1798435158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=rvVsE6kTkCz0osgF87kOTxufzwCeiADv3tS5pwK2PPTF6MsGbwbF4nyxTb/KyHEabA
         8WujdCI++yh+mcu1f2xUFMPBhepiSpBG3qRz/AciRzmc/7zGaiG0gG3TTelYY+4EcMx/
         J3eQryNVjNmVhS0YSiYc/ql+YS+hMHJhVPYABPn+49Gfj8Xs1/aQ1cif7admRQwIGmKp
         v2ryCFR4/zvMgR36FlhblY92YmRpd063S+EnxRpQmmwFPu4V7tctvv7ZZtMf9hQyeNg5
         B8KExEn/dkzn2Bc2XR01ZI71kLRCo0BB4iOswq6mERCX7brOa65K+P2iy6NaLskSh84+
         Ah9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830358; x=1798435158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=EpeQ8KU7Q5r8Q276xytmXScDhI3aQqoNJmgLtOko7l7VYwVARVXCkF+LuYT8ytcQsi
         EE0Y1mEW5l6I6x64ClPsHirrn6BsaRhy2d4AdQi+z4DYzNCJ3OnjGvvYZzz2wuRbxIF0
         LlXPtlwHSerrEimTQ9e8ybQ77to8iAIE22Dft/bRATdJo090Tj5Nl0mvBj7JIQL9BNnU
         zzYjdlTbvzNlMW/dHYCFSKbfbZdJow/K/KhPqMuPi5nC2gKAqiba2lP3JLxkQBJSMLvS
         orRkOPuaAtL2u2sAi0UPZcWTokTPae5IkcuXvaP1auFnVNF4oa+CZwMQlD8IVO2p/x4P
         Mijw==
X-Forwarded-Encrypted: i=1; AL+hErH54kuDfj47NWH/RxeSjSDAmTqKUpX2xWBa2XsvJVg+RoXO5IWMLtQ2VZ6+0Z/OxF5C0BDU0Wjfpjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaDsSAu3UNToIwUVPIccSbbgk8ZNxa4BYPpfiZjCjJGYYeIznb
	htnEZQyg0u7tI3U9SkgM/QkfCIVab/TsTcylR6bpqKykJfxRQZvPB9XP
X-Gm-Gg: AZFdTZcFzfaJfN/QsJ7LK1jrqKIQPMehlenGwVuQ8ORzYH1HB6sJcqvtQX2DVCvhyD5
	heQNM8UDbxOI8yyl8rZvpJP2vHdoH6tTYN4EiXOvWZ/se6S/tszgnvmXtXRG+7PVIq/88BJpFYZ
	5kJ05RYdbfDZGFTzkxF0OQuZAoBMv20ijcVm4I/SeUgQFPIKkfy/+CPOl7fwkaSsjCzG6JecrTp
	kGRPNtyzoIvFDPO3gLChwG9h95IKfVWfBmsks2lc1CwO4auP2vjljWAfiGp4YszTVYcJUhpHIBT
	HgIb1gLab8BDvDPtUU7kUI56m6IQektrQ4Xi6e7k9VnPhRlrHdWHOV43Qg5d3i5lnMLeKYgF5ka
	DIjrIyC5TCx/BqRgANlJUpWzRRc7SRsMjqr95+nHPA4Olp76DdZhQQv08QNkbpj7w3iixCPLLhA
	AV7ICgbS28TAzyXiRw3vABOWQdI11a4YwcHkCqJ6Ux7d5eXwQ2L89C3X3rPDXvVxombGZg9XJUG
	FX7WNeZ/qIZjGfXxJ50LIzK7mDCA2fUPaJkauKN8pcEZbM4rJdSdeZpVqgBJF5AGMGtIXO0v+Wy
	f406JOWLG3kTgEWJBiAa4Dn2Kb2pJ1QiVdhIoIhynYRys7qFM+eH/3F2zh7c6hQ3lpYDlof53Lt
	PWh5s77grG6AGAtsQ5y5qF0AXG/KfuaKEYzv/VbvkbVCmMXtmVlMpAhuZ09NvRf9FYFdg8P5IEx
	+1FYlgFvM6wXtQdQcNwSxSNtI1vYF17tFcKqYqubxOQm0R3NyxgMMOMqxQ9XNQFew9eABHmpJy9
	mI=
X-Received: by 2002:a05:6000:26c1:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4eef5a4a031mr8938693f8f.21.1797830357650;
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-dd42-3097-e84e-c465.ipv6.o2.cz. [2a00:1028:8388:a84e:dd42:3097:e84e:c465])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm14475533f8f.4.2026.12.20.21.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thorsten Blum <blum@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marius Dinu <m95d@psihoexpert.ro>
Subject: Re: [PATCH] crypto: atmel-i2c - find the bus speed behind an I2C mux
Date: Mon, 21 Dec 2026 06:19:16 +0100
Message-ID: <20261221051916.16280-1-pepe.schlehofer@gmail.com>
In-Reply-To: <avHVv4LscKrE4b7K@solitude>
References: <20261029082616.53365-1-pepe.schlehofer@gmail.com> <auieEHLkx76881ZL@solitude> <20261102170141.54660-1-pepe.schlehofer@gmail.com> <avHVv4LscKrE4b7K@solitude>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 09, 2026 at 03:34:01PM +0100, Marek Behún wrote:
> If the RANDOM command was the only command the driver is issuing, I would
> simply make it so that the device is put to IDLE mode after each command.
>
> But if there are other commands executed, maybe the implementation needs
> to be smarter. Depends on the commands.

Hi Marek,

I measured it on the test Omnia from user space. Random takes about 35 ms
after sleep and 12.5 ms after idle, so idle does skip the seed write. The
drivers only send READ and RANDOM, plus GENKEY and ECDH on the ATECC
chips, and none of them needs the state that sleep clears.

But a single read on another PCA9547 channel wakes the chip out of idle,
and the watchdog puts it back to sleep 1.1 to 1.4 s later. Turris OS has
I2C traffic about every 2 s, so idle saves nothing there at one hwrng read
per minute. Do you know what polls that bus so often?

Would you rather use Random mode 1, read the chip less often, or not
register the hwrng on the Omnia? Herbert has already queued the mux patch
for 7.5 with the stable tag.

Josef
