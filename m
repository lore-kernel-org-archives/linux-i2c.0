Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828466;
	b=wXBtXDvx5zD8kiQPIlnz0SQleO3b9OPbF3+tvLHagmDCbMdW+09XHsT6SXFDfBbmPYcA
	 hM6Wnetqw8H5mH1DR/11/2VaC0RGugEJACKnpvwqTJTbCgc22UI9MkOOeujonF2OvwVPh
	 XHwgaBHN+8u+qoQqvLLJFbVXp6sKwybdWo2pp5hSMF4oISFa6eIUvSEPBslDb9CSKIqit
	 xKFfih+qmk0cii0WHIJp1b6sVDUxuVxGjx5c43Yf1sXUTm31FETG5JIuk933Vil1MgT4Z
	 XZFJ6qPl+UbT1bN1EEsQZ/66T1uJZswobl9HfHjvviX5eyubwRgXrSnX9VQYDoWhI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
	b=l/aaRoxA2aHtPhedzpd82OeBd00UfosXuPmyyyq8UuG5FHyVes0SEvuYVZehqY2dQSTf
	 2/FA0lT+buEUwORus5ZUcO6J9D0xvX1fM1dDkuPfR2uVbxbvJDowIELmKXAnAaBN0vj0K
	 3ir3Uc2NEMOSPwlFqbjZCl9m/GoUmpJMDNMX4Z3q8arlfKUrk9W7/Ucw5IcFvqGUSQDbF
	 Q18hW3+5V6jyfoZw/5WzGF8xhYjRdhSLBnrI7PwKNBkqH1tvBV4Gchs4HA3xKvjYtQEsL
	 t0zW8ynYEzY5BsCQljx66sZORkLUrV5c5gqOkXNxZtU1j811wWdSSbgeN3h5ZZVxX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI0CdW00;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAB606A334
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 15:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DAB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI0CdW00
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edvvg1658565
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 15:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=; b=C5i8LTqWRwWbrSrI
	3Jtkbqw74iF+cGXrCNt+ht9lhWT/mchegMWcf2lhd2g7dajAcOvrtxSgrE/eQQ/P
	B9gEqn0DlcTcrL2ghrVbVHYaeVA0HQw/V86lqxeu7dC6Ps8LplelzsaE7h3E125W
	POQNaGVKY6g0+Bkza6MXWT5OdyKXMVpmgygLX6xlJ+AM0amqOkmNUCKAxZbqu822
	fEoQz/Yb0B/9zWFBFUJEozqqkz4efvPiK6swR/iEvoToWqEMU4haAgk9j4e58VCW
	aUb/IJuU3XUEIWP07IoSqumPuJNJY4sWXK3cigtCL9BJrano7pgxjGuWx1qVG2LC
	VpA10w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv834d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 15:01:03 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f046eaec83so35753e0c.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 07:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828462; x=1797433262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=TI0CdW00sHHO77bNyOV1qPT8uCV6wVWo1kMvc5LzcfglMmaAtk+B1FmRiu5iQKpVhc
         mcGFgm4Lnr75GquEX5JIv9oxcNd1du7X3Yp4bLzlB19Jst1oVXjg6BcroSeFLIuENy3V
         1Gt4wAHVzRhqq0Pci0AeALqu9/+bkZRHr1p833/vLTcntX6p8vRKnnX1i5lxvFyLqZtO
         VkQ6uEMIFXI1fu2h0XcFuroLXHgr8kMZoLJzdh41eqGILgZ4KXgQbsS5vOXuzNwa/C5o
         t5njem9CBuPj80F6hKzsCbSjfuGcejM82dvW6b9UmGzJjWYJfPeENSFGMBJMZWXlA8sL
         6XIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828462; x=1797433262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=Oo8rlDooirl5iFQzmuxs6fPwhTh0yZMg5cNUqVayTDYHUfokmy6euO2aQ7ELGj0Dgx
         OWA/SNZhZp5LW2YnYySFVyYImT1Y13tH4v7neTsefohMLAuorpJlq7MKhb6OxM6zge/l
         YiCYoVruhOvgPc+jHujg0PalTad+XRxolQtJtBM5pKAo5Mezz1aZ97c6odu2vWc8hCjk
         whhrcefHXJTqApi+up4yCrzJcAATUCvDcZM7oFSwH2O1IewWrh69HUQoqr/OmAk+8XKp
         NucrP8kcOyfUcVFD9zyFOCvZflbV3BAbdhPYwvVD8cBbOxJQkXGZRAUK4/YVknW2duF+
         KjJw==
