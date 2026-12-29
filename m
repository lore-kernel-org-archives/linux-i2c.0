Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534200;
	b=KeKiIybgZG+RubbnzWOrBIZt5HSOv1CdkUVcFQ7qLSS55mOUg+T8BwCGqAX7HN3oYK9m
	 BMxFReoccKBGiW/IhLaxiMNLRfhsnNo9Nk7ox6JnHe1022M1/4DZ1/BPOtgcpurNMV46p
	 kKoIG6XtSUYjsR4E1rceXt/Umt+UgomHhJnf2rfH3QPWh6Hyu7kZcq0D0B5EsYWG0BLVZ
	 Fiexmhd0a7Gq4na6r4WFRhq3T9gLLw2wHmg7PLgto+/3tmha7HvmgkHCGRXbLd/LwywZZ
	 qbAN02MxFGBXS/VieEhmy7goB/5jEcQOjFwn3ERV24zkR5VejCk6ORrA4aCAkAan+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sPFUx6RWPSY4wDp8oK5dElG1BAbppWqotcgY3vuW8/Y=;
	b=idkCoxmd9GVpaWbgmkN/AwNnwNFq1Z5v2fVU7nKQLWA/xuUztU0MjLRj8Dvio9gEcJI6
	 Jl9vwty0ZBW6/agg3Eo1HBua3qEuz+CsZ7maZXtdDsYy5NN12t7rfUUbqsOa9oInxKWpq
	 WjeBA65R663Vl4Eif4OAJeXxgDRpSZ4RP9Nmw+zj2qlgyWv5cWEqg6PSUrb4+AA5gN0t7
	 /6/8KjsjjIMknioiF2ISEGRzsAlIc4su+sR5Gq8gBw5lqJtOP/XXS9P+FFV1vjTMjEIlr
	 VWymiygTe7grFOMw02oPHDz8+yBZBB6tHXvz3xjXZv/HfHeAnfaacLaOQ+AyOADukzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEpbFts6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE35F606A31F;
	Tue, 29 Dec 2026 08:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEpbFts6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CB01F000D9;
	Tue, 29 Dec 2026 08:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534198;
	bh=sPFUx6RWPSY4wDp8oK5dElG1BAbppWqotcgY3vuW8/Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nEpbFts6VLYTb6LKeWaROSzYbLQImbQp1LAoX0NwdKNHIJHCCHOcqg9/FMJ0vFktw
	 PapCwxLbklwotQETE07CgZDX2I5RUQVcZqVlCnQgbGYWrBgOkK21vGnypZgukpI1jm
	 /FYYKa/Qou9aWiNaufYEy87aNay1R/+tMju3RNHI9mfbAtzQw/PA8TPcGtflHuLjS0
	 vc4aOU4Tz6GiN0vQWG15VT5dSg59pmvWFB4UypQFMrav/D8pAx9QQvTHuKnPQEpqW5
	 ylLAFmi7KZmpPWatgPMgbSotFVIgCNJt36mrtcSUxnVxbeo/oTmIFgkQ5FFQfOKsKn
	 vWZNKwRiABVXA==
Date: Tue, 29 Dec 2026 09:49:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Yufei <lyf98405@gmail.com>
Cc: Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i2c: Add HiSilicon Hi3516CV610 I2C
 controller
Message-ID: <20261229-illegal-true-tuna-aea3f0@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-1-73099003ab35@gmail.com>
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
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-1-73099003ab35@gmail.com>


On Mon, 28 Dec 2026 17:01:03 +0800, Liu Yufei wrote:
> Add Devicetree binding schema for the HiSilicon Hi3516CV610 I2C controller.
> 
> Signed-off-by: Liu Yufei <lyf98405@gmail.com>
> ---
>  .../bindings/i2c/hisilicon,hi3516cv610-i2c.yaml    | 58 ++++++++++++++++++++++
>  1 file changed, 58 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




