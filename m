Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243564;
	b=jBpxOf9H2hFvhUdVbNoieoIihbZIKmlNcBT21JAUD4HSjJJ3dsRbGkog1rLVyzAaBodB
	 kBzo1wFFmWcn8TOgGjWQPAHzZogxKVYxu1lJasb1moAX1/k2GbiJw2tezZcMnPLSg3UmS
	 40Wf05iGjMiChN+MwJ6fNsL2eTU76w8cr/hnUBigc4Ji6QTgq2o5uSvGQYCXq81epLb5D
	 68vmT2MqfZlYkDVmvKTc4Ah60tTv/wR4BT2nnhcoG4wEkhwYg2Rk8+H+mz+OL+oOUmqFV
	 WY/XiFwvdtjjt8GjbEPbTg7Jaw7DVmcYVCXKXFL0ggmaeNoC+Wjgkd3ntrGrdkhGlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243564;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X657adRbS0jQFy2hWz/M4RuYCOmi/96ejcIno2WqLkE=;
	b=cxLgmHL5Kls/NFY7tDVcQlWPM/g9bhEmW4Cm5v0Za89KhsnPcvb1t7Htcdvo01qnJnTO
	 L8k+5iYYdbd/vbspuB/F/UiX/njpgU+g8Z3FP/eTxJulG0CuwWqWmYeDHCB8ppbbxMSd+
	 W3jxjUQTGNzY8jmWkpIjhFxeyA+nVzvbpsGoZZK7MpCllVbB0HzVIRLaXp1aKuRdL7Kca
	 4I9xe8L5oc2a1AuvsWAECEcVfBCb+bCpzCyypM+zhbU61kg31UhiUrj7IsVb1gXuo3gFb
	 2RnbBSpBn+41uZ1fMPaDF/bt48+gzh6a8EEtGJVujP3woiOqr+POTQdJ8zIp70JM0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eQ/yvHre";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B1606A31A;
	Sat, 26 Dec 2026 00:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQ/yvHre
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CFB1F000DA;
	Sat, 26 Dec 2026 00:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798243563;
	bh=X657adRbS0jQFy2hWz/M4RuYCOmi/96ejcIno2WqLkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eQ/yvHre7qjsrX0UJ1L+NNQng+xGJt3HmbuWB/FSexuy9ok3+vxJ/PPs/Y3IR+KCv
	 /P1WIKpaBmk1ipwNRZLWmgY5QyLEGsaEjc40tyYPEva+/fhnP13RzBf+mR8hpPlmab
	 kJpvprbldMgSgUBiUigdbeyKIqgW1tlMUSUSJc5alHW1Bl8QPiPNW4qX20rout8/1P
	 K5E/Zu5lKQ1JvLt/Xs9NXV6JVHHATtF2DfwmdVtu8FrAly8Zqw9Gj81kG5D3qOPmC0
	 9stfucZGkTcATFEjR2cFKzZ7S739zf3dj2o3j6CG82pcizZR2GPdYSBYFxQhBKBNA4
	 YEb1BxYnpvHnQ==
Date: Sat, 26 Dec 2026 01:06:01 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Aniket Randive <aniket.randive@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>, Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, 
	naresh.maramaina@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v4 0/3] i2c: qcom-geni: Add I2C bus recovery support
Message-ID: <ay8ErYDfiDGTUWmI@zenone.zhora.eu>
References: <20261103-20260826_aniket_randive_oss_qualcomm_com-v4-0-59b3ce96dc4b@oss.qualcomm.com>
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
In-Reply-To: <20261103-20260826_aniket_randive_oss_qualcomm_com-v4-0-59b3ce96dc4b@oss.qualcomm.com>

Hi Aniket,

> Aniket Randive (3):
>       dmaengine: qcom: gpi: Add I2C bus recovery opcode support
>       i2c: qcom-geni: Add bus recovery support for FIFO mode
>       i2c: qcom-geni: Add bus recovery support for GPI DMA mode

I'm holding on these until Sashiko's and Frank's reviews are
addressed.

For patch 1 I need an ack from Vinod.

Thanks,
Andi
