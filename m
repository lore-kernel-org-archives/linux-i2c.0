Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321837;
	b=mgQsAxJu63Sxw3SSU17wbm0UTELGvhhl/W4FQyh5Wwpy5Mco209bE4z7HyWj9eHFvTUI
	 fVP1WsL+lvd3bAC8YKJVqH3bEhGb7ySE2jFEZiHbqa7s8VIQZO6dl75fhJswAunlIpWu3
	 QbxBHq9YYB5b8c/aXoSuUG9hoXq5ZzBkzsyX98049ggo8pNzz5lFds5tkdIlP9i2fy2bb
	 fW0TJDwY8spg+a51Mj8bKcfPyth0ZSdQFRvZfbZ7R1sEsMWB3klV2dSJQ3S+QgiB3OUJS
	 Up4EmD+1/wc1C/Mwaf4XCe+siisnF//ziyfk44vk2Zt8TxUO7YlaKMqrEBhHdBfWcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
	b=dytwifT2ykAnKY1Ko2Ge15A61Hus71vi9PxAetaP3uXBT/9HAeuEniQZ0DuSeq4C6f/h
	 ZmHmTlGbOokGdwU1Tjp2Ygy05610Z5W62vlu1AWN2OLn/lr+Jtw600pj52WbZRmlo/Lnj
	 TAQvr3buTbb0lL34V/oqvmPADVw2r17ucNuq5j/BQJLWbZoa2/wySXZihTbOX0A/eCjUw
	 cJJafhyG1Lisgc3t5Kxy2c3jhC6PVMWI1LQboPH6bTwh2h0Rn0Uy4niv4xVGcrfBeosAL
	 6H7LS3r32FUU0wtC1HqIVidFcnJQGijZGVmMREWaHMkTVX1sNZ0qpAXhEAbM3WXI/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SopomI+J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O+GMvCde;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FED606A334
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 08:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SopomI+J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O+GMvCde
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHmF2763029
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 08:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=; b=SopomI+J7ATtHLgI
	euPhPocybHZKXdoUAh5hn/e4aIrY7iC8jIRiHowiu/MTcRsCC50yxQLUQ+22b9jP
	GMarmOzfzOSWRFJReQQ7MJONFM37ExVNXH/7e0ZAEKYE1fJJMlbLJnmmOhLOjLkU
	0U+GUhHK2hzeOds2DlkdoUy59tOjl14jp8PcteGx4zDZM4BOfc5xd0WIvaEyvZWt
	kqkihZP96G47KUwbUECcfMYiAak9P2pjOTsbooBvTVTv1mYMpXq3u5yaIjohrF66
	Ch8+4koiCwkOwSKVwVlx9G5gmiVdNN3yKmRcDrO2lU9dZGjXmGJEoc4xTbixMewo
	xwC94w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa2n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 08:03:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1084647eec.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 00:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321835; x=1797926635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
        b=O+GMvCdeanV6Fvl1ShmwFI4iTkPXynkElrWvJkHXDeqi8PRjlGLPoLFJeka9rVmo0k
         K3Lel6vql62YYPGhctv7GoNCYoaQRx5wqkOhJPG9aayiDCC99Tep3rcKj+cwYO59X8vP
         qGMpCt7uNnxnLB8JnmhYgtom473o0T9KTzdcnrJx4KdFeJmWTnESJ4c53tOc+hs3CPef
         u1DAwYC3kPk5a3kmlT02Vw1mNZNynu4+UEFtAg62R+g5qEloQZz7ABJPg67YerDRGVVD
         SSeQpDJ5Y2L66laIetE99OaGGVBvHOTIDB5gW7psNitqS2LUM5oGTC7waoWhIbBEvhwD
         KpDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321835; x=1797926635;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
        b=wFT+1Xk8y+4Bhnlm3Zl79sEfU0Zx/fVhkaXJMbSaoyms3pfmxmPkGEeCPBp3ircGP/
         HrtIdfGWNGuho7omx2zHTfEFhsRlRQiSdyL1AaXbHh2dc5kArElrHBP5OdHPT9uVsQ9S
         t+EZiQzqAa6K03+THufoG3btcU3oyMH4Fu3iOTcUIYhmKYR4G+YqIc5YXynCwpS4G0s1
         96hUH47NWiV9LbZE3oxVVICMPgegQjdtT3d/bz5oqcFlGDnhmjxieeeXCm6kcpOXtekS
         3BxllWVueJK56L/godHweT5jSRJbRdo1gbtoJuHdMteKTq2ZHCE7hEXg6CLvDa5NjTNU
         S5jA==
X-Forwarded-Encrypted: i=1; AL+hErGpmN/noaqgfzUXtTyT1bua+NEwMQVlPo+r2ZoZyCTMCOqOSGwR8DQqdD3UI9KWxfjLlzyKVGER0JQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE6VGWdaxCOTKj8GRH4mq3E9FrZPI7CwLrJik3tgFYA69eG/yw
	xlOPKB48UhpJafD0r5Zn3dVxO/ToWXxFXHJ3XDg5X9iXB248vlkp16YtkilTAl/45DwJdXD23oy
	I6Q9rOOyHxZRO0ZWS9Zr84KB9rr/JbY9PbzhQFVJ7Bmsi7utgQ1dJnd76gXeTXJw=
