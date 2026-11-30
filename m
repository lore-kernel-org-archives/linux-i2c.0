Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041794;
	b=sVjG5khnBSyAnv3iecPTxZTPBUq5VHNiGhXbsSimO+73OLqyWl+uPTi2FU2LYD1htCRX
	 50PBjj8rElTqbsymSfBY/zVrP/+L3iC522VfxzKf9CJyFLIx7XBN02bQhRgQ3UgXbLsDY
	 A18Q5EBMi6JqmVmGEfQv7H0e4sAX9my58blYWdB0ivPh3IbjiOiUIlMS34PjPZjtS6qJe
	 I2g/VqzJqXwmiHkL9k1EKjEJhK1v9JQa4vk1E29bymDg6BE8ePnNDefA/mnSKDlsjPN3d
	 6Tn2I9hJhR/Iu7+y/GB034Vb2zORmTCAU8u7td4xOU12W9/UPrIUlypcHQ5xdrXCasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oliJKVefER/I/cORA6faXmUO9AGeMwYE9/rtH69GEYg=;
	b=xs/yK19R6wZm/nLwNfSbDvN6cG0MG87UYQnxx6rRzhM/3R1KOsFDhnXWkKVRgRfO0Z6B
	 amQxv2FDYZgpauIlq0P99GInuIKIn5AylprNzZ/c7yxVRKbOAkVNT19B7jpr1OmZhU4B7
	 exbMYxvhJ3bajnBgrLReF5OE7DyLAoSZmEHnPxbf6JPexXLmTZsNVeJ4ji5R/sjZgT/Mx
	 +XK1tC8e8da6pk8FQVyaIAZFs1yWne1Z9jtFOPw1KVLhOtNUKfQgL50werqGPmyHRH3p2
	 TYeKxCLmIB+XlJk3f5vM8SQ2ZZ0TgeAahS0bQkhcPaTKozN3C3zuxBiB4/EwiyO+0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRs612y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CEF606A685;
	Mon, 30 Nov 2026 12:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRs612y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A8C1F00A16;
	Mon, 30 Nov 2026 12:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041793;
	bh=oliJKVefER/I/cORA6faXmUO9AGeMwYE9/rtH69GEYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cRs612y82piML585ggEKTKYFXxe8ZhgHV9VYDfi/oEjfFR6jlpX/qDLM4Vng+78h8
	 IkD5o350oYnGI0ARRBR39+8aQ4tQPgyvvKTvVT2lkNFbsIav7HCkAVnXlNYhDEv6/u
	 EIdoOGqFYmJYcEPv+8Rbiz8WWJh1jI+22TXl+t6sfiR3oSFViXs+FxJVPqk01uuFJm
	 pFKnKCAH/GcKYCAVOIEXL91gLFDcDqnLl0XD63It+DwB6Kt2sjrCOZRzOM1PT/b6p3
	 4H07AOgnb0krsCHW/qKvRql65qLWiX6MbqvtYSqnxyBzztZpsjBn91oMWCUGEjhMNv
	 DZWF9t18dFgRg==
Date: Mon, 30 Nov 2026 13:29:50 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Peter Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	Allan Nielsen <allan.nielsen@microchip.com>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, Steen Hegelund <steen.hegelund@microchip.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 0/6] lan966x pci device: Add support for SFPs, i2c
 part
Message-ID: <aw1r66KU4-Ei39MD@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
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
In-Reply-To: <20261118133927.366482-1-herve.codina@bootlin.com>

Hi Herve,

> Herve Codina (6):
>   media: rtl2832: Use I2C client device as mux device
>   i2c: core: Introduce i2c_get_adapter_physdev()
>   i2c: mux: Set adapter physical device
>   i2c: mux: Create missing devlink between mux and adapter physical
>     device
>   i2c: atr: Set adapter physical device
>   i2c: atr: Create missing devlink between ATR and adapter physical
>     device

The series looks good, just two notes:

 - I need an ack for patch 1 and I can take in i2c.
 - If patch 5 is redundant, I can just take the series as it is
   and just remove it.

Thanks,
Andi
