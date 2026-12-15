Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326832;
	b=PmlvubO8aOCttK9TMXlJUHMQgy+64X7GBB3hqdwiyfIiMSeEc1yG3RZ0vDEI9UM3LYpp
	 QgtWPVL7tSntpNO/TGZffBnp6t3XyIOIalIIUTorkRitz0mycVgqgqbDpPodh00jX6uBr
	 ub321dPQDLwJvg4Z7aaL1M7kfqBJiwFNYJYqlp9PMy1yjLahQNrMuLCRXNHkXkYMFZR8h
	 DllLIvNodrakw9OXEk0TCWPMKPL3NCcpRoMwefEfUvz3JOvHVMDjTdeJ6P0R9kSvEGSPE
	 BulZPGzTFhhrbIA4epePLO6QrZca9Rbf+8kKhHgDJsuzTNwC12wGW46kFDEHB6VMJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
	b=UfYwRCNq+w6Y7XzHy0uzkM5Zx4nXfIutJsyPS8Hj1LWfPXguSTlUcCl8cPDscju3By4C
	 h7MW5sPyscSO3SuHUvlNNV66pbLPFGjl2E9WOvdJb2gz3w/DCFUaOyEgYTFMOdeftV3ez
	 I2GrxPBrQwcSQYhGa6A/CGJNMr1gzSaEk7Wjm91tTGRQR5Rvk3i7edLg60t+z79g/MyAc
	 GqP8+C7gZhX2PEyqN26xot3LXUu5CGJPFl9MSHnilCYV6fmDL8YM5BzAwi6g5mqzRPPge
	 b/rhT3SxEV8Jjj/7u8LzFSK2jWFpAlmz1CAphpwDg8TezJcOBSaY5y++XbzQ/jyx3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKGW+/ZL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK+d8Qni;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53799606A322
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53799606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKGW+/ZL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK+d8Qni
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Cn523215674
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=; b=AKGW+/ZLgvpRnCXP
	lxFNwXAWcBlL6jdADKZDbdmNDOvDKw2hd9YcSmAbfr6tO2ZqNVV+uQ4dy2cZ1YML
	StCR8FMEIyuwlPgegxQp4dkX0ddW0B2XorFD1Sus0+lfLxzfFJjGmb9gzsplDejy
	H7L+kqauq0UEZ9TDZfvFTdNwMXlg7AozQeXrM6Cje/EnjT7lvE+kfnrFSEM0+CRg
	Gtt4JC49XR0favB1mpeKbGFOfv90Oly5fRd2djX/tj/O5i+Yb7U5IwMbi7hWGKp5
	uuJLGQBWotidq2Hr0N8mFgrDsR+sDY1cJMNLh1UleD/YTL+2r+ahYcRZUD23q4fl
	JeVIhg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtf11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:27:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so9151811cf.2
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 01:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326831; x=1797931631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=ZK+d8QniKbYwL7OT6ds15+18gDXXEWpmFLYXXzxY4XhxGS7lzI7FoNo3b34s9zraul
         WHyWUxawuLrFClXZBTcu42PnYK3088Hk5qYP/s9kOoVTu+xr7QYGoHFKSYD18G19fizz
         rWUBdI7ZapIZD0Gi/DB/4khKxFcVKVUU9CrUYNgyVW7HN9D78yOlxY8vIsI3acanDFKr
         NnDflqHV+yKvkTwC/6A/msLfgKQHj6hGtBX+86BlFg6TdSKz8AkxB8Wm9h0RmECI1gsN
         ac68jfyUBzC4OImYmDB9v6Od0rBD9fMwpA44PD8da5gfaRs21Dnm1v9p9JvQLIafpI9L
         KdCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326831; x=1797931631;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=0iBfaPZVB2YA8V0c3GW0vzqnho1jgaKhSM87auUHMgwPyMTlfS0S7eNBsw5W8o/NqS
         +jUDmsB28klGDFI4JDP4NrTCPN3fkSqgzIPGmvNxbP4MigHXR7/g6NJAr8T1H2WGeRf9
         iruumiJtBv1L0QUT338S3YSVQMGQOKJLOAUEo13caj/Saj2eraMTori22Etf02CjS1e4
         ZD2pO3W+pwXO+enR98wmM7QLwatNVwL3xUonOefXCHfAFSWWZAama3O3y6TYF+wVu/kC
         /92hKoqNCobERFLsiEkyOjTto7LH0uLBoGD/uAUwDR2dydoAm09qwwRbk/DYiyaFoWIt
         9S3g==
