Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717482;
	b=Bgs4s0wsriumgj/R3jECFUzcvfR8kmVnk+xZBLIp29B77wC1A/plOz5H/RBMJHy1ySve
	 O5Ha4HqZXMgjTxpX5Uq1Gg4tioAeDuS8eSYh6OnS667MbapIBOc+DU5sbhCgwKUxiaEYn
	 DKLJHICP9Y/J/5CUgH11OyeeEAmdB8EuvkZv7Q9P6NK2UlzlshfN3gAnOYYaJyhJzY1WF
	 ZANhPxT0rIsXgD4Wvste2xXR4whmDo2WlHoNkKbYbqPiaXZiru/3o3I2uTzq5KE7+0IsX
	 dzWZUbNQqfYdOoOg1blLB7AWvYL6UGbQe7hCRPN2JD7UthrA7P5cPg8/IZxG9Uzi8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=v7Wtq3sjRVn/1FylG10DJYjyGAqZca+7zvJw3JZbsYpGn3jB6dfHXxJWpv1ZvBurIY8t
	 SWaJ/LLPSN1Xo0U/gPwcVqT3ieOQItgwQ6CgqJiOSjWSUWPZeUxnl8zLSczqPsY+cd+yc
	 F78XKbFT1bouvoIsY3lgrCnw3sRGvM/q5zLnVikSsjAjG6lamGCCjJG6g0jveURJ5kKni
	 o5iggTeizjVJwzxT3NqJW8V1HdA19ghWWX6lHYzJq7wDylXNBdZL9tZpsnwbh1xZqzS1k
	 X77AGB3Jb4iwlD0ZWy7iIkgOzqExtALloqTgg0iF2BdydAN69tVIngYPGxLLhOouETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A91606A687
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A91606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff4679153so6859411f8f.2
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=SrQbu8ukCJn+PnuPCvS02aZ+DzRJ6opceQiHDNqutK63rtHFIGdYKVYF9zZxfrzMBD
         KQV8gVtSOfyUwGm3Qi4UTml2+nJJQEWwyp4u2ntKITKgvZ8xCNIuENHDwOpQK2Id8r6A
         JCh5i4lL8DceEkzlGcDRznfW4N0HRg3blH30MiOwe1Fa77WtR6v/cqsMqWUM/jTIWlBO
         9gNFehi348SpgFspZG4JhSNISPim7J6le8+Ez/YB+JdMymOOWhFzCRa7eK8x97aTtu/0
         Zekowr5iWXI+YzrQvTDIYPCahoNxr886MWxILLWfejkcSO4GsqHNmbxhRJ/joIhOada6
         mQvg==
X-Forwarded-Encrypted: i=1; AL+hErEve3ffooBL1eLDA39AWMwwBU62sNX7Ll2nvEEFSjLTmxc46BXxkXowDVGcvDazjT2k0+4OifE626E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKFj0A94hMZzJ4mtfeihfwgoWU26xMpXgDaEXgDjWW1JTW2ym
	8JChnLHrtdb1z6mhruQ4c8bqtdEfPDPgPaLm/ENK47+9BbTXGllAWPi1u7/IdGhhcIE=
X-Gm-Gg: AZFdTZfZTLcsUggYcRyt6/UoFC4XnHqzi0JL5dwg6vFV2qpTeAErsVrSHz+Rr9UyxdF
	biULbS8o+1x9/+lpFtE/TY/fByoBV6GfraRGnpiGvO0PBF/GEdgou4BFkBxjmwwDCxZealTzGJ2
	6l+uLwuG2nlWtDOrsG5eMe/cVpXhpiefI9r8cxUhJ6nlNrmC6zuVcMtwDTG0285vdqZjvYGUj4j
	WpxW7N0Oz/TltdCTOe1mTEcdMT4SSxwzlaXd/+qijZfO7vF6S3IABuFTynFOvaQWvEhYGxo87gM
	WEtwl1+Jm4n7Fx3tvit7pO6IzBc/EQKqI0wf0z+1u6f4wlMt6YN+hUYi/OyEPNwNZSPgvFhpTzW
	AzgPeqfwIQevzqI68kajBPWuKQcUaJF8UhqVRslunm+sv2uZAT83IVfkblCkY9o0d7FdHoKsMAy
	MaxLBPrQoMJ5pjLrcZWppf5hhvlhkgoEN6OzIstpV4SwAmuQLxzedyQ8EyrVbu5ZdcF2R5DxzS9
	PoVSNBASKNjNCgG/fdJ4OKcFvHOR71SOLuLyiYa3CqrkrbFwrc7unL9KC6la3n000wtPWyhRYk5
	yd2hZ6cYjMsdneTitLyJb8wpj7rhyBKtAvEFHP3hHoLb7cTyAiN2E7xP9YWi
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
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
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