X-Gm-Message-State: AB4q+uE6M5e1/d7ZRYvBXNfSC7VDxNFcQBblrepY/I38ei/vTW4ipQ6e
	QF5rtNCCzgel/AWQVKVLrghaEOajm1IWVWgIJUF0yqv2XiOgCjAZhLe7aAMwG3FfdldhzzVSXcD
	Pkuuh5h0gMMkSWtXVJKE8IbqALejUyhcMeEVgb34VbvpnZ7o5pznLxbnIGekb8fc=
X-Gm-Gg: AZFdTZcg7+amJuPsRJbE6kkvjhUndxygVlE1ib/PnYNfp/WtpNen2kJ6d27hoxI7sfo
	jBNxUzvCX7aTm4gPEbx8KxhjISY1GX1/BZu/HUJlxsTt2bO6+Vcpo/T1fXKNa81gxZS2dBi9b1U
	iS+LaX4PCYclJYn4GjgZvAGdGu06YbKbmHghkEUnopdTdylsRSiIEdM/n5OTWSgZLALV5oszTIR
	9lVNWAYolhD74f9rXkR1AIDB9+T+TgERtnmeMh7OTUQou5Q8qmD0LDqxcqLQobkCphAsEwnI/lY
	jt3PDrUPqmZMk4M5vCrnl5OE7gisjrrSEa4rD4AqUUJXbVMCnyiHl/ki4kRfi7EQIrm6gc3UnlI
	JWwfvE7rUqSsIv0LdwaznxU+95Rpyz3hw3g590UHf+tlAJ+eIRaX0XUXNAHYimCfqgeZwJg==
X-Received: by 2002:a05:6122:35ca:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f05668378cmr819246e0c.4.1796828462265;
        Wed, 09 Dec 2026 07:01:02 -0800 (PST)
X-Received: by 2002:a05:6122:35ca:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f05668378cmr818988e0c.4.1796828459855;
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10ad5sm86962066b.51.2026.12.09.07.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Message-ID: <6af1fb8f-af45-49d9-b136-4e4d76fcc9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:00:56 +0100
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
Subject: Re: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
 <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX54FxFnf80dhD
 JQXqgpIn1ZdntXxbaoxzFzk5+X1v/zzMclN5AQtN0z8KQu/ONDW3tpV//ah3TOfwbCOryTIgyBM
 2au/8FuE5IN80ixA+yeP/kvSHFYhs7A=
X-Proofpoint-ORIG-GUID: KDDuPq4GAxHqMD02DxUxVblRrPbzmWEU
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196d2f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8OAt1NAXr28wZ5iNr0kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: KDDuPq4GAxHqMD02DxUxVblRrPbzmWEU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzpXed8CdUh10
 FeXwfOcZvX2pXOlq/YcI/R960EWIvgpdBlBDeoR8uGGdz/y7apuQWd/ehkChlrZSf2pEDPQA+rn
 tzFpaT7n81nIyNMklddRbsp78zFAuB2zGAOuDFr3dGEucofzYBQDGPD6sS7/b7V/Fh8tKCAugOT
 Vy7RNBys+hl2BWL2mC2tVizJWBWPdaoQydBYKrdQ6blfb9rFpUIcE6nFHndmEUovjsuzmrReVTL
 B8LSIT5JnZPdm15Es1cZoIPWbZ+QbgpNp/lYxmmlOLgrPU3L3blLyZ7KgHh64ONfAqUVxEoSYNl
 OYFuyZq0fZvlSfwbFIPxTXrUE/VFeE6AHLxU6jE1sHxdFwNk3nyuDjsRTas7JNOAUCRS8KHkYhR
 zLcekMo7TaiwugU291xNlCKyYoxM4ZXDAupoLJfik4gM6ADyKHp1jZruZULn+Eu4jGF8g5PpkkE
 VWmT/YjZFhmO0bPqazg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 12/9/26 3:53 PM, Loic Poulain wrote:
> Once devm_request_irq() has succeeded, cci_isr() can run until devres
> releases the interrupt, which only happens after cci_probe() has
> returned. The error unwind disables the CCI clocks before that, so an
> interrupt landing in that window makes the handler access unclocked
> registers.
> 
> Release the interrupt in the unwind, before the clocks are disabled.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
