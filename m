Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410580;
	b=2c2GdB27qzjP2PNT2zIfPo7GaDLMONIuvrTAPyPcAg3t4GbQtw1eODksJyXc2h6MMU+H
	 q9Fb+I2RE/SNXBi4fCUE/ibwL/o/qrrAq0nptTNqgnw9YeW9WsTeuZM8kt6UYFDqoJi5c
	 u3xE6jXsXElNwDQ2O16E2d0NwxUqVzFX/HGEdNCX1HKBTEEALjw2rQbX6DBHCK54HLIZq
	 Hr27elAhu+96eAkXHGnYTGe+e5Ts39VJdZMAGDPPLyQJwVJ3RVseWwl0TkHzryVqn1BBP
	 oV1hup/JFKI3JRxeBLcBD1YpEFSrxZ8rApL1Sb0B5Ko6r6PtlVNCWDHwD5YBBz/1JqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l9EdguJG+lfdv0adaclqcbd9Hkt2q3yB3UETQph+JA4=;
	b=ClxmGOukNdBgLXTQO5AuldiZZptoVXDlrMGpb1yS0YZWbC2zDs3PRGP8M1tX7dtF5V6n
	 V2n+zFSadzDBukXgq1sCM7j+LageLOkBUnyKX9w4PrwLlzzhio0GTKt1PokmDHJozSnNJ
	 g8e1704cp2/daer8Shk5GePzE/strvC+pugEn6agPQPXTUl8pzT1NK+zh+88gm1nKaUIJ
	 wCqgGoThESP8Cg0p4Uywxn6IP4mnALpSz4+uMNCqx0cGQJs8vJ5B8nkRwfkgGpy4syDU8
	 BJNI3COvixkytdDl9oO5uhpUagyLuinqix1/mJb/89+yJECr3Zw0aO/pbdmCF4Soqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmGYT6C3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC94606A32D;
	Sun, 27 Dec 2026 22:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmGYT6C3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4111B1F000D9;
	Sun, 27 Dec 2026 22:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410580;
	bh=l9EdguJG+lfdv0adaclqcbd9Hkt2q3yB3UETQph+JA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JmGYT6C3/NTwYvS9sqhphDclpsfu4OnYALw8de30T/CnFhB+tXJze4dQi7gMATDG1
	 Qj6617VuFn5NmdFgiWTEOkwsgKuCZNMpJzc1TxZvW4lQkJoBRvqT9ITWyTUD7qhArf
	 QFE1ZeshDUmYc9/y/U22oxi4V44JK5RCG9AtOvne1fTBrTyHocR6d+LSW7XLuLwPYt
	 C3KLzVFlEP1T1mGTfHe37rCmqddEPDq1qI59pZSkEleqKaHNmmVPVOSYen40KCXJID
	 bVxT2mzA7uW6ZapP2iNqIELuPwuXRCTk8nPsZ9ftNUiITvymD/g6Ybnd5XJndlBUoK
	 kWvo4mwsbbyTw==
Date: Sun, 27 Dec 2026 23:29:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Cc: viken.dadhaniya@oss.qualcomm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, andersson@kernel.org, 
	konradybcio@kernel.org, dmitry.baryshkov@oss.qualcomm.com, linmq006@gmail.com, 
	zhengxingda@iscas.ac.cn, kees@kernel.org, agross@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, krzysztof.kozlowski@oss.qualcomm.com, 
	bartosz.golaszewski@oss.qualcomm.com, bjorn.andersson@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com, 
	brgl@kernel.org
Subject: Re: [PATCH v9 0/4] Enable multi-owner I2C support for QCOM GENI
 controllers
Message-ID: <azGKBaMfDbQGerYI@zenone.zhora.eu>
References: <20260813140047.1006478-1-mukesh.savaliya@oss.qualcomm.com>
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
In-Reply-To: <20260813140047.1006478-1-mukesh.savaliya@oss.qualcomm.com>

Hi Mukesh,

> Mukesh Kumar Savaliya (4):
>   dt-bindings: i2c: qcom,i2c-geni: Document multi-owner controller
>     support
>   dmaengine: qcom: gpi: Add lock/unlock TREs for multi-owner I2C
>     transfers
>   soc: qcom: geni-se: Keep pinctrl active for multi-owner controllers
>   i2c: qcom-geni: Support multi-owner controllers in GPI mode

What happened to this series? I see that it has gone through
several rounds of review. How are you planning to get it merged?

Also, some of Sashiko's comments look valid to me. Have you had a
chance to look at them?

Andi
