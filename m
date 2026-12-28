Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451321;
	b=Do+66lSmDt4tjkW6G/XTHuV3F4x2868x7tad6DPTZqa3lQBxROZAuVqTizcRSwnfvNau
	 bR3D/aJ91qcNLaJy2pjEBBdRrpS31nH+M1PGHCoCavSM7JBgBZM9Kn++sOmnKTW6A8qjE
	 hWhX0sYthrhV1ssxI6BQOY7iJE6RfF7hrxuA7asf1gUGb80+gCGQE+65wwrG39O57bpKX
	 +M3bxc5u3HdcqUxdtVG3bl8k+R1VQto4Ph7g7ShjPwiOiXzklZZNCQszs77v3eEATg+Hs
	 n+iPl64lEAGNWD5061TiK4mXp2O6e0RLZU8ebDGY1PhBFp9/QEE7AG4h/90JmFA4jtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
	b=JoV6keVEB1uQqFrhRAhUxOTvJpK/JqteLuFqsW1pnTH2s9hjdMncNwdgry0h1nW/6jtQ
	 8WxWKMBKU0PCsUJhP/LAmbPSlD3FAFYn7L/crpLWu3fhL5EeOxLt0kctkGdmsXBm10KXH
	 U1HVzQIwfU7qvNmKzmXHkuFQ5KY8B7KK5zXGdx/bzdUz4BfNqknfbla6aptnkh4jXmAdD
	 vZBjnNCvjOmXWBxX/+8/hKgKoybkNBJNugwfLtmH7rZpZ6KQB4iurWK08jpXudgmJeyk4
	 Ej5O2zwFp3fuQ1JBJz9Y2NKnPtumsvMmK1cIa693VeWNFBkT92LP/VOb75An0vBpdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K4njb/Yq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F62F606A31F
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F62F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4njb/Yq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pO1N3597112
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=; b=K4njb/YqMAjHoacf
	5um0DxowHXnKjHv7Kat7KA+1Xvw+NLAWwv8sWrSyH9N3SC4E/DtjByHDmXV9T+o8
	4LPS+WQR+Q+xT/bwd/6OYGS/abQ3ywS9RuLddDGyN64VX2vvljGEmarZZU1kZIao
	s8NFaRLlbfaQ7SHjYAnz7ESZrnuPTwPedT90aCHYJnW2hS78jGcUFiAaN/z0q5Zx
	CRYfsxOt+Ru4xHFO7oOZb3zlP9OW8ug4OLfgSuorGsaZNaZozrtuo8QMPS7lESOk
	PRb7Wj285dzQOvup93MIDon3VPpILnZticn9TpMsncgo6FlBE5zMs3haX+rXvOYl
	NPe5Jw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6cut2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso2607986a91.2
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451318; x=1799056118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=j+lpEk5lsLx4bhAQvAuLsp6ozBXkwwwNPmByYioDdcV0LvRsAMsKMQbGCNW2+mRwk3
         X8l99PD1LS13+dzVbFYmcbnY3gV82MISOCSweRZWaDifFn7wz80TA9M7Hwc2QP7z8Aaz
         iq2VxMwMrseixdZH+d7WkmOQ9HW0irUuNHJDzKauhe2v+7OEwSQTJsCBLu5eSMCHzahO
         11f2NZyImifYqgfjhDc4rF2XHSroGAW2MDx+CmV5cAH5DuMhQBiYSL86ziQaf4DbnjgI
         VmznJ2hveI5NMZyVDy3L/DvlZMFvnqz2NiU8daYbCZXjRMD3v7k07Rp5VGEmnJIUx6T/
         NJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451318; x=1799056118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=aYkHgz8iZSdGrYy9JqDGr8NJppLTlcj7Exa+hLs6NqQpd0Q5epGiaablh0mNpY5uOl
         M8ern6wumzZPNeVsSrrjEVIB64+QFj1dnBXk3GfNvtHxwLx/AmKG3QFh9ptf+ci9vh/H
         yWDezV8UEMm6Zb8p+Baz+uF4RiypRHs4YlKUWw9onQMN/woPosdf1jk0jZC3HgJH5p2l
         OLMAo9/7LEUbUyP+a27FdiYtkRLsO5MxpLoHkEm8L4S9VVEHtm9LT986adhzJswHF5Md
         +2MPCImcVnO39IUabgLVZqIz+mPVScdNGVoypZmuogyGxZzJ+mP4WHKzRk0TkMik0w8R
         +r5Q==
