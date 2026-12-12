Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034150;
	b=yV6iL4Is3lKYFlQNhZeHaYb2+Sz37TboS0kjFHik5YSMfVRzlh9utsinK8by1AS7NOhv
	 GnV8C4p1tHHHJE5OodEApWyMYKEQ6kiWORG8620MOFOD+qDMTVcWGnyFD3iqwEoZPDTOY
	 r+lgUJh0sv/EsRc7NiNhfCcJcmksfvV/+S1Mw+w8iGzVOotQEYbkic0fM26SR/qDeszSu
	 GIJ/4YqaA4Eh6D1Oi4VhyQF3/raEC7yTrB+3SKZoHmg81q5mgnvi+IZoT8N+/x/GkF6B0
	 FxJcySRoJMFUYLJM5O3DAlB1zDaX4HyrgyLquFwmhINr7VuqycvQP4+lcLXV65+GVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dCyAJeL/WKTC/b5b2YeCvkyVl7mRITdBLV4co0Y/YE0=;
	b=vTcCQbdETGFmAViVN1SeeaO06jUVV9TFC2GuefAgm9CB5XIDuGGvzIeR76j+YFWd+VU1
	 lRiHqsXPZ828EFBOy93WJ7fXHk2gZmutHFEk2/9wD5KfPVR54LfRgzUVS6enaBgw7VrVT
	 wTLEnAzCzIi+yOzsW7MPWokAFA00e28D6lHxmjm76EIUmcA0FD1BqF14+RXhCF6rodIRB
	 MPo2DrYu+8OSWlTnkpN8B1l9D9mcEOSvEnJTN55vqhfvxDo6GbyAr6FCs5bftK7/w5woa
	 19c6hR/txUL8d1ZKrvLz+VPTqgpyPKfTctJTPQK3a7BdM0xuMNVGcvd+RbiPcbjFbew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="anwRf/l/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1184C606A31A;
	Sat, 12 Dec 2026 00:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anwRf/l/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D191F00936;
	Sat, 12 Dec 2026 00:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034149;
	bh=dCyAJeL/WKTC/b5b2YeCvkyVl7mRITdBLV4co0Y/YE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=anwRf/l/oMPFPFsKDuWJKZg9kydgHFRMNgQ1wRsESmN3V5uN+UqkaUnTesWo+9OI3
	 fber29WlhrwLfyPgS9Wbwlpw2f5ClFd0rud8HJ+PxgoVdqzgWp9u5GAVJRiacA81Ip
	 b74Ma8rYKI0ZZijxbqEvH5P/xcw3WVZJGcX/oTG218sS/farOp3Zhm/bCeqiFfULv/
	 a9bmhZJqMqZLofa4mzip0C3LO74R23fpKLHy9c9/KWnEZrw5qMRu5DgM3QfmAK2aCL
	 GrRDQhLqtMzgZ4OCU55ecx0JdqBJQUNsl703gnAsxDg3beZXI92iVy+XVYqJ6Q+XES
	 OGwwfPInv04RQ==
Date: Sat, 12 Dec 2026 01:09:05 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 07/11] dt-bindings: i2c: mv64xxx: add Allwinner B288
Message-ID: <axyQiPfPj8tBwPPU@zenone.zhora.eu>
References: <20261012100816.331033-1-pmazzini@gmail.com>
 <20261012100816.331033-8-pmazzini@gmail.com>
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
In-Reply-To: <20261012100816.331033-8-pmazzini@gmail.com>

Hi Pablo,

On Mon, Oct 12, 2026 at 11:08:12AM +0100, Pablo Mazzini wrote:
> The B288 controller follows the existing Allwinner variant.
> 
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> Acked-by: Andi Shyti <andi.shyti@kernel.org>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

pushed to i2c/i2c.

What's happening with the rest of the patches?

Andi
