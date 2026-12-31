Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717406;
	b=KlkuyOT+2WenyYO9DUjSDkw2rzIEZrliwHLwlidC1MecbT8Mlbgqw9VLKUY5fhnsazw/
	 uCJcGGTXEJG2zKTD35kUyXD/Dgu3464QtvVkLHskxRB/0TBkFDoJIngcjLA3A/Qb1WeWZ
	 OjFeCv0ksaPRZCh9KD097SxNs9EEmu49D5pbh+ew07+vKj3ycFF6aKSbff+08ydSqO63Q
	 OAiZnD3CO6gBNOHHTq4FM3jkK3Foo76VKY/uRHf4leJKOsOAX7NafidLHoOEp+D3wauTt
	 G75ZlSWRP7uSSvQYnQpi+vdA6t/usOoo4ILXtl4PFT8jRhlFMTeSDypHFlPJ+Q4e2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=aN5isFxShSDAsynI6TYCmNNzw49vG+vrNS2XH1a6MBgTPihPICURyw3ArVvNMiXdd3fY
	 49imfroQF7f5wyCWKfNnJ+rbEycLo9DJxmo8JnxyXge0ZA5yb3rmTM7LH36V7tYzCV7s/
	 qWgDy3EoWO9kCkcJmloyy+gT2M7Wn2v98079BSIywzCC1GL/yk4ovBDhJ+uA1HKPW50Os
	 EMsX5ud4rDKCvVvsJb0MRFDy0p2XNjuLwomB6bsgTVHN2bMuA5fpNOYNni9Q71yBokeYa
	 RPM4lCMSBlQFNSwRAIbtz6Ly+iuDGJuJWCR2an7+ijvcU42gCMD7zMsi2SgztnTXFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80870606A691
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80870606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so52129285e9.3
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=vjp3aAFHbR+jlzJbNXpv73RXjmytYM2Kg0gsXjXvEvVgTBhEFCyPe8lLA1umDNLc3K
         N4lghx/kpAnHYzEWXyvZty8t6y1+6x7kOwQBVz8ADp7mlcC/10dWsei770mRkug4YIlY
         rHQZn+dww01CSVol2TMSxc5i4qmyy1DEnsQbnsJCrj1xguGNYcLrBtmlYSP/BsAXp8rk
         PITgCVkTe17JRqw6y94WE/idXQCUwUjK3VVxxhwN/dV0P4KdyUyOgvL6C+jBs+t57N0N
         Npif565UJbITYyAyLxVovPjt3fTgd2KY6uZiHdmsu+kaUjZOi5psVK7lf5Kwg5G7w8yl
         nTgA==
X-Forwarded-Encrypted: i=1; AL+hErENB3Epl2SM3iJt841C+tiP8OA2HkrPME7PUMQB3EVKH23JKRejvHwfsRN3+uJJxnuusVPNlC1+JEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/lrW4WZ4V3+pb3DoWif4jHXb1kPpM8TIGQCPt4KS/Q1mPsQ9O
	j1akfJQkrove4xEffyDekD57LDL2loyDgcJFgblilB7urU8kUGkUj7Dq/Nn9BT1QKzM=
X-Gm-Gg: AZFdTZc1o/kpu7PYB1pvYlU7mpW0Yuf5domq7H7XLr9FQPKKi4YL6JDhy2eDQuZmZ0r
	uJvtjsnsufX1nzu2MBwXouKsWRIdkARyVm5kZtERtEjyZ87OceHore8nz5yQIIwi4CZgsb055XA
	/Ir9SaC7dB4CXfTw9MZRwc4XXuJH8poBSVX6g/SBzBGPmS7xTkd/Dtw5p1LfB1QJLonIpKW5LxR
	W3hAP4cKQ0s2ULXEQ1opxNwEVNwxrP0ucISimKpOiSm0E1KH4gJ+z6qFpSS/+D5OTynkLlx8GqB
	t3FYDkUrhPmkAnOh8eJPUpgEtn/GNFbDvc9rJo6raE2QbXEDXwbMf//fV23m5Z1/gYvFl7zsbI9
	iJNoWr/xjSGKEDVbw2b1pxgzKNJiBulvpkkTjysCZ2QSsftJfyNvU3R88oOl388j4mo1mPInB8i
	3Lo+yCuUypttiIxirKkQR+wAKozArWEhphc3d4vXWw5X191JHtyF2j+4tZB7daxUqw4VxseoWVU
	q8DSkzYqRWz3hJVQoGdQxn4xTBcGKAlaNmESzKTP9AxCbeHdbHxytbm6pQAJV5fOdsFSe/su5j1
	RMWDbVkEQ77rmcus/n7slpzaf9I/p93Cq4st1Cs7Tsmwu2Stkyp22332Nliq
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