X-Gm-Gg: AZFdTZcuyZlBr2xO1ebJG6SN8221t0CH2WVF5M4tdpVxikl16Ozkudqc8Z0wp3lSH9S
	EZXNbWzLYlP9x3heduDuIF3cI2SWckKN8Gq6n9gnf8CYFBKzm6+PkYiAEVWAHO/tjd6S6IuG0Ky
	ykRCqGH1UkUWKsrX6z+oekDnqnZ/4uvwHFfAhPzrKMJPPMPRTU1z/Bv4Xy2fyxoefiBTy3rCq0S
	kvoYp2ea4znY7o8vU8R5OMBKBj4b4QGXQsqSDsMnQO52rE3qivP9wNaLcOYBW6o66Qzf3EbUkw+
	sRFfJ3IefO4JE0jwSy14Ptj+t6vztt2p9QlPPWeNTB0Fvp4mJPlSt0VE+LccvGEr453FIF3Y2wc
	wi83QYhH0hTYyBvz+2kCBMR3GbllMZbgXgxiktsnSwzhxUZqJra8vnfN5YRUXRosaqRTtLH/F63
	/6
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10841769eec.32.1797321834551;
        Tue, 15 Dec 2026 00:03:54 -0800 (PST)
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10841730eec.32.1797321834063;
        Tue, 15 Dec 2026 00:03:54 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm2885529eec.7.2026.12.15.00.03.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:03:53 -0800 (PST)
Message-ID: <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 00:03:45 -0800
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
 <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
 <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX1SDCgdedN6Hl
 4JWHJGouKkpwQ8kvca0OPNQcEGK8HjxWPTCm4XvMuawMyCReo17S+E1dyHpcxB1QtFw8a1X7cgn
 tBH0+t1fo9Kvmr3Kaun982KnNJBScnQ=
X-Proofpoint-GUID: yDV6gFtsq8IPMaQfyrP6f-kSkGlkI-b9
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20f46b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2IdAnljYjr3WpeGpE8gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: yDV6gFtsq8IPMaQfyrP6f-kSkGlkI-b9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX3DPNJMR9HOH5
 QN0CvA7FLPLPf/UQDh5/YSeAKqh1YUVPzRi0hl0Do+NZaWXbt7hly4cnx3K3gZ+CaS2FWZ3/Pq6
 S9Lkn4kCOCWbFBa8cb2YE0UnuqhBaNb0bMem0Z5RZoovMVAcmc9bI73ontZOIra/j1OeU1qPuns
 Ltp2AN71PFXR6wDgMJNoGwkYvBDpdov8rPvOyOjwbk3aIEw9Okq3bH4G22sua3nhFpqBNJkV92M
 N342UePi19t15kRZWGMWHHau+2BI7UanbzokJ2pdswr9K6CBJF7X6MEXHASFu1TJqclFBNjcMA4
 DD1qkWJ5MJgphttbJBYq/IJ0AKW7Ph2Lzs8SxfW5S2yff+sU3iYgUF9JL5yt1r4yCrRWOaHf4CR
 GdLqm5QzGB7s+2UUR4UmbP9gQTDmwRR6IwlG80Dt8Skbjjkqo8n4rVCc50sMkS4s3BIVSYFfLkO
 uMnqvkSIeinMOKHXGYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031



On 12/11/2026 7:08 AM, Loic Poulain wrote:
> On Fri, Dec 11, 2026 at 3:34 PM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
>>> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
>>> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
>>> and the CCU output mux must select the CCI before any transfer can
>>> take place.
>>
>> [...]
>>
>>> +  - if:
>>> +      properties:
>>> +        compatible:
>>> +          contains:
>>> +            const: qcom,nord-cci
>>> +    then:
>>> +      properties:
>>> +        clocks:
>>> +          items:
>>> +            - description: Camera subsystem top AHB clock, needed by the CCI
>>> +                register interface and to access the CCU output mux
>>> +            - description: CCI core clock
>>> +            - description: AHB clock of the CCU wrapper the CCI sits in
>>
>> It's sort of my fault for not paying more attention to this discussion
>> earlier, but I wasn't aware that skipping CCU impacts bindings.
>>
>> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
>> the "CCU wrapper".
>>
>> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
>> AFTER all the CCIs' address ranges..
>>
>> Then, CCU and CCI are mutually exclusive, but in my reading of the
>> doc there is a usecase (gpio control) that the legacy CCI is still
>> useful for.. do we know if that is consumed anywhere in the real
>> world?
> 
> As far as I understand, CCU is a QUP-like controller with additional
> features for specific automotive use cases. It's not intended to be a
> successor of CCI, but rather as a temporary solution until those
> hardware features eventually make their way into CCI hw/design. There
> is no plan for an upstream CCU driver, so CCI is what should be used
> in mainline, it's a bit unfortunate though that this is not the
> default config/routing.
Yes, CCU is a QUP-based module with I2C masters and DMA engines feeding 
commands to them. It shares the GPIOs with the legacy CCI instances, 
hence the need for MUX configuration, as the default ownership is with CCU.

As the architecture document states:

CCU Wrapper includes 5 instances of legacy CCI and the new CCU module. 
CCU has 2 instances of QUPV3, each supporting 5 I2C masters, for a total 
of 10 I2C masters.

However, I am not sure we can characterize CCU as a temporary solution, 
given that it is the primary mode of operation on AUTO platforms. It is 
just that IoT projects based on AUTO chipsets do not require CCU mode.
> 
> Regards,
> Loic

Thanks,
Vijay.
