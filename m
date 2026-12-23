Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026600;
	b=oiVb3KfaskEcSaO364da8NW9AK3QgIpNrv7uzNRO/IM2xju3j8K3BED+UgO6lhdLXJ3J
	 Ek5xeZ/zqHrJmD4SDFm/H5GqpRwzBHgfAiaTv2ahzzQAD7U0R2ZxamojysrYeqXjCR58W
	 nEP0esDXKrObwDLq+haJT1Dte4jVhPLuMNtZlMOVQpBqthJ86tpIg3NfrlsIljhbUAPZB
	 4LmbfJm3pmnU7wEzZkSOWyIDMPXnN+zH1NV+HeNB4Okv98ENjSFFsxplZ29YFKldr1nT4
	 j21v3OUqAYe6MYobReTQ1JMEFm649zo5l9U4vQG1NXf2QcRHHlS2Bwi7LzkoI/AeB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8QdqzNTIdPLbVJ9jHX08303ZdJxlOING+8ZxYB2XzTw=;
	b=SIhnriKWLPHzzwmvcrwwa8TjBV0J5Fqowk0yxPq2AybCgSs9IMfNwbbmwz+QkUHxc+09
	 nCnbAK7bHazxW0LwLnr4ObypK8cwIbM1D8qoscau4wOhRCTpPrJ7h+k+0ZtxX0nTH91X9
	 xmhwisJS3zYZ2FXVlwoYMI6hmI24zA4KUwDEffbu8+EmYipJoLmy+BPLoc/zF/0QKE0AL
	 hpYDe86v0dwYvN2Pkdbm5vRf9Um3XevjdeLsRiBMN6XhwoiOZgslMiG+KGRxG2Uaj6kl9
	 Lsjcnvr7SlNKVv0r1PjGhT612VAVhaG+oIDBbYG/t3ghsO/P0VBLELRFvIP34DpemxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpRNe1s0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6A9606A31A;
	Wed, 23 Dec 2026 11:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpRNe1s0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490121F000D9;
	Wed, 23 Dec 2026 11:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026600;
	bh=8QdqzNTIdPLbVJ9jHX08303ZdJxlOING+8ZxYB2XzTw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DpRNe1s0r9ZAtGc7PdUH/UPf2luEdBm40HIJgp4/ugtu19Uyr0QJiwBW5aaLtY23n
	 UPf5zqENhOZHFwfRj8M9n7tQL1dLsIkgrCyccF+VV6TVQoVVx4UxbnR2aSi6DLPoXl
	 ITUGjmlIz3ic+FITREaypyAr2t3szX29FLkYJTXBhgCsBVYB8KtJ23XebMozY/f9wB
	 pWUFLujnlEs+E77nbKtmYXuZwY9vjYPOSKYdXM26t9RvOOVC9fSYOjPTrc1tg48DQT
	 K4g+5Bbr+p/FM0TRy1iU5gOkS8nY1GUX7niIJRrYLHlzK95nryHKg2/Vd1k09qJg5g
	 jhxL+ZlzgQMFw==
Date: Wed, 23 Dec 2026 12:49:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Bryan O'Donoghue <bod@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	phone-devel@vger.kernel.org, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andi Shyti <andi.shyti@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	linux-i2c@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v2 01/10] dt-bindings: i2c: qcom-cci: Document opp table
 properties
Message-ID: <20261223-private-puzzling-auk-6adb07@quoll>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
 <20261223-msm8952-camss-support-v2-1-840b98d8183a@mainlining.org>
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
In-Reply-To: <20261223-msm8952-camss-support-v2-1-840b98d8183a@mainlining.org>


On Wed, 23 Dec 2026 00:07:56 +0300, Muzaffer Kadir wrote:
> CCI support for opp tables was added in this commit:
> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock rate")
> 
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




