Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=f6IhyUjpgCWN+9UJwyx6BvqjTVwQEuo33rtsFrMuVQjaERPRIk8vb85mWjzMh4im7a7R
	 pN4eGjANVv1275JUUgQauL+mtWTBehN04ZccWlN7SLqqQrhZMDTZ5lCpZPyTb+bOsLDCd
	 VcC27ZCODtM/mmsKf5TilrXub8WWh0xGNka2Dr71zcRluk4VvjckSe5LYs3IXbJhZt21i
	 dcPQGF10pUDfmRD0lczoxiPXljGVtTStck56wORPe45u/L1sXwuklEN+b0I67AQ9OoUsN
	 lxiYh29xxLnFoIHxnj8X0W5yXl41b+5bGPvGF12iB89h4kpUbtBKgVjaVJa5c2VBRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=tPppADZ9+svZDnYM3CJitN0Mo8UCRpno1jiPz6gjlVUXGdipG0YbBdjPrcRjlwOxF/LR
	 snbXemlMcAKYxGl3TcY7fWyX8LAOqxY+sLspZnxUa88TQs6rx3hUycp3rHnmJDHOjMXu/
	 zFMUp8MnFNbm5kKLSfnk/TLaZY4O0oUtsL20+obLtO2h2DPIEvh2NPM2Q+J8ggj/M4+2j
	 zVyiiytX3QBVBuGQYYhyh3WTwGcDy18yROJdBNFFWIuItJNOn+8J4Qoa6L6wAKK/Rj5NK
	 c/hFWVnpe+VCVOPfGgmB44BR/6R5R5z9y0ZiS3aVoU010HVG92Oq8PTwJicaOuUwhwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03512606A688
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03512606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4975930f8f.1
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=gLXhj+bfCI8S4kTOvAyh2dXBNg6bT7d/xXE9+te0b+xeZ+rbwSOLCiAdDRkcOJpcc9
         zNaWAzzmyVv0LKW/zKDTEDHz0VS1Ai0AfwzJms0wG01cm9DHDuYrMliaWCx5tM88OMd6
         NbU/j8ABqp2Htle6juKUd3rLLqqwJEwgcWv+SGttp76bi1iGXgUcetyP/1QX70LePT8c
         oEXl0PXRxnaTreQD0V+/nxcZZJi4ixojKkw8USjjmApMrRt/wfoS+PSRdkG971mW+Bny
         t6PeOPE3f00OAlQljxKRqH8VQu7BPk16UQxtTLDVhiHqJYwaKnqT0YaOhtIUcl+jTQN2
         CJqA==
X-Forwarded-Encrypted: i=1; AL+hErGa9Q0a14dSVdemY96bNq91gJ85IUfqeY/uBK0z2lI3WO6H5CtPQoJcz56cHcJi5mTT0d3B1CrkQTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZizzDfXA6q+nRV5F0cF/JP/2JJDWcnj7MuwxB0B76bon8TL4O
	SW1ly0R3cw0c8lI6x3y3kLw2wPf6jZWNF38G+Wo/L9Hgr9NRnfh59lQ/D2psL7gys30=
X-Gm-Gg: AZFdTZdVc0qubqZxKHW5aQqrXL/IoRmb0+twkG/jqCbBhtjOeRd3yqIPPqo7z9fpD2f
	nbN2DeuetC1GlhvK7nxD+FCINZXS4kfG4vMsKFFN2FiPIhzAE9LPsBkX3TT6XLEa7v6aW4g2Zoj
	GZizLZYCgrbgWJucr+lHujFBWpnx4EdEiKV9EONfPJLr6w6IWW99E5g7td3vUZ4THl88upCzcfj
	jwJ/s5Lrx2EwxqrL0WvKXJotW7iJEOXy4idjPKbNzDC/1JJJa2iAVoD6Mt1PX475C9eMhyxxk5P
	De+DSs0qDA0rpYk+oGtpdFl9KOaVAe43G+qZ1yjR/nxW5Y2o4GvtbHVHFuC+gusNTphzaI1+T7S
	+oBsAHx+eEeolZHEC8b000D9TnrbTj86JrZN0RwI1QERuAQ4raDTZ1VcQbacr2Bj0ccttRslOi6
	uJnNT4Juuk+hgA9FRc9yo5JyMxabBYKJCkvB7Jy99h6sXiizkMrRN/AGPzpJoY6TdLX/d8HZzC9
	u2uNIb3KbgyQ7ZltW67723RHxCjBr43My44Na/mgbhBFHYqImJX/nEAEon25JIzGgx3x936vdKU
	8Y5LskQzYj3WNmpBatiIG4eA6S5D9wVo5SQNm7mFNScuk2LjOxrbeEy6SzNg
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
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
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