X-Forwarded-Encrypted: i=1; AL+hErFSvmxbwhOkL2ezUeanydYlmWd1M/tNkF1Ti7FPTUZ6frLAp6Jm99/HjgVErkQ/pRCya/H3bfyyLYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L8ruIJtEtkumJl59Wb2SKSsCLWjAFCnApKYQDa02nV+GsbnvK
	StvW5xo9eyAT1ICyVvEO2H+GQySp0gM0YrExyqQbOpnI4OBi/9oN6YJu2N0ux5iRnazVshKMNRx
	qIQGDm9UWjUvU1cyiUa7MxIR+Uw0fhZGgxLyFKevXvbdSLKjQ3eSnFqOsGrU7nXg=
X-Gm-Gg: AZFdTZfo0CS30y+IL3uHoxchCuqJQ+SpURKCIGUoOAKwEE2voPEKc/iliFa9MQasdfZ
	N9yr0wsO6GG+qA6wZ//WFRYm0HY8NabeFadct2hDBRT1lURMfDZ4533HXehYopcpAonUHOKq/BK
	3vBjnkKB5UQsGOBO+AEmdlAam72e+NNMEJUxEeDLrSCm8LYP1ACQLQg+Xg8CWX5nCRDWaFczIRy
	L7l2yaFncZFOzQ8QE79sr+IjFCD3h2+SMaNf2v1/w/cMD6BpBMZwifOqz4nOIp85gGLGqV9erGR
	RruJyuPmJx7OOPtvbfywdGV3RoAyGNwns7wrqM+Y1jfFBALvLBF/x91+1Q2SkaxctbSPawpUhLA
	hkul3M3dGzdHA9bUok6Cp/Idppvh2oLile9iakr2DkUEhJqFqklXhEkFKWPiaPOLoxQ9XWwlZ37
	kRYDgCMT15/HgT3bUXwev0xoEF+f9kQixz8zE=
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4237961cf.32.1797326830415;
        Tue, 15 Dec 2026 01:27:10 -0800 (PST)
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4237661cf.32.1797326829920;
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603319664dsm7543701cf.22.2026.12.15.01.27.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Message-ID: <3a10e6cc-b965-40bb-8d13-b194799c1196@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:27:02 +0800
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
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
 <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
 <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
 <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3VTaxUZrW8HZ
 jYRu3u2Xa9VKsUyOid7fNgSrV7/SmICdXGJwxgaBQb/H/ciDNiajFl4cEf6q8c8Fx1Hph2kGdLU
 9nrh+anE5CtJxlwuoauM5mVufmYcP8s=
