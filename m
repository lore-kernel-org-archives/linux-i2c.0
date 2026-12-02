Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210933;
	b=byDEg91f4dsKUVJCioVyM2DDhPe6oCX7JTyxGkE04XCVH46bHfirT93PGt+arLqH7Hyk
	 NeZAQVlIccx4QRsEsWXTOXVGcJ5m8Nuj8BAGHXKzrQ5kR8BtK2TF825FinzWdwRO1oDtE
	 /krh3JipJiyCt6/jYDjjzDXSKKmbwaGSrlVIQlzDCdKAHSm2N0Uo5JSPZgbrkVhXoUR3b
	 lf9iIdHj5B03AN6Kr8+s1czK3Zdu+UxX2O71+NPhBYIMl8KVaSbY770S7ZUvEXWXQYe2l
	 tLS2leWpZqQ0vBlVbuXwq1INZiM2pY18kM/HGoI2T9ggb21eld8Qeg/ejyzD2/k8J9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ktcG+vE8u348ey7pWwyCXz/Fd6SlRpieOQdR3d8bvoc=;
	b=fGHJji9kN5+wSjShZCVJuUp10hNB+lFXmLELSTEHd/Q5cEqnl0iYkXAunzNoj299qCJd
	 DPLhkMaC8nWWOjyhrRFtHdCALIxC7KA7Xci3TXjoywGznNwnk0m4IzdTkJfPKzrJBZZX6
	 N73JHqqNkUPt0ABSvqHvda0EwY58FjtkIl3rndjQ5ElnZA9zUrcAQ1Lh3eQvE/wYmHZ1b
	 zKyAJaN1xw5rTge/hujuMTrIG5d773IYQnN7NaUQofTBu41qVRhxjpXl8eFt9fo1jqgZF
	 O7I+fF2rru6CQ+dASWVuEKSR6KS6qcjnnPB4Yp6W8SfCn1+uLu1Kzw7Ydvreogv+M6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmIOCstn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F962606A322;
	Wed,  2 Dec 2026 11:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmIOCstn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60CB1F00919;
	Wed,  2 Dec 2026 11:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210932;
	bh=ktcG+vE8u348ey7pWwyCXz/Fd6SlRpieOQdR3d8bvoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KmIOCstnNAxvqS8EAqZo1A2EnmoFm9CpUbDiwbBMQs3RsNbQgx1KRfoZLutK5UUT8
	 tbLlWBK4MpUroJQjGofQs+bxIYypMJVMglFY/ySve93OHtN4nagVYE2b6p7LboqD6e
	 3tvKR5TlrZiBVMey4jK0XB4VSrHgBoDblYCJsPVZzZ7HoXjEu1EUyQr86o/PeS4yBU
	 Nowb0Hri6/1YA3GpxSSrINZsdcpw3baSZIfTPkuzPzW61mFnzsswszy63z1xcORAYl
	 sXATPz02ivtHTWvbbktVqnj71GuB4c42HYID1NifhSf7OECNvppoeYoMZ8PtWvM+hw
	 hvmQPFxkfZflA==
Date: Wed, 2 Dec 2026 12:28:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Long Zhao <longzhao@ambarella.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org, 
	Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: i2c: add Ambarella IDC controller
Message-ID: <20261202-supportive-cougar-of-tempest-ba699c@quoll>
References: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
 <20261201-cv75-i2c-v1-1-729176f61836@ambarella.com>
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
In-Reply-To: <20261201-cv75-i2c-v1-1-729176f61836@ambarella.com>

On Tue, Dec 01, 2026 at 06:46:38PM +0800, Long Zhao wrote:
> +  clock-frequency:
> +    description: Desired I2C bus clock frequency in Hz.
> +    minimum: 1000
> +    maximum: 1000000
> +    default: 100000
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/ambarella,cv75-rct.h>

Does this build? Look slike you need to decouple dependencies.

Best regards,
Krzysztof

