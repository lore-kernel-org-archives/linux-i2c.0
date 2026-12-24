Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115598;
	b=Ijxpw6SQJCC31VpkO8CtYH886eZ3odLYa4d1LOzfvy/UBs2WYaJrVoTc+3YYyp6lAQEt
	 qnGkxoQ4Z79RZElOOSW/1IZUEhTP0zt1nARpn26Dq88x8s9zqUEMjUZBBPBVq8JFelaK2
	 sLWh/MpicywebTp42m8K9SSToZ0M9EiwnSCWEc1Rkf+7jqzlt0+M2WhgsrXP5EA+5zfcQ
	 NL/YbEpjGKvj0CGal9quuV+kagOVMpq9mwT28Dw5oVN40kFVRLod/QHxgN2GSLgTW0UPK
	 cPcT63Cfw6quL3mF/kkOvninbjvf8PgalYCT8up+Ggk1r6vR0A/2BveAKQcBtiuUl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115598;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qUiYSFRDelwn9bR24PhonFpnv0yVk3HgbcIXVLvyVHY=;
	b=rK4CNAR7CEa69QjJH7+bGQZd3o7ZvsCkOCpTTY+1KkBdaPZkjJVHKsaGaV0lhmkapQVr
	 dVCCRUZK/pj9gbt3ppBtAWSLV+w5TOAGAl3S4Jo96LKmD9pFbqaIzzCbrRRJYFA1szM0X
	 a3cpUP3oQ/uaF0x10kjKTVomtS3KYRgfvI8DbjFU8H2bdQ2Qg7gwQL3si0mxrMddRupL8
	 a/ytcnWiTlnXtwTR23wO2POmtDSlkMTwFA98EX0FryGX98+GYK8BFQJKjXDYiaevWTa3k
	 Ygp7mI1bjg2dw739sGrGqDGfIKerrcD704XDqKIu+6baFlWUWbCn+pbeZ97GuKyqgNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeKhcxNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62617606A31A;
	Thu, 24 Dec 2026 12:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeKhcxNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561411F000D9;
	Thu, 24 Dec 2026 12:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115598;
	bh=qUiYSFRDelwn9bR24PhonFpnv0yVk3HgbcIXVLvyVHY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VeKhcxNm3fSeoHf3pxZ5X+PCB8slNME/YNLDqBJcqkZPDoH1HElcFB0AeZPuS2Omc
	 tZEkXQ9nOhMs5dsI6ea8FeKmG6Yxx4w1zvUqD4lkqHsJGDhQPT3ghjxYiHRO5Gfu5E
	 +oSFFh0cqzH9MC7njJra2NryBI55jw4Sgb63+GK/P37WZo/TYuPPD3Fw1K3LzT0Zer
	 JjEhHjhtuGMiIkoYguYuOEwod3iMQTTR4zRT+2sT8bIW3xvg22/fqI4+HoF0TYVO5X
	 /1vhSd8X0FoExMzwK02iHAOohOHsPUEY282okw46RsYdzabql4KnwZWBSHeKqd5Lgf
	 oD3/GMD9GMfXQ==
Date: Thu, 24 Dec 2026 13:33:14 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Carlos Song <carlos.song@nxp.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: imx-lpi2c: fix SMBus block read with PEC
Message-ID: <ay0PeeBrJJnEk-eE@zenone.zhora.eu>
References: <20261104121108.659820-1-mwalle@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104121108.659820-1-mwalle@kernel.org>

Hi Michael,

sorry for the late reply.

...

> @@ -612,9 +612,13 @@ static int lpi2c_imx_read_init(struct lpi2c_imx_struct *lpi2c_imx,
>  		 * keep MTDR non-empty and ensuring continuous ACKs. Only update command register
>  		 * here. All block bytes will be read out at IRQ handler or lpi2c_imx_read_atomic()
>  		 * function.
> +		 *
> +		 * msgs->len is 1 - or if PEC enabled msgs->len is 2. Two bytes
> +		 * have already been requested.
>  		 */
> -		if (block_len > 1)
> -			writel((RECV_DATA << 8) | (block_len - 2), lpi2c_imx->base + LPI2C_MTDR);
> +		remaining = msgs->len + block_len - 2;
> +		if (remaining)
> +			writel((RECV_DATA << 8) | (remaining - 1), lpi2c_imx->base + LPI2C_MTDR);

I added one little change at the comment above

@@ -586,9 +586,8 @@ static int lpi2c_imx_read_init(struct lpi2c_imx_struct *lpi2c_imx,
                 * controller immediately updates MTDR with the next read command, ensuring
                 * continuous ACK instead of NACK.
                 *
-                * The second byte is the first block data byte. Therefore, the subsequent
-                * read command should request (block_len - 1) bytes, since one data byte
-                * has already been read.
+                * The second byte is the first block data byte. Request the
+                * remaining data bytes and the PEC byte, if enabled.
                 */

As the existing comment becomes the inaccurate when PEC is
enabled, as the controller must request one additional byte.

Please, double-check.

I applied both patches in i2c/i2c.

Thanks,
Andi

>  
>  		lpi2c_imx->msglen += block_len;
>  		msgs->len += block_len;
> -- 
> 2.47.3
> 
