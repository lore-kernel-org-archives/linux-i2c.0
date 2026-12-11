Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997630;
	b=gbqcUwEqM5ZZ/XaU1oZqvh3ZltY6Qd0UluOzRJQ0G+iOzUqIH6oeAe7dFqTAB1SE5w2S
	 PEyWvDQGcb4tNu9iZspDcDZ0BUYnNODA8kCHUkx4NXN6hyNKXL+/Tf6C+aFHxS3Yf2qZL
	 cMSYgF5JstrsQzcNMUR+O7XcP5x/E3TPIPWB7hL7rAV6snx/6LcoHpZQOeEW6ZffNTQ+D
	 GLGIQW3J6BsKasmS5HZw1Jl3w4gkhkYq2Gs/TxaTPX9gjfJw7eS2fLQrGfWrc4ytZz5L8
	 wy3BnOhDPyYrFtLetv/+xBzD4Q5pdJ+mSESIT7Yx0sN+jcV4ImNgBKqIBmEmvdi1aDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/a2mmvJVxSy09YWWWDTqf3Jx/6c8vwGjPzYruo5bLsA=;
	b=Cr6e4kXTI8IJyMzuOWXkHcaYPmbFiwXlMNrD8je0rINMZ+5NRTb2J+OolUDYW9oZkBcD
	 7t1xcUaZ+rZIrF6rVAveAX8R/PM8OqhzZl0Apmhpuy3+3Ph2u5RidBbaSzN8dqmSjpwsp
	 D7cVfXweUdPNWBIs+y+lxLZQZRB5u/CtFXqdef4A8ELHZww7nBPu/8BIvijlprHXYpQCY
	 bTCBfC9BW2caHvPgn+sjHyyPxk4tjyBjp4+b0g8WvisKcW2IqF1avv+vaZf9bfw+/N+Mn
	 DaGjt/d+yd8vXMNUtn2SsKj0yaKXwqnz4AUvORx6g3ggUT/qI5HC71Ppm8Ysbj01Z3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MWpqXoAr;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF4606A330
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MWpqXoAr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=/a2m
	mvJVxSy09YWWWDTqf3Jx/6c8vwGjPzYruo5bLsA=; b=MWpqXoArSEW3O7Oqub4/
	GY136QcAWlRxSt02D6qXx1M71708/WvT1rRmWfuUjX46OuwVxGwd+uZwxtyg1Jo2
	vITiCf6F1d5RkEQlIbik6dkJS9oL76drqxp8rPMejWTU9dkTs8Q68fooYO2vw9W7
	aLCHZUE3Yacym65D6jxmX4CLBztBhJmeOM+IiPdWLcOIcwM2Z/ihYdsqFsRObQ1V
	4aNnR9pO2+hFvQnkz0lE5SzEQ5W4xveONVRsGEBEpU6IADNcwv+DW2A10bq8sA6c
	7JOD0BFDMcKOHoeAOKyobm4NHDHTApsFEybthoPnjmdXW4nzbxJh65cSVnzESjA2
	+g==
Received: (qmail 1426652 invoked from network); 11 Dec 2026 15:00:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 15:00:26 +0100
X-UD-Smtp-Session: l3s3148p1@L9MvHVxiTtkujnvP
Date: Fri, 11 Dec 2026 15:00:26 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: mail@andrewgigena.dev
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bryan O'Donoghue <bod@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-phy@lists.infradead.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/7] dt-bindings: i2c: qcom-cci: Document SM8150
 compatible
Message-ID: <axwB-pBD4J7OCslM@shikoro>
References: <20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev>
 <20261106-sm8150-v7.4-rc1-camss-v3-1-0103e8a0bbcd@andrewgigena.dev>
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
In-Reply-To: <20261106-sm8150-v7.4-rc1-camss-v3-1-0103e8a0bbcd@andrewgigena.dev>

On Fri, Nov 06, 2026 at 06:35:33PM +0000, Andrew Gigena via B4 Relay wrote:
> From: Andrew Gigena <mail@andrewgigena.dev>
> 
> Add qcom,sm8150-cci as a CCI v2 compatible, with qcom,msm8996-cci as
> the fallback.
> 
> Signed-off-by: Andrew Gigena <mail@andrewgigena.dev>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Applied to my for-andi branch, thanks!

