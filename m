Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850939;
	b=MM+fqI4AvTCe+yWToDjnQFhWwAD/IjWVahaj6/dXGTb9x4WSOCONUw2BZvYSn6uf/FyW
	 CbHCNr6h0Dzq/O+Nbgm6miVJdlNo+4Sbf7Py8TMyHECvw85vcn98DSzG8uh5Cxxk1BSZb
	 TNHj7FEjYTzNdAbOpi1wkjogCivQANJ1F24AZ+ZKH2r4IfcTFZp+X+COBYyhGxZwsvoCZ
	 a9mmtDPqiMD8z8BHvs1nicSP4WLmV7Gd+HWw233Eyt8puXMG9V0j6QucRkpDeG1TTkq9y
	 4kxV/NBjBO0rV3vebAN056ICsphp750+BMXYFSDk8lKHvMq3jAxzUVOFr1VbVXG9CSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qvU9pe/qdBykIrOk8qLyenRz8GauaePRDAKlcd3yVG4=;
	b=D6SZUOHfKGZNsD0OPh8M78hooUVhHAyN8q6JihV0lxOY/FenWC5j2BmqTyXilSoZUPc3
	 BqwLUGHN9BNbugfFlbIe1HH/dXKSRJNKHsot2iQn+4trl1GoAU3K83Mu+0JLBLUypMzQi
	 d/VnS38HCz9pwTXnJtdIYKANk5H7+/XI/LlQBEvALMD0PxrTiZXp4lCxFnrAqclJ/5BME
	 UY7wMwORvLQ+37NcBa71dv6dIjv9dKCZO9eFIoSJwKToKLpS141plgEFIcxZ9RKVwKpO3
	 Z+TNrIcr/saTQeO/uRxdwCwVdZuGr88pl7OvkXlwVLSVcW+pH+VF2XfWt3SW9pC44GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F65yh8tA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97564606A31A;
	Mon, 21 Dec 2026 11:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F65yh8tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE271F000D9;
	Mon, 21 Dec 2026 11:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850939;
	bh=qvU9pe/qdBykIrOk8qLyenRz8GauaePRDAKlcd3yVG4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F65yh8tAgVZN/vm6xmUB4nzFiiNjBHp7aqt/z+Qujkf99NrJJN7gKmW03aFKlm/ig
	 vdUTvPSaKz8kjCeZ7t5q/nqLUkx0El9ythsOhNMPDvfsCwXcKB2fZJEE25PD7PUofv
	 SG6jp3TyoYUdTfTqtr/oJxbVa5tdpIdGDt90wZPTurTSnRI4aW81+c9bVf85ezO6EV
	 Cnw/SevP07fG8PAsQhKZjCr/SV0dMCKhaDOUQ2pCKzOXSL6a6A/DzhUAc+9UZEbAX7
	 fcfLOj8AoN/ACW831NBm6ouJrF+RkNHA7r9gtkmf79+GIwGb7QwHkkq9NPaRmDxt1m
	 OpdjDf6YHlkpQ==
Date: Mon, 21 Dec 2026 12:02:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Message-ID: <20261221-benevolent-evasive-ringtail-cdcbe5@quoll>
References: <20261211122116.279507-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261211122116.279507-1-ankitkhushwaha.linux@gmail.com>

On Fri, Dec 11, 2026 at 05:51:16PM +0530, Ankit Khushwaha wrote:
> index 000000000000..64c2c8972d88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
> @@ -0,0 +1,60 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/i2c/img,scb-i2c.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: IMG Serial Control Bus (SCB) I2C Controller
> +
> +maintainers:
> +  - Andi Shyti <andi.shyti@kernel.org>

This should be rather this driver or platform maintainer.

With this:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