X-Forwarded-Encrypted: i=1; AL+hErGyezq0h2eXpioZWxaciPsm8ZDDuJebACvbF0QXExBZwI8DjG8M46E3XzMdvS0eMeaE29VKr7x7NXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9uN3UPq75liHv8RLk386HSotvoGEQc8fEBu3zgtsdqNtD8lMe
	8EBCq3VtO+qzoMJhpQMn9u36eIAmjFqPNgo0ofdZW3JtkBzj9DWO6BnJnTiUsm1lp52d/IDELqk
	ZiTezlkQA1eObefZafypNMRRfXJCkVxLTXxS8nXyqcTm2BADRJq23Eo3mUa2xHEg=
X-Gm-Gg: AZFdTZcAx3JRrpiTCGG0OGcxUwr1Fu5ppo1PtaXrh8BMN3F2juOK/XQcfSRxizow/bM
	K6IWhjZN2EBtwA1xJv4n9zJm4nxhhzlEPFdptsnuJGqeryJZ3H4sJvVoHXzJBcptMpWmOM8sQY6
	gbm4kEugqY1zAi4Z7ein+nN4opinI+VSfr2mmTRckdUPk6VfTFnfeAH18iRflgQRnukrQwKNo2d
	B+KA5C102Qi3Q7BMmfvnwFwDkInT7wRIXim1Dyn0ZM3Z8VIvCm/Z5f37VNAARwfPgdY2EHkkQ+X
	UWS8f6vrN+5Y2cF7h2J3lujC+4+rzbd7X4/Q1LoBAkfSVTbnD2bmS+7UejCdK+5S7xC8HLGWg78
	SQAka82DxNwiUly39fdBpgdv5Bn0JS04cMJ5WAl9SEgET5blg7BlEuaJoDO79JOk1XdGHHBkpnU
	PxSB4xoF0VI4n2NQ==
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808038a91.49.1798451318446;
        Mon, 28 Dec 2026 01:48:38 -0800 (PST)
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808018a91.49.1798451317956;
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Received: from [10.218.4.26] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm40029097a91.15.2026.12.28.01.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <dcfae5ec-0b71-4109-ac7b-118487bb9d09@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:18:33 +0530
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
Subject: Re: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cfID3XT0BoLc6Hm1BSC0Q7KO5IFOnHzj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX1sbYvWF2Oi7F
 nsBlFV86yigcy+zoVJwPwuH25hD4mB3bAnfplJlH7LSi4ogGoxS2iF14UYgrfNFJxKvgcyzV+lE
 xjPJrW/99Z4/VECGh39syj5TAKPmTvM=
X-Proofpoint-GUID: cfID3XT0BoLc6Hm1BSC0Q7KO5IFOnHzj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX86OdULhirNLd
 /Dv6K904YWeCb8H1P7/SVzSMuI0x5AyY1/fJsnNU+aG96DCSm5GV4bIg2/EcCkvT8pIa40zmLtL
 8BsUH1rqzb5T5w22ZFV0hEfgMziHqLT1+5vQJFI0swaZhpLk8QHwtZPPTsDx04HK8vTHW6J42OP
 sEHLQ0g3NYNTgsNtJ6HnwogbOXtubtkUiURuVBYeyFcQ1psQn6UWrE6NNBzxX3nkioWUrdEdH4t
 N6owA9CZkVe3WIhykMsMyHDCdjieeeAKaSUh/F8hL1U53DzjjJ5tGFst1TVQkAf+qZbYVqib+4+
 zlUr87sIMY3HwcomTQYu1wroFt7ZIarLW9bwPjSz7IxolAuzPk9lSQoa09HdrzBqs+73QGpoAym
 6Z6mmHLGtkjywgyn2dJx1y0OBzCHZrRp5orPOv0+VPlu2hmobV7LS5PksgTe02nl7Rvnzn6ulvc
 paignXPlU4wA1bViy4w==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b323077 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=TtE7i8I6neXHbxci5zQA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280037



On 12/26/2026 3:13 AM, Andi Shyti wrote:
> Hi Viken,
> 
>> Viken Dadhaniya (2):
>>       dt-bindings: i2c: Add Qualcomm I2C target controller
>>       i2c: qcom-target: Add driver for Qualcomm I2C target controller
> 
> can you please check Sashiko's comments? They make sense to me.
> 
> Thanks,
> Andi

Hi Andi,

I have addressed them in v7.

Thanks
Viken

