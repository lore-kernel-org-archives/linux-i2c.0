Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995658;
	b=Ux1X4W2pHibsF/lfUQj1uD9tq5PyM1TRZX2s8NNUGNj6KpTUAJBt5Yw6h7k3Udt24jFy
	 Nw6oLAdKeSTULf3F5o4EIxf2G58cS7BeoXBdjdsxvE1EYsQRk0qlYKuAAwtF4qXEk5T8S
	 p/SwXq94mN25En5zwR9Id3Ie08WOpe98AEl/hp3+Kg1KYnw+4+Mb2cPJUamrUB79nW577
	 6q4kx8sBMjep/133OR2kHJ+w20Sz4UaJGhloU0/sCQ1YEQUpvHJOiHHAxy+NVIrxGw/q5
	 I/kdYAZqRkRsBJpHc7hoNGFy4HLrLqFE3uf5o59r3sTex//uRRlsffo63jg4chglRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
	b=xOoJQC9oOGF1rH3z9jaI3Zm21mHdHp/VVTIvImDr4CsSR4J1UqIgWMWMXA33DLjZkmO/
	 Nf6QYxFq2vJSO19cWBUHob5SKfAewPSOx2mQ2MAoRxFGHSg2m2XlBwoUfnO/ApXhZWnkX
	 Ddm8EdFneqBitRFEOBAe2DcllsZOSAv045V0rv+wtop7psWtF3bbFAjf2wRlZ1XIHr9IZ
	 1/kF0kJVXVMTFmhc0X604mw8y/FDEotXVZPaIkdM6k7nYKLhuXUDoXjad+LHSZVzx9ECo
	 VwpptqXUeKm6IAKCNYlaOwqQdv2fmXfpQaBj3VoRur5YKXMirOnB3NRQMEL9Rv6xwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kIfFhxoW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RM/Xvm4V";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD39E60A2601
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 13:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD39E60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kIfFhxoW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM/Xvm4V
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSEN2956584
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 13:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=; b=kIfFhxoWZgJLbuW1
	L6VJuTTfl4vfjwuzTS7x+yq1IderI5Sg4hMsMnGMsDXSaMt+BsmuvgFh0sZWYPnt
	/tVEce3YulCB1pXcvcArdNVOIycZ5FpPA6GZg3N8gAyIFUi4RbC7iW3y6Ecm12Qp
	is7S71HBcmeublLEAeIanYAo+2xj9hcrfaWK5nAgCeM9Eq1RQNwD6JNCk5QWw/KF
	NDilTC8g+qIe3yfgzSLjDfyiNAQsmOXZsB18hF+FKBJTIF8yCrcAPZLZRLkeuLQK
	aNyMQqk9e0iYl0iB3xr7aVVwGuuT9HTk0SXkoc+9RspMLyOC1T/yfxxg3vaPexbk
	IyP/qw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw34a3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 13:27:36 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2777731cf.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995656; x=1797600456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
        b=RM/Xvm4VMrAgywdQPo+DqWvcg1odyb11G0DQeQKkk732dA6+EGIAqkBTGjKBo8iqS7
         o3vJoUCQMb9NYPxvgTrqcVSPhxHYLBL3ItZ/mrWH3C1+hZHhX7/JbD0OR6JA0dWP7VYo
         7CwqpTrVnAkXkwcnzNFTDQaee4feiGw2mZOLcgFHjUTUMIUm5PXuoiQKmm9dqGuaHKzK
         3s4GOJ4d/LQiW0LLoHQk1CbjPG+N+EuT2YFM1R2VfezveYFcdahlC/RBWNigxN9qRo4s
         HzdOw0MEFzzvr7MBBw3Z+rL+x1I0MuZWR2O3LisRIW2/DcJyCl4jOLxeYTkYozqgnklO
         hS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995656; x=1797600456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
        b=HyQSt5EPvwcViAQ2kLtHh5ye4ccLhienp/t7RSJQKXoF9czZWv7c3INsLH/bxqOkiT
         P7z0KW6EkHxfl5nNn1k5D3y2q//M51KizGTvdXFx4TT/5gJQaPqAS27X5242ixabhMU4
         xPIXaaDUbDcOY1G1vO2T46A6XEBF5M1dLN+iY6ZCnrqB3NApqmc6tmzUTdvvdS4ghgcu
         74Cp8ksOxjKEgMQhKplZZ2IA/qoApU0T31HzD8Fz7v9rlKvKyUMNfvXkbva0cdxzBEcQ
         6zG2QpNuVADU39bGsZsITU2YG+wCbU6Ynx3t99AnAf4UmBCEINFdMiTx6tCfgLs9H7TI
         FmCA==
