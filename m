Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234337;
	b=Bd5nlTJs/Pj4jZB//jqk1q7Y9FSmYPB9VJJHZTHO6dxKe/l2gPB7/QgTJn6Ou/3UC+Mn
	 d5YVdgyVSazWZ4SMV/D/WmbloCnMwSTaa77cIAK7lcnGhUpLj0aJmRsiV6et8vh9xwlV0
	 48S3+rrYLwsqbMuaj6Ixkn9fVppUgg+2IHtxxN4qsP9j2efIGclCX+broXwNliIAKScSR
	 IoPcHUs9KtI7oyZhfB0IUSJhmVSQIPjfttRq1SCmecKogrHjjAaFmflFPP8ZK0anMZ9Aw
	 XCWxnslz0rE3OC2Ln7/Fud2+pd6brsceugDDkU/LyWHS+NUIgyWGEtGvUyjZp4eO/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234337;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ds4/rlXArMunv+Rz0jJM8f4MJXxwjXZH+XVuBHlqYnA=;
	b=F5JSkIIpUCpuqv2Uo8qMNvMtUUv+dcigxiKKYoiGTSdV/D4UyNLPNl0TojSD9Qbkho9w
	 Pcwrm6PzxS3Z/+tGxFHzZ+BJzGi2gq8WnQYhK8JTkMGpCXI4xqd3WgsmllOdXPKQ236hu
	 cbOUrHO9pjZ8LEkdfypJpx/XT83mK//kXO9YTbqN1eHEXHjnxM0sRAJAjZdc1O0hwugPG
	 WNXKaCKUBhoob+adhbwlT5ywkzR1zo5mRp8Gzknr/iLatyc4rVI2WqCRpdaw5E0rBWJTu
	 Y+E86R81y5thaRsY88DolFfLN8XL3oX8+fMjX0c4sMgJdeBHzhAjddq7mmkCIeJcgbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0d0kFLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F05606A323;
	Fri, 25 Dec 2026 21:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0d0kFLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1C71F000E7;
	Fri, 25 Dec 2026 21:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234337;
	bh=ds4/rlXArMunv+Rz0jJM8f4MJXxwjXZH+XVuBHlqYnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e0d0kFLeZ8Je1DgbigWX36s5s5F2ogyKVDJtMGuQs6/RIo409rqXwIU2GRLd+g3JI
	 GSRAB3P05VAYaX/W4tWY4YPtcRN13A7ZnmeKAwuGr06rK6piEXwoefbuOBqWaqzWOK
	 419bRtJzyd2sK+tNvba+M2/TzLvQ+wKKuVtl/vR2RXsQJjGnk35ChULPm+PHKRnf2U
	 n1JkupEIvNSfETJ403PKoi01mIZeC/G48BLDVptONzLeNNBVbOpD8utXsiBVqX2X+u
	 586mRdva6cyPuM4cJzEVpCIGRdr7dhZwGZVMQnZEphnE8R7TGT0hPwK27xYPR5kcx3
	 PlbqojnVtCEtg==
Date: Fri, 25 Dec 2026 22:32:13 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Message-ID: <ay7gzOT9XeRRsyKb@zenone.zhora.eu>
References: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>

Hi Ankit,

On Thu, Dec 10, 2026 at 04:31:04PM +0530, Ankit Khushwaha wrote:
> Convert the Nokia CBUS GPIO controller bindings from legacy text
> format to modern dt-schema (YAML).
> 
> Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>

pushed to i2c/i2c-2.

Thanks,
Andi
