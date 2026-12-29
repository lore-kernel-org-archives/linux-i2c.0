Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534093;
	b=PS0lDqwzoT99NXpQW+dLIwiCeDbkqXFjYr+B5UKDidy/bXbMxJHlLVAg0PjX3knw6lNc
	 XBYuRuMOHj7GAhELYqNEOCxA2ArsBLDkoz8WQZ2vSw6bXZDKvXTJcY71uvjYjZJIzVJdi
	 AJ2UyFZ9JtX2+MwwGcHi8m0H4C7rjrRlVTJJsGj74GSZiADxFdtavdqAdKNr/R74T93q/
	 TKnU66via0HPSANsL0F8g82+9qfus9w/2hqUaScUcIhVyzDGEVxfTc5NOmXiFmrCeFd+R
	 80z5rTNBuk1/+5xF5BEXuJikvH9tvKWf6cgr9UIITY7AvDH87ySV0CLrHKlIseq1DqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G+iFu312SeqHdEDadFeuMTGLLJ8wFKlvRrsNVyNLVTE=;
	b=bq7dXmqPpKu+iKHQAktrAYRAQ2eEj9+N2fz84F4/GaOUyWFJEQneVEzmv9ObstmE41LD
	 bb2TeX/1e0Vrr8ZekC2Umcgd8xS82LuwV0fYEy1ZsVc/r8BCm26GO+GGFRpDazbAOUdg+
	 sSN+LzZRwkSR75t0ugKOq516HMfEimOohPpYBzjC9v8QFvYNDuqNibsP45ipTPegMUMt8
	 WPWb6AgmdJO2bxAejHnMkt9mZgZgncleBqcEMMVyZl/ACFWEskcF12KLeNNNxBu9HjYjJ
	 cbVNWsyxFwSLxPELU96mr0uV5+3GBfaeaR8esfizcKYc7+BNy+VO9tCIspFV82ZG49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuxpXWt+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1166D606A687;
	Tue, 29 Dec 2026 08:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuxpXWt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3E41F000DB;
	Tue, 29 Dec 2026 08:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534092;
	bh=G+iFu312SeqHdEDadFeuMTGLLJ8wFKlvRrsNVyNLVTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VuxpXWt+35vAUqkXmi1xazLkITpCsurgrzXU2FNHFskmuFTjK9yv8jCLNAqQ9acaB
	 k6zuZINRyFMNsqSnGnd87gB08/2G0cuIiFp+/XN0Pym6Hvc3BAjk9QNdLQcWoYT6Ov
	 ELjncKktmkEWtVtdFT1eUKd+1ZbTm1z65LB+Xr5h5qEQierjTCcJRJnLSPREzme77d
	 6bg6wKgTezevs3wcJNDBMkq9nJSYawluispN5PZjqUbhz6EU5fNjr6v3LM6YlJLNqW
	 2/6VrVURUxAZiCt1UzC6NkFu0guPfEQAmQEdhTd6akPyRP3xB2kVU4KEMXI/MsRp8d
	 0IaQ8zWYmw8vw==
Date: Tue, 29 Dec 2026 09:48:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Yufei <lyf98405@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
Message-ID: <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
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
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>

On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei wrote:
> Add driver for the HiSilicon Hi3516CV610 I2C controller.
> 
> The controller uses a hardware timing command sequence engine with 64-byte
> TX/RX FIFOs, supporting standard (100 kHz) and fast (400 kHz) modes, single
> read/write messages, and combined write-then-read transfers via repeated
> START.
> 
> Public TRM: https://gitcode.com/HiSpark/Hi3516CV610
> 
> Signed-off-by: Liu Yufei <lyf98405@gmail.com>
> ---
>  drivers/i2c/busses/Kconfig           |  10 +
>  drivers/i2c/busses/Makefile          |   1 +
>  drivers/i2c/busses/i2c-hi3516cv610.c | 529 +++++++++++++++++++++++++++++++++++
>  3 files changed, 540 insertions(+)
> 
> diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
> index d7b895083..c6a5b16c9 100644
> --- a/drivers/i2c/busses/Kconfig
> +++ b/drivers/i2c/busses/Kconfig
> @@ -706,6 +706,16 @@ config I2C_GXP
>  	  This enables support for GXP I2C interface. The I2C engines can be
>  	  either I2C master or I2C slaves.
>  
> +config I2C_HI3516CV610
> +	tristate "HiSilicon Hi3516CV610 I2C controller"
> +	depends on ARCH_HISI || COMPILE_TEST

Where is the HI3516CV610 SoC patchset? Why would we want a driver for
hardware which is currently completely unusable?

Best regards,
Krzysztof