X-Proofpoint-ORIG-GUID: NXAEXiULD9EMw4VnUekUMouqfHCdTF97
X-Proofpoint-GUID: NXAEXiULD9EMw4VnUekUMouqfHCdTF97
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3T8mHo1sMH5o
 2YhQFDEVATOtfv92xVlpOmSoSJHIwrzQL68TbrFRblQho7plRbCv3nXs9s8jGavQjYYHvyF9Z/W
 hOyBC9xj7U/CB8kyCzrcnVsPjyYHi4MuZtTaZK84QbBWlyCMqLf1zdHVnJbj9gWgZCsgFk09Sz7
 VDCItI7fJnnP2oXGwQ9YqVn1gXa+vqD7ZPKnZ+FYvWrZSAsjT0Ey9M3jDZCA1T0mf9dxmWTTQgP
 I1pZ2wwlr5uAFviGaKAkfwX5N2u2mAFKSKBhuQFkrA+06ihZj+3LW90dv6qpJp9JU01OnQJ2xst
 XwGkd/oWS5Cr7RWMWJLhYJVv97u/EP+esq7s7eoUbgrZePtK3WRga1zvub424VZmgIVaBiEQttI
 j4nfZTY5z23tXb23OlQUoDcOUNU1D1T9+lyha9wgS51WwP95dZLjbKxp5a3HOYv5dy2bS3wcZ+f
 JLPYbNcLnO5KCJANPyQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2107ef cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=_ebDTS2nnpSsOu64jS8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037


Hi Konrad, Loic, Vijay,
On 12/15/2026 4:03 PM, Vijay Kumar Tumati wrote:
> 
> 
> On 12/11/2026 7:08 AM, Loic Poulain wrote:
>> On Fri, Dec 11, 2026 at 3:34 PM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
>>>> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
>>>> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
>>>> and the CCU output mux must select the CCI before any transfer can
>>>> take place.
>>>
>>> [...]
>>>
>>>> +  - if:
>>>> +      properties:
>>>> +        compatible:
>>>> +          contains:
>>>> +            const: qcom,nord-cci
>>>> +    then:
>>>> +      properties:
>>>> +        clocks:
>>>> +          items:
>>>> +            - description: Camera subsystem top AHB clock, needed 
>>>> by the CCI
>>>> +                register interface and to access the CCU output mux
>>>> +            - description: CCI core clock
>>>> +            - description: AHB clock of the CCU wrapper the CCI 
>>>> sits in
>>>
>>> It's sort of my fault for not paying more attention to this discussion
>>> earlier, but I wasn't aware that skipping CCU impacts bindings.
>>>
>>> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
>>> the "CCU wrapper".
>>>
>>> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
>>> AFTER all the CCIs' address ranges..
>>>
>>> Then, CCU and CCI are mutually exclusive, but in my reading of the
>>> doc there is a usecase (gpio control) that the legacy CCI is still
>>> useful for.. do we know if that is consumed anywhere in the real
>>> world?
>>
>> As far as I understand, CCU is a QUP-like controller with additional
>> features for specific automotive use cases. It's not intended to be a
>> successor of CCI, but rather as a temporary solution until those
>> hardware features eventually make their way into CCI hw/design. There
>> is no plan for an upstream CCU driver, so CCI is what should be used
>> in mainline, it's a bit unfortunate though that this is not the
>> default config/routing.
> Yes, CCU is a QUP-based module with I2C masters and DMA engines feeding 
> commands to them. It shares the GPIOs with the legacy CCI instances, 
> hence the need for MUX configuration, as the default ownership is with CCU.
> 
> As the architecture document states:
> 
> CCU Wrapper includes 5 instances of legacy CCI and the new CCU module. 
> CCU has 2 instances of QUPV3, each supporting 5 I2C masters, for a total 
> of 10 I2C masters.
> 
> However, I am not sure we can characterize CCU as a temporary solution, 
> given that it is the primary mode of operation on AUTO platforms. It is 
> just that IoT projects based on AUTO chipsets do not require CCU mode.
>>
>> Regards,
>> Loic
> 
> Thanks,
> Vijay.

Thanks for the details.

On the binding side, the CCI does not depend on the CCU wrapper layout.
The only thing it needs is the output mux, and that register is not in
CCU_TOP (0x9c1e000) but in the Titan CAM_TOP block, at 0x9a01000 + 0xec
(CCU_O_MUX_SEL, two bits per CCI). CAM_TOP is shared by the camera
subsystem, e.g. it also holds the Titan version register used by CAMSS,
which is why it is described as a separate syscon that the CCIs
reference with an offset and mask.

Thanks,
Wenmeng



