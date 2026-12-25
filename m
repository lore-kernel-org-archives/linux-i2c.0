Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235022;
	b=HRkxMRTduTxh8x/sVT6pMipCByG1YQQzhwKajXVAtI8ZsZBArvbS53Mg1M9/I3hCChV7
	 mWYleOMQzTwMcJfNmfBoNvuy0qby3p2yIcsLeC0xbANhsAdcf4YzPlIhB50C5753AxLvq
	 fZ8SKwI/CyF+JOp2nq33PNQMH6NqfJbfA49Vv4SPObcriD39WfV3BGHt4VvPNIMP/kSfZ
	 mEign9KvwU6RhN/1+/+qZa2EDEv5k0/PTaFcVri4pFuoycSIImEfbkgSpAN2SEF2nId1f
	 s4cDqjRdnE0t8QSw7+uzKY73BUhyYTZchJXGd0zPDNyRevNxRgnPnonrjItocahFOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235022;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SCjGU0m5cEV/XnPFFE1UPVbBvKT4eEcOrWJCjXyl84k=;
	b=CDbJVboweCGEbdvXaDYj2q3LW8mNBPbx95fzsPTZbZ3rb02kmTr+Xc4AKjq7uXiBjnaO
	 UUWh20RIrD8maBiy1qrV05iMtaByko8q2Tt93FZVxgqHkvhM7XmCYKxaIRzGZwEB5dA5u
	 DHa5MeGphq21dLmT/+rD4IEyGAdWw1bTjEuIsBsBCDSKg1q5f5wUtoO8lgtV1mwNTw4Ej
	 M6xtlRNVL/77VnVr2a36WLOsJqYEhKFG+GGKuYpke5EYKcr79JGxOUznMf3Co3itsqO/i
	 /INcEfmdBBHeROjwky8LW+7NrF/X0tzf9IcWCrDTZaeUaF4IAqP3IDH/0bE9WyZv8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrUQAan3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E37606A33C;
	Fri, 25 Dec 2026 21:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrUQAan3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC0D1F000D9;
	Fri, 25 Dec 2026 21:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798235022;
	bh=SCjGU0m5cEV/XnPFFE1UPVbBvKT4eEcOrWJCjXyl84k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QrUQAan3splvW9AEMAjgOU2+uQO/iSSaue4w24Agen1/sIO+SUYh/aXmJwGNcs7ac
	 N7SxEZPtAU9jEnIFhmde+s1q1MS30uNIVZe+rbyOiuR6YNpAmQ6WedTPXC24KZEA8b
	 BBe4jXxBYUaq51rx9pJahgCtQyXveRrWHAudKgzFqVftIv8wT+iF1KvxAOfpWcueD+
	 Ielx1ceQYWNQOCbnYbmeF4AhjrD5MqzuIRR8DNfL1l+zIV+J3OIj+DdFiz6VyL73/f
	 wC0Sy0NDIKf1e7z4OB4aXg2cCQhezLsyCSClA7jpuJMLFOylZJUkhALckxP8DWSe8k
	 TQnsty1cGFpLg==
Date: Fri, 25 Dec 2026 22:43:37 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
Message-ID: <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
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
In-Reply-To: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>

Hi Viken,

> Viken Dadhaniya (2):
>       dt-bindings: i2c: Add Qualcomm I2C target controller
>       i2c: qcom-target: Add driver for Qualcomm I2C target controller

can you please check Sashiko's comments? They make sense to me.

Thanks,
Andi
