Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953977;
	b=F1ol87KxHPV9XBV+kpkvpkg7IQhfEUhAwIyyWazBzSTbhb/tBoGFv4sFzAc3ofEF5Aed
	 4lzhpHx5hjJ6RD3FHIpdLCBLEKfeEc2cCRyB9b/ik6Ycd3rT5kaNQRfHsU2eaWyoDwXrq
	 QHuoyf2kcnUEPFaC+wf2QebIVyYOuJEBQjg8aPdkqZ1cLJADl0uRnB8lHW0gdYyAo6tCN
	 VPZ5zt1bEjEZrec14m+WQd1v4M/LQXQw5EkKrB7hSTWz6RqDTFhxTTRgW1CERNOy468U5
	 jLbwo120NrdGcDVy9ccHDElFfgxAhewPeBYtf9VisQ5vndOvkID6vSLj+8WeQNfISfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953977;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=mGDT+UaZ1HzGFxKu7ZoYAVLux+o9p5PJk4/O1Z2VtwE=;
	b=FXASq1PxyiORWnz7B/nZuS472Ykv7L2RmpcFvOJTcNmABYoeiji/ZLIX8QWgT07b+pLV
	 SaLbwhm3AenXvv0RbyLi77ZLGGsyJTgdcv4TozDEQ3vhSS7DB006dGyQ8g/P4iOcp8N2F
	 3g5RcRVLrSYFED2fRw1uCSK0Me+VNPhvEGKvp66QzL2FNDckcuujHblaYMIfva7tO3xxm
	 UM6V/GMcAsd1bslX0iHk3YyrVeNM15JZdARPgrjI4qCg7W0BpwNfjPRPhLFXWQWetoRam
	 2aZ6sLfIoe8q5ZzqrL9MpNriYbIyie2c8JtD9gb26M14gF0vF/RusJIhNtIH1AeVZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC86IaGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C39606A31A;
	Tue, 22 Dec 2026 15:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC86IaGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61BE1F000DB;
	Tue, 22 Dec 2026 15:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953977;
	bh=mGDT+UaZ1HzGFxKu7ZoYAVLux+o9p5PJk4/O1Z2VtwE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=eC86IaGMcI5+mrJcEZaHSQwBFhVaIlK28QWTIyBuQCElkFlE61YglL1EeTUfbKy3W
	 uDgOvxdCVRyqreD6u00YymEqfuxhEkF7kqmU7zWprCepUcsHMaWpNC+VfGfzg2RLzc
	 WUsNF2YAPqcb/SIj8NkIZG1DlbWT6EpyAIoiLKFMckIIWnQNBeNh4wt6L+UmMpWvkc
	 3ILbX+BAMy7JbqCWlVA/d9TXuSH/vZ0z0xbQ70rNQHveGJiI7znBEOoyVGijtjqqrF
	 u++mRKV53UloTssBf3fFFUcQQPaqD7bq9RSeJ6YePfen2R13qx7rWggg40GlwMsaLn
	 qJG1z8+huFsLw==
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table
 properties
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-i2c@vger.kernel.org, phone-devel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
Date: Tue, 22 Dec 2026 16:39:34 +0100
Message-Id: <179795397462.221401.4069527757164235286.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> CCI support for opp tables were added in this commit:
> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock rate")
> 

Hm, so how was it even tested if DTS could not have any opp-table
reference?

> But wasn't documented. 

It is one sentence.

> Document it so we can use operating-points
> on cci.

Explain why do we want it briefly. We do not accept new bindings just
because someone sneaked in via driver subsystem without review.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
