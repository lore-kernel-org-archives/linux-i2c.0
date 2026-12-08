Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769651;
	b=xQgFtQ4RVjFDJZW+N77Eyt7glxCD62cT4iDmvzYrHPU38daU/LvFRWYE7oIoQ50iXLhC
	 oS8prSDcsR6zrIAG++IHZKJiYOZOmZo1ZCpZdN2eU3xiZQw32LP6XkBbaes8Y5EXTT7gL
	 vc86nC8Xpi0tH1L/lrMwk6pIp/EdKZjkrSBVPGkGmYu2+DoyYCr3wne1dOlHKbm6LXNDG
	 uDVnFUr9ykYyn6Q9KUoLmwEk4GpXB0vIxTz/kQruTLXyB6x/RUwoqEX5EueXk4WaC2m/x
	 DSNpcmO3UW8jTcUCgGXPbf6l82aReenXJSpd+CJHPEhgK6FmYyVWNDBVIQjcIc5oihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
	b=0vgvvA+TAtq8ASAKHIRgutPWNdKkt0sBXv2DiiH7z6i7U7fVJ+VMm7ZidTxTluwjHhAp
	 BUopUET05Jc1vZn5R+CDp98YtvgGoDGEPjiu2igLFdG+M8CEYvUmWPxOvz6E6StacGLjD
	 LkwyEVoojiwldYlHkTglusA5FbtFXsV846Njz7wzTvzthg9Bu0JHl+r0ECNV1ULPY7yMY
	 JIaKvreGNkhvJx3XifyAGoB3beaHyd2lUE3abnSH9XaQ0ahXS2p1eCU2t9yXJ0tgp9xC8
	 KyRGrLiHd3tU1dRrs/fHSjxgc/vEqCcfsyXH/yoaROAeQerfc8uBrfqiquQ9Yv3l5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A70606A330
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 22:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A70606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3ab888421so7802e87.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 14:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796769649; x=1797374449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=dsGc3n4itGPZgCaQAvvTT2TC0ar23TFW5JmeL2m/QXdYLz6jNktvgGWAmsuo3UDkI+
         lcUzTyn60AzoxiS6CuQP/uX09Bb8a6DgM0cJKd8ufNBfobRUwpWTTEkfjUSZdQyMavVg
         tQMUcBWLMxb4vnKMBXqIsCVEA5OVgXQH5/EIxMBn0f7MrPgCXahIzito4wsdQVgDE8cH
         egrWBeHINjfGTjtAskUhlqcic2758mQvs+sZ3ilhmWWGa6u0/jHvs5tYJHQRdUfgNoYq
         +nWz7mrfUPupoTWiBIruY2IRTly8fxanIReTd1bdRRIpH26vKnoG/OkzYX4TJvqcQiEI
         wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769649; x=1797374449;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=SLIecqh+YHm0zZ+Glyl3xGqzICHAC8tXf97RfCNOqnT3WWZw+LeUW4ZRihjl4CWQsU
         DdWrstPic9DIF4tJ0RRtX9WP/gvBoTQoSKdUbLaXW8iyk5I97eutoQrLzVFrb2nTFzkI
         rx3KmH2qdMFtRotsfdHU6S65WG+yD6F9AOElQvh+yaTg4WdIF2f9CpjfT3f04bABAXkr
         63sIM6oNDK8xOagplUmuijb2gOK37F4B+gxSrnQZhH3OZasLzqpGW0xUm9NDPofP1GP+
         n9MXJU32Dgwweib1iGaZjeTErYq8vqfZPJGD1KDuS+jrErsH6b4HgpcpGg+vAjdGY6K1
         ijUA==
X-Forwarded-Encrypted: i=1; AL+hErEsVrc8VPY9M3cvdIXnlNJyMBtuPSc+msc1fEZHYyXhK6q5fT0x1jytMf7z2lmVe00YbJ7YOf6Vqps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmW/zihBxWTPfo97uETYkhHMZWjfAOb/eNtPLXMBrtK5gX4dpz
	9uAEZWhrPIVpDVl8xzcQ6lxz85XSK+/Xp+Z3cbNn4By7PBJwjGVKF03Pp0bVU0fhMaQ=
X-Gm-Gg: AZFdTZcPaov1j+H3SweENVsvnq8p/uSKU6MnvciXpWStIcY5Y1ze/suZqmqyRgyMHLf
	HFUMlxoYQFyjMnixwu4H1Z4B4piCErttuDFiWXgmOVRqks88D4TH4RllzEOTa44AksN2yTKKvL4
	jo5DmpQsb7Ktyg2kBCb/PsfXDEW/md9DvkLSTB7kFqgQzNMHq4QeKnmjpZ9vvShJWQfIKddv+Rh
	Q4wVkhOYqn6PXNgFu1TKJriih8YsGnepiqfd5+ZIlRU7MqBAYzfKlQ4e6srUqr8Ols/fzQ4Jepl
	rSrssNt5FogTrtm6FykbBy7P7xq+9xH7wfKR27bfXyURlfPfpC8zGfvp6dJCWdDeCvyNv6bEbzN
	jIABO1dMZeL6QhE/uFHqzIe7N9i9Pjk0XlNJ+ufxgHG6H3eSyQJ3Mzfoz9KEQZcbOCYzVEohCVF
	fIKK33DriTypX3hWxJiEA20xNyiEZkJvH8Q1DqBUwJ3CJeObFKlas+fNlzM73hYGIEipUAeUXHr
	tR8XqrX8FDwIis20DIoLZJl/FDfqvh/dpjY9XPXWULBhbIVOmUgWRYc0Z6/H2bcpKkXYb/jC9+a
	jDX3179/xwM1+/+T77hNnpNl3i0NtlowFQeHNB0oHrskKNoZ7d2BIFkdG7eXxPWGVqH17umhiBe
	Sb3+xNQ==
X-Received: by 2002:a05:6512:4505:b0:5c3:9e05:140 with SMTP id 2adb3069b0e04-5c3b4b7ac23mr181087e87.3.1796769648920;
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm858541fa.13.2026.12.08.14.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Message-ID: <6a06d5f8-1f70-4c20-b4f2-f48ef7d5ca99@linaro.org>
Date: Wed, 9 Dec 2026 00:40:41 +0200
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 15:18, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
