Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646664;
	b=KVsCWMyHbeAwJcfXz+ljh0kYEYhrXX0QU6glRpk4/sg/oWor6GnsjwaetEqp/S2dHYe7
	 6bdfcGBuPqRuDKCQNOVIRboNWTalKGArojj/u4249FTp/1hxUV7SEg/Z85eQ/WbT8myhF
	 vrq6axM/23O4x5bdX7U4qe0wUWPg/cj1Ixf+HMeA8boHO5ExuJqqA5V6jKLYr825LUEZm
	 5DcPtnX7TmMvhNg1BrRDf4WgBFfHkGyD+yg0y7blYUngSybysQiZ/9Sm0DNwpmWvIcvZG
	 VFoNFwmGG5ed7/gYqYc7jXjgK+br/UFcWrGb8ZjvF50kFgNnNGJrxi43n5pLzZEEKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
	b=oFVHowZpZD7h8CabkXPX+kcznXOPRmC0XY1WRpCMO9bIG+H+epfhoWjQvpiwAuJrKIys
	 fY/NWrxqcjzeep32UAyfaCMNSlIgm1iOZsvROlrYk2XKpg6st5dFRiH8t3f3hH0FQexbV
	 phuQ+i1mrX+HdPnF8efbbteXA9gEztDqIk90ZHH7XXvGpSo76rN3ujWbItfP6CPlfvKXJ
	 y5CS85QNE2kuYSczotjAGYvxUTuTeJnfFcB+BTMi2hhtuQ+pPBDW+voHZrlbaJ/JVzbNA
	 Y6rjxxdU8rqYOWJWkfG724PHH7tis7u0bvKLeuyk7ePTKuynqQPJ6+2cY0WtDNyj0sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A59606A686
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 12:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A59606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so68370e87.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 04:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796646662; x=1797251462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=fKdCpEKz5cgzWATDX5trlZeAAly7opdN83XXHwOEoMpZ5W00F5jwWnzx1nBv6elblI
         qpnyTqW+H/SBl3jRo7meAz9hnzFyJe8sCtUJNTinAHC2+3TuAxcrwPhszmxRD9MHZffP
         wloMEDu6zS7Qi5AoqGWeQG8pBhXfK31KM+WHbPJqQ30Y1JeiAQaF6LkD2d7hHCX6O2YS
         RIbr8Afy3Kg67gHI56VobIw1SOsUoxQNG/iQfUk5NXY/sRU2AlwV83znI/by8Qm98BCV
         le/Aw5LSXknScbUR8I+p1GqKhL3TjUe93ulYYI//i6MKuZoDpwyw3QJTO33xfbQHvL6+
         XJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646662; x=1797251462;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=NKyAr9BQBrq0bbLrMbyqhAqX6RupjWLj1hp/JtdzFtGeaMM0AOV4+G/8uPxKK/Fbpv
         iQ5UKRGk/ysnEuE6Uvjg/gCJjSsHtohl0Ar9CvHrQRXiWnZK3xnRDSi2IefRBTUQmflp
         naJv2autqe3F08oFYiOJmBZ4KrJoJ3ixSWiwGKZOSP9QcP71iv/GnNBzKOpE8/durUWa
         0c8Vi+28JyW7NJPAUF7P+dO3UDowq3Sthe6DFKoXyUSJR60KrweXhdGGFjHFLMwwMR98
         MQE9DenZBJPiddimiEr+9/dJ6Ps3CTdNmQHBvqrK0oaPK8WSNKC5uG/JaOzwXT3WTEII
         G5aw==
X-Forwarded-Encrypted: i=1; AL+hErHpDZO0o031wWfvocI2cVsTBS3c2qNKHdMl8FtgQmpcMyRhLDefklw68K0Q5wbMqovjMMUE03Gn0bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjOqigJWTt+y196QkjBifSQN6EVVDobIeGkssgyWLQoDAyIl2c
	ewt+ffuJ6mhrkULvyNKCiASiRH4g5mO+W6w2b+nQvonDmoJO6nI9He4Or9bF2lJTpXk=
X-Gm-Gg: AZFdTZe7YOhaGqX7x/+5eNoNGVOzvZnt3fOuSc6YovZCwJEQN/YlJaX9E79Q5IPaDvO
	XJmnEAVIeZtvULhdrOrdpY/sTe4WmfSn4SQ4jisslptMCw6/HMiluUf1xWRSCqaKT3hzbixZjmY
	UdMwneAZxwILqwdQHT9Dx3O2ueTizIAtjU8oAmUHNXaB8v6ATow+E+eg4xipo2iBUtNHSVzwA+4
	oGnnxlmQRINB8cUIDu5Dl7hdnQArv4no5Y2+y04uXFnCV1eaxoTOaCSP36g+w6xqsNpaeHYTWF7
	aTL61mYnCNq8Fe7qeAAs8naS0NrOIr49iIBssHXmJFzPb0nAiEYpJgBCKHd6tZhumKaBbqnKJvw
	RHSz4/xOYagChe3PVIViJyqkeUIu41iwAoF6VCJhhdYF5JgOcU7MEJyHRVpZV7auMuxO+WD6ZQa
	aVsjkbIMj5c5GOnpd9zizfzxoMZrMKjGf5X1XLpG+GREM/hvxCu7KfAida2y8nmfep81L9YyN/q
	KifaJ43+2oCuLPSJDRIAJb18WbvujRFDB7nvCGAEvmSY/QqEKIpPZMU6FjiRKyNaiZtn7tT7YUh
	EjWBOiAOORG5XgMF2TLu/j5vIKEijeVpk7l8LkzYNBDEbLECS9+m9CahRMWN6oB/mZLhxnNs5PU
	p5XFwAw==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1032905e87.6.1796646662023;
        Mon, 07 Dec 2026 04:31:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a58fa29fsm214792e87.29.2026.12.07.04.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <76185278-a5f4-4914-9717-1f0a2f6fc61a@linaro.org>
Date: Mon, 7 Dec 2026 14:31:00 +0200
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
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 09:50, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
> 
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
