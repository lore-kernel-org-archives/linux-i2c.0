Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233626;
	b=Dk6nbYM7R7gtf1dIRV3ZjVWpNaG3AwSrQpUM1fTSniqDtEER2/vcXrKZbRp+hClSkP+S
	 KmAN/pHKhG6z7dGgBR4RlL4xiR/PNQt5uaEB8RuPtBfVkzRzNmvttrTsw9anyGADLhiRA
	 WT0L17Vb0cyu5qNwmSkHv2u9X8PhbK4kFLQy8N4wSqscqVyO7CgCngLlfiDkU+WSHvtD8
	 eRr/Plbqnl2JGFLA31GLFSy6ohZI61j+rnBuoHWcTvWR/tTfMC0FNLQtLxoYOHyLe4MAI
	 q5Q4uLnsnvyUI3szIR3DTPIuB4+gC7EBGUpBeyBmViefAtQS9exN4QCXf1qMzv5czTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dxtR+Lh5kef0YpkkSThBqT2OkAm+4rUGrrFt2zgpVYE=;
	b=igeMeCQS0f+yBbgAT+s5a3BNqzIaTDhWJrQBXD4qtP0AKN7mTUjn1u/Hw253tEBcKwVx
	 MkD23n4779fgZmziy7mdt6h2qEasCxLro2wOGqdIbnyU2gTCzcgN/uwgEq1kEjsBqLOby
	 u0rP5TqJp0qs44B6C8YlLbM8B1udVKo1CtWFqXnkcpxj3N4RTNsBgJwMWH6jCx1VhkxK/
	 3pxzgrZQKPFkOGeCoM467CokAdqFHIAh6VGTlpR9bTDGUiHDLrHuOt5D1onOlIsuiuSUy
	 01cYiW8XFoW1PaC8JiIqRE8WudtecsblthZf7UjAheeTMtBSxb8wKvfcDL78dsL4ezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bw+iksEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EE1606A31A;
	Fri, 25 Dec 2026 21:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bw+iksEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E151F000D9;
	Fri, 25 Dec 2026 21:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798233626;
	bh=dxtR+Lh5kef0YpkkSThBqT2OkAm+4rUGrrFt2zgpVYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bw+iksEVuccdsLMFHuTI/NYf6QMpWbwBDg8Pgs6hDkWJptepd79wjyj+eDRrNe8Gl
	 lng3rszD8MTBhQ7ZyqCrgVAO8mRubd7XhQhmcSuZautJ0CUAZlMSvBYaqlZc+OvIf0
	 ZaZdDoG3kJ75h5SkAj+tLHY3gxPYBlKWkIgt5+zZmpcy4LOWaCRCVeRu/50YUiy9KR
	 uXKP5/huKvRwIncwUikKZGB0Ay5uDgT5/Yx8/DO0oUfOmKNbWFT8Lhnsa8mTqOgyvB
	 ijR7tMNEK4DlRZv3NM1qQIN86W0zaXGoGiiQzRdpBNa12ENqts4EbqtVy9HR45XhX7
	 QYkbA6unxYd8Q==
Date: Fri, 25 Dec 2026 22:20:22 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Kennedy Cheskaki <kkituyi@hotmail.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>, 
	platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org, Lee Jones <lee@kernel.org>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
Message-ID: <ay7dujqyzGwTT6et@zenone.zhora.eu>
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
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
In-Reply-To: <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>

Hi Kennedy,

next time, please, don't send subsequent versions as
--in-reply-to, they are a bit harder to find.

Besides it's also recommended to add a cover letter (PATCH 0/2).

Lee, if OK with you I can take this series in i2c.

Andi

On Wed, Dec 16, 2026 at 12:13:26AM +0300, Kennedy Cheskaki wrote:
> Add INTEL_CHT_WC_ATHESI_RT80 to enum intel_cht_wc_models and match the
> Athesi RT80 rugged tablet via DMI in cht_wc_model_dmi_ids[] so drivers
> such as i2c-cht-wc can identify the board without duplicating DMI checks.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
> ---
> Changes in v2:
> - Split MFD model enum and DMI matching into a dedicated patch as
>   suggested by Hans de Goede.
> 
>  drivers/mfd/intel_soc_pmic_chtwc.c | 7 +++++++
>  include/linux/mfd/intel_soc_pmic.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/mfd/intel_soc_pmic_chtwc.c b/drivers/mfd/intel_soc_pmic_chtwc.c
> index 1111111..2222222 100644
> --- a/drivers/mfd/intel_soc_pmic_chtwc.c
> +++ b/drivers/mfd/intel_soc_pmic_chtwc.c
> @@ -180,6 +180,13 @@ static const struct dmi_system_id cht_wc_model_dmi_ids[] = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
>  			DMI_MATCH(DMI_PRODUCT_VERSION, "Blade3-10A-001"),
>  		},
> +	}, {
> +		/* Athesi RT80 */
> +		.driver_data = (void *)(long)INTEL_CHT_WC_ATHESI_RT80,
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ATHESI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "ATHESI RT80"),
> +		},
>  	},
>  	{ }
>  };
> diff --git a/include/linux/mfd/intel_soc_pmic.h b/include/linux/mfd/intel_soc_pmic.h
> index 1111111..2222222 100644
> --- a/include/linux/mfd/intel_soc_pmic.h
> +++ b/include/linux/mfd/intel_soc_pmic.h
> @@ -19,6 +19,7 @@ enum intel_cht_wc_models {
>  	INTEL_CHT_WC_XIAOMI_MIPAD2,
>  	INTEL_CHT_WC_LENOVO_YOGABOOK1,
>  	INTEL_CHT_WC_LENOVO_YT3_X90,
> +	INTEL_CHT_WC_ATHESI_RT80,
>  };
>  
>  /**
> -- 
> 2.56.1