X-Forwarded-Encrypted: i=1; AL+hErHBJyvMx4kIWoNzCQn0/yy/StHKgDbwsDCHxQcf1G6RENAIKgmuScJrfheoFGI7nbCf/GPHThUIqB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YuhVHVrAN7Bj1TySIOEgG7xXLhRKHX35wd2ns8oculKV+ps9s
	AdIPBlgWGs4724KBaV3AcHAzPtfq9ooCWfOGBXX9epFDb+914faNitEZt8C/Ck15YTBgTzAPZOX
	TZ9+6AKUvFoME0/sP7CrC2xCwQC/SZ1+6SHg5StKeTMkyX+V7JkzUVKQNFeMUGe4=
X-Gm-Gg: AZFdTZcN13uUJ4gKF8L1JsIsWN4I/Tk9Up3ehbCgRCcnSOYjTPt94QBt/09QW9T1Bm9
	SAPuymzPtgkEUuhgqTMy4bbVqzVLxLmMWsnzceGlgDMJSu8M2ADvbXIrkWyzH6nhdmNckPf7NKZ
	kTeeXZu5+ShB/Qb3Orr7+I37Y7QfPPljo3TM5nRt1XCNQ54wiA6RkwIj2AgB2xILZqtMuTAKuF2
	7BD2ZqisYRYybAzx3jfBdArH4ZeJnCBJZxNQq/PGD7r0vK+mA7r8ONXH7b/6zPt9+Bqf96WQBiG
	G1CbrLhOqhOSigIKNSCf/Ve7RJ86APNN/9FyU1yoaMbJNRM+O4YRT0uHG4LldGbH61oLJit1J6M
	Dmp8Tsp4Pm8oxhsUX4xRzW7aXIplFpVhD6eE8cQygrAm4do5Yo52ycCaMH2QRBYO2xu8eKfY=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr16415431cf.1.1796995655687;
        Fri, 11 Dec 2026 05:27:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr16414911cf.1.1796995655073;
        Fri, 11 Dec 2026 05:27:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65d3sm81816166b.73.2026.12.11.05.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:27:34 -0800 (PST)
Message-ID: <1d3414a8-d885-4b5d-8852-0db59172ca46@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:27:32 +0100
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
Subject: Re: [PATCH] i2c: qcom-geni: Allow minor deviation in clock rate for
 clock map selection
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        andersson@kernel.org
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
 <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
 <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX3vusP5EZgFuv
 GAkv0Kmq26BsWgKW8KolKK5ggjaDCA2N6PBYGPCj/ramAbVSNLyQNJskJhPnWbzs/e2u9Jfixqm
 ecAZOR2jbfH0OYU/SMr+WDecfI79DMAAtaYKL6FnE6itrsXDsqulV41eXK2I/sa2p4/XeQeAbVH
 SYgV4DedFNxd/UGtH2NhyB83v1UYV41b04flxS+FT6qadmnRR5tO/dG0aK2UBXBLXbWL/PJpE+j
 gf6SISH80zScQ0BAorFrV2ITpj8Oh6HV9bZpi4QPfpn6y69FkSayjKcrdxgkHguUNNKQ151rR7g
 aGnyL6A0whKxWDyNYZ3WheqgMyeYMkAhBfG4rL3NgAA6QsS41d4aiP1ljQLwUKMKpsG6Iaxf26E
 nCbGDzIHRS5tKrLM8k6JzU6ekklMprLSaqxlLQJqA13p0c13d1SrSpv+ZHemeHPoegbpBUpHWne
 DnVjM9n84tObHpASvqg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bfa48 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=oxdbj0-VNip6i8DCBIMA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: j8TT0TXhZUCKshjMqz67xJF02TyIOf5r
X-Proofpoint-GUID: j8TT0TXhZUCKshjMqz67xJF02TyIOf5r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX2xE2eyV32Bt6
 Tb9ywg95rtFpVIBPE19TI2ZCwBuF0opGSlkdwxNAFmdWeganwu24k2LwrNcHExUUXlJuIp5uiR6
 GUc8p9V5sAH0cxOf/XKaVKQKzXJygIo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/9/26 11:16 AM, Varadarajan Narayanan wrote:
> On Wed, Dec 09, 2026 at 03:06:13PM +0530, Mukesh Savaliya wrote:
>>
>>
>> On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
>>> On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
>>>>
>>>> On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
>>>>> gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
>>>>> This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
>>>>> fail, and the requested frequency is assumed as 19.2MHz.
>>>>>
>>>>> To avoid this allow for a +/- delta in the rate comparison.
>>>>
>>>> By How much ?
>>>
>>> In my case it was '1' (i.e. 31999999 Hz).
>>>
>> It should still pick up nearest one right ? which is 32MHz.
> 
> The clock API doesn't pick the rate. It calculates based on the input rate
> and dividers. In this case it is clk_rcg2_ops -> .recalc_rate ->
> clk_rcg2_recalc_rate -> __clk_rcg2_recalc_rate -> calc_rate. This API gets
> the divider values from the registers and does the calculation. Since these
> are handled as integers we get these kind of +/- delta.

I think 1 KHz is reasonable, downstream clock code uses that as a
safeguard in other places

Konrad
