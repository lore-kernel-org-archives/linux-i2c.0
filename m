Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533949;
	b=eX7x+ab39tGLRj3Y9n+8vo1PS/8YitEHiUQ4FzYkXXB1axhO9ECLzBTj1gLHC46qDQLK
	 sMyRgpCcs7+gv0M0tM+re8IahcgZEdwZKBYroj+RZ6tDgkuM7vGdmZ6B6Evrko8QiHu3+
	 x1B97Zd4QyRdDyzkRbnP9tNudHYnJTDHzs4XKIRf9iidvsh9vfbW5JVh1hHCl6tWpZ0La
	 40qA09Ny2TYxu7+yChsps1yGymk+a/CEoBNVlZ8z7TmzbxErtNGyBX8h6uKuZ+WLT/T5g
	 5k3PksNPD4XII+z2++p398ANMzjbpt1m+Q680MRI52LSVsez43IuryKOQdu3+WPHG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bOm8WL8vVfnHZPHgByxyWT7pgcEfEtzKpOtDe1zq9GI=;
	b=VhkmQmQIuNMmDnRsDEc6MmCknafnmM/dzBc3jkp36N3y9zzbX/lkYHh7sW4nAGv4mGC/
	 TEcSu+3CLXmlqSWnCOEdgXhaGbTOhgt4lkKEXSKqKbIKZyWUT7N/PhSJjZcjR9A1tfBw4
	 k7SFNONaZdSI6zpDOlYPCUbbEVnLTFZhHvdHzk5q9GAaiDwXN046hzo8JyxopfoRgVDiX
	 gpoUG4rnLpo7sBEeTl6aKG3SZPOnHaWL5l5HU0uuv0HYQbS7m5jk4kl9QbnypRG1Hb/ye
	 QRVx4I7Qvp31F0LPHRyD1xrIRNaxAMrB6rsL2hs9MailJSc1DFQtKHpRGJKjS3uk7Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4XeH0BU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2877606A31F;
	Tue, 29 Dec 2026 08:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4XeH0BU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842351F000D9;
	Tue, 29 Dec 2026 08:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533948;
	bh=bOm8WL8vVfnHZPHgByxyWT7pgcEfEtzKpOtDe1zq9GI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E4XeH0BUWp4d1h7CO1u2Ne5x7whBMOMxdIuLmSQn+LtExcCEMq/jkgUrlBFkAlGay
	 3gIYfqW9Borobu8vDD8U7n6ej7fuYeFq5K7a57ZFxUfaK8phnd0D2Z/Y9ebIIZXTnL
	 uzuB6qfZjXVQh8DY3l+3V0zQYC8KmGSlky+QLtnBd6fXjYEtAaL7L/ahg8fQZgHAmc
	 UhIrARricUgHVVJZGE3XnsBpy72eeYutKcN0oRN/C8vEZ1YaAi8wK/DF70ESzoHnPi
	 zKJ4lkrBWBGy3Ry3w15O8wsYiwpXALKVnbLHvzFaIXJnGACjsa0nr23oR924Qn09x/
	 js6fE8Y3V3OTQ==
Date: Tue, 29 Dec 2026 09:45:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Yufei <lyf98405@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] i2c: Add HiSilicon Hi3516CV610 I2C controller support
Message-ID: <20261229-glorious-groundhog-of-triumph-21a248@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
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
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>

On Mon, Dec 28, 2026 at 05:01:02PM +0800, Liu Yufei wrote:
> This series adds Devicetree bindings and a driver for the HiSilicon
> Hi3516CV610 I2C controller.
> 
> The controller implements a hardware timing command sequence engine with
> 64-byte TX/RX FIFOs, supporting standard (100 kHz) and fast (400 kHz)
> modes, single read/write transfers, and combined write-then-read transfers
> via repeated START.
> 
> Tested on a HiSilicon Hi3516CV610 DEMB board against an on-panel Hynitron
> CST3530 touch controller (address 0x58 on I2C1), covering single-byte
> read/write, combined write-then-read (50 bytes and 72 bytes across FIFO
> watermarks and full FIFO depth), and NACK/arbitration-lost error handling.
> 
> Public TRM: https://gitcode.com/HiSpark/Hi3516CV610

Where exactly? I went to above URL but see no TRM.

Best regards,
Krzysztof

