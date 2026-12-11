Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998690;
	b=ehYdwM5F4fGsGfyHvSc59Po6vWKTTyIBKyurlrtszTdDgvfNKI0Gsw1UlTcaEdPoXwqe
	 Au80zVudGm0hwZsW0yS2/Kvbddlgk3PPpuu46weSs7rip0bR7DUI5tQMZXBlKaglgrzHh
	 yL/8vcVzlIA7pI4vJaG6HmSTpnRJiteShiA8+4CWehj3QhH5DHIIrokJtVPL563f/31fB
	 7bEv1tew8i4mG9Wr3FKRDL+UxeOd6TywGc+d+sy1AS90vFH6Vmiwgqsv9hiyzckBSne86
	 bX/16519tSKxUjGGAYHx0wATWGai3HKIyOnw23LXXr0SoEJXr3w2CGTvxAbF4qfKs0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
	b=b7F144AwZaG/YWAQz02rdUJavgUMNxe6NLiklo87St5wo7cHCJGPbmvqNH0QeW4CFU7u
	 z/JjZApbCN/vtCFtbyoP//aYd+/FroxJQg1V8eD6/o2bi4CDxhfwecnUQ93sx/zcXQ2Ao
	 VSwD5TNFx60hDtXM0tVS/XZJwvJO9nf0Fi7pK9OhwKQYrGz4VFca2VmONBUf1X2eCmQKj
	 U9nRWs2CFzkeRI5fI9SD8PQjGqZCMaZTNt90YVIv4ZeUS3DbEr/BPU7OQBZAEFlx0gblb
	 my/3HAUBdY8PwPeghqLKkgiZ2W7//ssgV68ZhNZvoNy47STUS1bquHsHViQ+WUar0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB6C606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB6C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSH92956589
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=; b=ZFbH4THu3sM/8+Hc
	qnw7ANFUPDSz1f69ISDXn2I/PHEbTY7ALCVPZ3/4DrH0CxnWpSZu4ixYuI5Q2Jg+
	DLHr+2LnxealF1Q57uV/GbGzptm0dMBct9CtvansSwOIRMVPALCAcCtQnOW2iWvU
	AxOzBqOaSDkDsUawKj83pLxDVZIsuMcfdt09+zbd0JS620wlkF+WVttHm/kBf6/z
	ONfx1KkufE13geWkyewDG6xJyaV33c4oI0IN9agsSGcgFXM0T38MM1fqbPc6dkeA
	2YWBuJCy++Msl8hzwI1u0e0rFoWeDRW1qeCXBZfYSzHEUoqqYvxWdriv++jE5+W4
	qblUIw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw39e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so28049137.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998688; x=1797603488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=ioog2tCdENr+k0gGCAcxCPfLDhN1pspYaZ9N7wm67xNVF0PS8ZVi6ebPzSuoneJQfC
         i4XHd05cInmhLJxAfOJVZc75VWxKAhkEAC4Ndp25+prKnMLa2dd/jl39qe5PJE5VtiGc
         Hs4zRrEYVX1s72yzfnfB9YXzMsDLi8ssp9EJLi4R0LW3PxrqOu3nn0gtGOIZLHXWPwkR
         9L05YiY2KjNrbghwkNY0U9zz/i0G0auz/JAN5FsDBkz1OATkNVJji/kS3AhylPsbdtul
         7ZqgnuFOku9ql5rNrS5Jj5MxADctg4I9J4MEgH97knJtwA+IUJIXM88vjYXr3uDfp0rY
         2c0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998688; x=1797603488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=aNTBxv9IZG4AHh+R3ZQyDBYUOWqJJFHF77AG9tAOHZDLB1TLjFYPNh/VFlJ1hrZZGb
         mw6n010/qQDvusTZY8KJ7h4kKdG2XClMB8W34QmvZTkJxQ4PaKXS/7FJyFapHFIHyGO3
         9iLBpKFAvot8kkDxfGVRq9e+mzwlWEqSs5wDwdtCDx8naeqLkkUC3yc2G6zmSgwLUzGy
         T4+AUf6qAtvpwQEM72wbKOVLWClG+q+UJheqyATP6hYOvd/F68cm3HHEFtLcAUa9KdiT
         vW1v4idRXkS9/WXwpT8MmnfLQrgwXSKeCI5Hva9XjH02NIGYkcsP1N+K7HBfrPolI16h
         FkWQ==
