Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890795;
	b=wpvDQ0M+h0tRddXvnwnmHFMEJ4kgND5HKoQ0e2v9GJAC71apTFZHcCfSgL1XACMH1Vpu
	 0rMr71mvLv4nMJiMKvpV4N6OBNvkr3cRReuvVfpmagosrwPeAAj9lYBHTlyuoHEDSbJdR
	 bHs2KgG9lkAmpC6bKUmB/BwmCpfiWAHhiC9I57+reAfq2VMFzXgs8M+T/TdZHwZuFt7U/
	 ivfVbKfy+DKM9KGw5gZsm6NocqjNGxl+OKnZSREVEtvEd6BVns9dElnrbmu7iAcRDGB/l
	 cscVefHwjCkgIJaNZun2033pfCUludWBNL0kZZq6jTUii8Ab8xbMURPHU3WWV3sIS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rzjhml49gT0buEa/xnLq0Wz6dFc8z3/bwqwWYYyvqLQ=;
	b=oHckbdJaTE/yl5kSjbrX/ewwMKWB6YMZyKpSg6JaK6nPWRy/EzrBJLADUKnccMIW3PHM
	 YBz+sx2Dakrr1B4EF9N/hjZssjbJCwkI+QxxNWujNQa6NmQgO36xo+knaNqyj0RYvNPW4
	 puQehr6u97DxNTBUnikEs8NZOv/5R+Q4tY0jEEIvt/Ups4xU4w190SJ2YlcKyqlZJNMLC
	 NQF2f/h4UjNSGPLekcb0UANDrlpQZtYWk8n3ybN8yxTay+vOv7BdbPj5NE/YnBWzsmLJf
	 MmEpvbMjIPTqZXaQro0Pplt6dTsbOoWuGxPtzcES+KblO2DzW3w9pxJ6Vb/+BpNexCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j765V9PA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2420B606A31A;
	Thu, 10 Dec 2026 08:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j765V9PA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E70A1F0092B;
	Thu, 10 Dec 2026 08:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890794;
	bh=Rzjhml49gT0buEa/xnLq0Wz6dFc8z3/bwqwWYYyvqLQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j765V9PAABgbRMLL0iELWv/DwIjgSN0UdZZf/7koFXW16/UaOjGjVffFWJCuHU+y4
	 s8PhTJh1i5ZTPCxePKoY6zm52Q8VC4cOfRcAXj851vtc31I80nT4S29N6+dx/+YXUx
	 eY5lMPLJ+TV0abVvghsBZ3JXDLvgJMSSXF4CjJ7xV8YKG59976yn1l6U0coTUEsc7B
	 PStBDepC3LJ+hzFvrqRvPVE3dpfp1TKlAgHEmiEw/+zMkHLpeFgeCmICf9RucfprCI
	 NB3JFOnl30oRNfp3V2jKXR87SnVEIIT8Qlkrp0WW5MBTBLNYbQqMhq1KXCtev7ihgY
	 i3IQ83/N3jcUQ==
Date: Thu, 10 Dec 2026 09:19:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add
 compatible for Seca SA8787P
Message-ID: <20261210-classic-aboriginal-sparrow-7fd1d6@quoll>
References: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:36:32AM +0530, Yadu M G wrote:
> Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

