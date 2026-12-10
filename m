Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939613;
	b=h/C4YqZVqqxAHNmRl2N5LY6bnRGIFuViK22twEK/1QWLS1TCFgm5kFweJD3wOuw10/tZ
	 Ejv1KsiUZPG+tCI64O0duL7men9H3PGwYsJB+YnbZeevmhrB3fuHWgEz8N0dutIMHoCjt
	 KIonDimczelq9h1YqlvbNJRUJ9YKqHkC5BfxqD1iYTglRTlUJc2EvD6bAdQX5ug6DuRdf
	 jU8ZHSjSbHgMT4dakjB4A6Rq3+l83E1FmXq239l0fWOdtBV+vi/C/6rutaAm49LOeDcYu
	 kkfStYXJ6CbuR7XOTHTrKFjeBlceZ5bVmo/gcdW/jRXYZQN9uSQLtv34K6vorWDKcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939613;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MknZdkl+pbIJTKALlutcd0SJQo6Hd0Zsr9E7UghOmLs=;
	b=3JTy4KWs2s1YH0xk2enriyNwtXud4pRc9BObzp3RbD4jAL5l7Ybr/5SDO24RCeEXoves
	 mjXfsfTlmCwXuMAx7aKUEX3Xw8D1/f+ZR0e33F+hUYm2KL6jCRPtd5LCQVKVBMnYdeWjG
	 SHQ42EwflWxzFnAaLX7XS87Uf08WVnSg9fa30HtxZkw1/s63aIbKA9OS4/w9KFq4QN3bt
	 U48sOJo3m19G9I9Lcb+VgevvhBqFUuuP6CwB30EMxjlPGxsx6QWICtgHl/iYksrjGE61H
	 n5GYWrPrOv7pvJgq0/NTe82GiANQqYu10wcxzXVeNtt+yUxgMsIKxLUEQpc8aTYhIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFl5PluO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134F7606A31A;
	Thu, 10 Dec 2026 21:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFl5PluO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAAC1F0092B;
	Thu, 10 Dec 2026 21:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939612;
	bh=MknZdkl+pbIJTKALlutcd0SJQo6Hd0Zsr9E7UghOmLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fFl5PluOSqRLm2rbZcPU8b3zxJLcII4NtyyJC62FmJr8s3E9rdSMDd0fJYgtuuBOP
	 O7hFZcFF0KbHxuWifGCPuuZIg88LQzNYPcV/YAopkseLs1AqVJ+QAeDAp0YQdlsxuq
	 EGRuv3kg/Cn88p9V03JGGHHm++m6cXyRRYNQdDkbC3vUFY207PJUu3UC2sI2SOGQyP
	 dNJwyRJferBxmsXDo7bIAzrTWt1+aQNOTW42x0hxnH/1F73dWOUaeA7ILOCJnLSb4Q
	 /pOtexxh/PX1T2U04cOlMO1Bi2pGq+FtXNzTuX4H4hRVLF+4brRSyz16xVlZCw7gX8
	 irLPuzxcaajnw==
Date: Thu, 10 Dec 2026 22:53:30 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Suresh Vankadara <svankada@qti.qualcomm.com>, 
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-media@vger.kernel.org, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2
 PHY support
Message-ID: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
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
In-Reply-To: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>

Hi Nihal,

> Hangxiang Ma (2):
>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>       phy: qcom-mipi-csi2: Add Hawi support
> 
> Nihal Kumar Gupta (1):
>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles

I'm sorry for the very late reply. May I please ask you to rebase
this series on top of the latest i2c/i2c.

Thanks,
Andi