X-Forwarded-Encrypted: i=1; AL+hErFk1OqYOwmXAI5UWFFXiEKGU3zJMZpHZqw6UN2TSr7aVndHX37l6rPSclLoPNj/qr+7ULvw8tTYQ4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh4JBEvArnW2ZtaKuPs7uABaC8T2gbQVhG8nrNcH3vMjJG3c/p
	V5Ji3tPh0D5463EuIrVYH0xLvbM80pYC9i5kNo7R7qwlildOVEVKVbxNpYgRr93UpxPRUgRZ1IL
	M5ggge5DYdgnPoJIbIHTn9xVYraJ1YJ76ZtreypZha4qrW9ZrGX4DehTvDxXWH9E=
X-Gm-Gg: AZFdTZcu1AfLIGWrFivhsutq6Lu6hpeh2sqsBzeWrGwoibiRTtrncOamYhqkwU96FLA
	193heFgowvaqcAMDgmxEp6MS5ZLwZoIbEsvqGv9hVN8FeeOFIR5wOEJbBGIo2Z4GQM6KauO+vT7
	v9rDH/6ARTmORHAYVM1nx9ovLDTzW81a7b7lAwbUEwouQpgbvYCf2QlszWnne4DamAfT2h4Dqzh
	6kkulIJS7aEBHA5ufaLkaIAxhSqc02FIZDGfVfoRWu+ufNOtplBMv+JHWZeuU2eOTQZcaIJUOb2
	FtwIk15RgOY/dwDWnXXcgc6zmdvfY1eXfSc8aecdxyVDWVsKRJht5S7ySmQdV4y1mzg+lwHBBdt
	uNTdjRUQV+jZCPQ7rs7KsRSWTHW5PQjkyahDasMf621bNsC100NV3tAs0FA0MIPmcPcLh54M=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148688e0c.0.1796998687870;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148638e0c.0.1796998687334;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm85672466b.13.2026.12.11.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:18:06 -0800 (PST)
Message-ID: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:03 +0100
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX1ozp1QM9ruWr
 a+YLNZY5f1ykQiPXD4gk80LFkh23swZi1lS1iQYAU1bo85ns5IX+9gDv0Cg0Frv3rGQBYeIgWyc
 q81zGoejJfGMzdWzReuZw9J0IHRvwqZXih9pM+FlJ2Xn/PhYwzuH8DgAxy0hn7iBEmDmIyDRKcj
 e0RDK9Tlfd9tKs7GzmcG7fU+Ok+fkn3997VdH4FGSIVLyR2s6cTWHE/riQymy9bjSlup4jUxwWg
 Ripwr97DO5WaUr7D0PY2gEFzdP/pWRbC/EvW6hbprDjz3RKc4NHhQKwuSwvTOdH5twNzgskmh4d
 PorrbyUjsz5dSpKmCvOnQHThfYOOwZiwQr1ip0zMva2STlWV0Ciq5An+WoQ3Gb15+O/g0afjgBQ
 BXHA5C/69jP1ZKK+gVFmOMsHMxNOaBwmtzMZAclTG+m35sYJIAGsF+ONQak7lJ4Qt9akZPy9JgO
 A2CjHfRoEhY2jQ5p+rQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0620 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gIUBf7DKTi6cb_oZSvEA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: fKFT1En6TNEg_W5yoK-IIXnqVZT3shWV
X-Proofpoint-GUID: fKFT1En6TNEg_W5yoK-IIXnqVZT3shWV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6ZuyW48IXBfs
 AJDpZljApUKwbL6rFZS1uCJY3TfzthvguUUkO1BJTRFpOl+atiZpdpRCMN9L8o1bwBT02YtpUOd
 zkzeWrNQJS/YHXkRMH96+pKYGW8Wszo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/5/26 12:10 PM, Wenmeng Liu wrote:
> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
> CCI I2C ports are routed to the CCU, and the CCU output mux must select
> the CCI before it can be used.

I think it would be useful to explain what a CCU is here

Konrad
