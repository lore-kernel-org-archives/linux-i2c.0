Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454702;
	b=DTLOvKgMdu3mK41+q2WHqFt/iYU2205l1eYHsXkvsVP4N1kBR5uRo0AjTA2TgRlTBbnv
	 xd+6FIdKUYQTXutDNEbPJhDLLz/uW8FdMRw+qbsm1cpMvU9fo+Cs6EYD+OZw8611Uurl4
	 Mi2/oJzuI8Jjmcb0z1fprMDkuoukaQsUIwGHYIsO8Kay1VOhxdxepGajdTXQBAfGnXDJ3
	 dJOS4Vns7S6t1GR2yVFQCKJD6LEMEfmBEICi5ng9P4FNte9YS+TnMo0aBPJf+4Eq2LRHc
	 0DcFFya+sCxZ+Gt4UWWLpRO8sKbQBEGeeUiwxfku+mb88A4sKYogWm56zCRmI4kwpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
	b=mGEy1JE2QB9Zu1tNXXCJ65YkS5Fp6MyWImBq2hbnKf1ejm4rrohQWhFXkXBTLuFK81du
	 EpzHJ6GLY+mQw1fv6Jh1WPeDBg6S+S0phE/ScS7Te09SjFK1kLYE4K9cE/eaDGeOt07D+
	 fkEciE9JlTTOd/tLpWswJo01VzPK207fztO9ddWItjcwlr2OFEor4kdOCN1E4OqCu9Cbe
	 1EzAEaH9DGLifqSN1MI51ghme7tS0MVpUCy2dslnx2DrgUVmfCqMi0K8GxCSTLyNSX6az
	 Unv49olDkVcHuQpOP7ghWywo0UhWO6h04IH2H5cmomc1qfLraoRpq6Jsg/MHCItyc/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB8C606AD21
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 20:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB8C606AD21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so108061fa.0
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 12:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797454700; x=1798059500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=yCzfYm7XanOiJPKBfQnve5GylEmdtyLPjheML4/BVZpJnfgkZTNVqpI1HoD5xNt5Yh
         rykoXRIJKb+6YdDXHTCMwMJ+lV9jDT7rERfgPSQFVTAMC3WWjoITgzReMAZxdmN+CfwV
         jRLnhHvNPxtxyXCNmYV93fvG2PAVEVjvs33BrD8IDde7czIMLGrUDWWuE5e4GqddXKpi
         WbOwaSFxxHJpZYJglO+2A3CHX93h4lAi/0ZkwAGx+Rh0STd6WUjMro/dYQ/AerOyWAXQ
         P4gx7e8PHZZA9jjBCFmOdnEBYd1xOVpGoFDfVgvHWSTWb/yS9oss8OTVi+tOwvLjP6w/
         cq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454700; x=1798059500;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=dLEtaMSJrNVCBilCCd93CVHhSGf1fjW3v3AdK2gDijVdWrCRHBb1SCA0WoViasM9C8
         8LqLV05vBXTO2SeijVhUgTYjqiwtAXXoy3CUkf9YUpYQFuWfCeEG7N+lmtJhxutw4Zth
         rqm3ByP4IHpF4lwQj3CDsPBrGaJhdVbfVXYkHq42gmQU+f4OI7+bwJfUUMo7tUU6uML+
         3hdFoAGi/gg+LlIFmVRZBK6VyHrKFrSfWeKUedz7jALNNT1A2c0Sdk5C61GBLRNnHyha
         Vf8m3MYd5aEfT54qyY4WncpfIDLA0UNgjMrdIK01sHJkA44aMdp4Xy97Kb482zpTtTrV
         eFXA==
X-Gm-Message-State: AB4q+uE2Uwfx7eeof6HL+Oh/U5aFAZ8+2NgAdgAsFgXwYjuBCf1YFemw
	oFV/n8ojOWm8xYWahkK+DSfYgns824AjOriYHNduXahCEipfd0xSOX3Yv2jQTNiEnNs=
X-Gm-Gg: AZFdTZeUW3IS7tP8VP6NKfHnUGuBKhSTz6hfY/m4aPdjBusExATZ6d02743u3rTrlYY
	W15+ykpHmgepsXyqDvX7lSU3QbLujgJwo20AM4xUWsMf/orkfbKCgarpDB2nom6Xx640NdfMNvr
	OdBLQ5KIPJ39p6PqMI5QLCRIp2B5MraD+XGtwkdzY2oUuSqWRCRrcz+pUUk03uHNqgBkTXLkTQq
	jJv/kyXw3kjYfEDJGJK3YnDfoPMbeokGW+AXFPzmzKXgXrWPMzRlXdEOcP2QGnqLW5hZs3IrVpr
	IEWAbmdXVOPtL+Umda89yKgRxo86td+WM2e2IMvJdja8aN2gHt7vtEG44ehhLAj+5MkxWXIw7pM
	bIb1al7gn2pXAxigLU6LVJqKQuvjUcwONoMyqBfJ6e1AmwW2EvBlhUSY9SESz4YiXtIjAhTBi7p
	W63dwrEB3VBbJ+nDriO/0tLVouD60f4c8nsO29OuRqF4+ybdfw2K87igoCDvfxjF+da+ys43XUR
	mwNaP1YiWa1bOTuvyn6G8w5hBmARmSSVO7w3MxzHWiSBRjwE0bEoL4doP8efOUDNktdLX4YsPUw
	o7ap8SCWAXm2FYZCiML97HQo/KYAZW082VsYAnk3kj3V5qtUbQ2CcprQ8WOHE/poWmD/Cvbna9/
	KnFxlBhVuXEqRO+BhB7oA+PabZRDC
X-Received: by 2002:a05:6512:2216:b0:5c3:9015:7726 with SMTP id 2adb3069b0e04-5c54bca420dmr1331918e87.1.1797454699671;
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1402681e87.35.2026.12.16.12.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Message-ID: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
Date: Wed, 16 Dec 2026 22:58:10 +0200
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Todor Tomov <todor.too@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 16:16, Loic Poulain wrote:
>  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo and must not fall through the clk
> disabling.
> 
> With CONFIG_PM=n there is no such cleanup, as
> devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
> on for the lifetime of the device, so the error path still has to disable
> them itself.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
>   		if (cci->master[i].cci)
>   			i2c_del_adapter(&cci->master[i].adap);
>   	}
> +
> +	/*
> +	 * Runtime PM owns the clocks from here on and releases them from its
> +	 * devres cleanup, unless runtime PM is not built in.
> +	 */
> +	if (IS_ENABLED(CONFIG_PM))
> +		return ret;
> +
>   disable_clocks:
>   	cci_disable_clocks(cci);
>   
> 

This change has a conflict with the other change:
* https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com/

What is important, it is not just another merge conflict, under the regular
CONFIG_PM=y situation devm_free_irq() from v9 1/7 above will be skipped, and
unlikely this has been intended.

I'd recommend to join two changesets into one to exclude the resulting new error
coming from two fixes.

-- 
Best wishes,
Vladimir
