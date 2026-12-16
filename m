Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425726;
	b=A9WRNQWBev0Jp5Vo1rup1TytQLqt41+AwcKmzs8t1XuTNQSFjCTfeQv5rbuIKTudAis9
	 t6v+zngYt7+DetDWDUbYk7FL5iY0qP5kSQlGQGuXCm7bTB9Zq05iOofmgNwn/79VWHzsY
	 LZD+1cYVgWpanrQeqNf9cdF+/AnqVQ/u9EDPUtYTszho+BXA2gRBjaVTVlUzq8PlQIPBI
	 gUgW36DqVjqAqiu83Pk2MFiiA249xY6R3yCHj3zfXTwel5sTu7KX7SSyzqABitdQQhCUo
	 CJJQiEajlO68HPIuYkM7G7cp6+f0uCFEIhFkUKkUYEPHTfOBUMcbpGotYqG7InX0dKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
	b=acGLn+fkwaHPfHxA0AZpoxz/+L88w4UW25kqe/F44IfVqTQMgGtnTsQp5XdsVBaIlE1L
	 8aSdNa/I8uXQ3iGrGFb02JLOTp0nFOSpk4v4yynDoFf33EVmrtHE3NfVo+Z2Yhhg0emHr
	 F0Ni1IcapG8QlJo4c+PRVi7OSIyuGfS05Xtsdvrph4IRZptTeCFgMCoIHC6NYkZxdR2xj
	 in+QTXqMEtU7ATZA3KOy5kijEKeyseypUvuiFwoCf2nVT+Ks+2E+cRFhTZ89QV+AwowoE
	 sZ8mUFhh9vgaeEAIYAnok/cnWEnn6rHeoHEOVsnrPryksdQpdFFPkl/Mih0OdPWqdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF05F606A31D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF05F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBaw8W102069
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=; b=X6i9luzZSzQIJJEo
	rctWpSPUSJRCdBJGBUg6uXLNqkmlCxbGlXMyXvBVha1r3mG2guE0Mu9TeF0Psd0M
	5nLtBPVDzcg8YmsWD0YJGZIG1dWFF8sN6pJE/oYokztOnHDS8g67PEU/BmVm/17s
	P9YWo5t9+ZCypDj7rsnMn64w9piEkfsqHWo1mchF5aJx977gT+rNT3HpJbQ+yYEQ
	StgazcQ7MmPROt9obwS3D6+QIFXgEg1K0Wo66sQIk+qWTkCBRo4wT/aHloaJeub3
	oSOmVcYqqiaA5xxbwtNj0l0NQ0+oz/f72ZZiRoLAfN2AJtkaq9SlE4H39jOghb2a
	sgAarg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsre8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 12:55:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4b82a5380so5158995ad.2
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 04:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425724; x=1798030524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=Fizrg0oQALBdEWsKJlallCcWzFedPPnoDNYXj2wn69EHC21boaaXiAUba0elRnTd3z
         UfT4OQMJ8cxZA30p/T4MTLtWaa5Yhh9HRqcoj6Y8Qe9rWiaRBjvbUPIKRp3tjdEdyczZ
         g7ycjslSMxCqSm93YQ9JmmsnN6/begGxOaKjMpUFxbjOWeJX5ieN9qH88MJb5oIBsD6j
         j5cKgRlbdxoUgcS7C7bS44hOdEhndZu/rlKN7Pqyl1oF6ZjyxI6PseVqdFmPSKUdeQWO
         WGJ8vvrhE6mC0p4OJyn8omZhlfDKNePN6lFBcnvbX2SgLjenR2r/inBzip3c3vADsMAn
         TRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425724; x=1798030524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=wLLGyeEmAkPPobnE7h1EZSRhUvfsgEyM6TvwF6umcf2FIARaOl0BH/YVNS1oxHsdwI
         QKWhrJk8OFjMN+lbi6jpElPEsDREizbu1/F9Tg3M6pgfjdtXHIyu1n4hXwBbhfISSETI
         GasRRKNtnnlDy9JrERrw+godfWQr9h9hrtYAonwyLAxQsNBXvd1VmB3q0JrXWJJY4zX+
         tS2B1blnwG5/bv3f7ir2/zBL5Cp/a8yiLhrXcWADETWBgCQqaa2g6/XNhVQ91UQiGy0R
         2Bc6XiWvrtt9FVeOVwMk/nrfNXH1zetRxsfV3VHH37lmTzUbKOWVC6Pu9YR+8R4EM8nW
         quVQ==
X-Forwarded-Encrypted: i=1; AL+hErFMFQB57sGV9QBPi7Ap7lCREgApWh/me8DYvwjqkfdTHRvmYrSqpXTfYIv/ewFj0je3nlCv3m6qHK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLbsyu9gGtkIsX6kqORiwDfSud9FLIcv2NqPYNjsmjOGSq4wjI
	2Niu8ifQNajNWAc2HnNZp//uifs2shLrd2D4mhUFWqwEbUpNuMpwMn705TT9TntsLctwginQ/Ws
	I58OTnMldeEXkviw9qVtmCa5Tgh/o4GN3ZuHX2sT6Qb3fmuG0o41vUTWccFbfARs=
X-Gm-Gg: AZFdTZcr9pihDCMdIdYLyZHk40lpUCysXEzlaW/7B90fTKxIt1o9i4btuUz8EoBMwgb
	L5cnq4lcyinlMr3ixrNrd5J4tgAlrStZsKMFeFIqUTpIplrzi0m5F1osOsh6lhOme69ThLWr0ub
	rzO3Tty0cFsPx+J4CPRr0v0BUSlH8KhyXrkngygHhlV4rPi+tpr8DqoTGLxk/mN2SG4cjBpMMnU
	hvut2EzewsNzRihZ/QstiHRNpu+bWfv8+jFTEhZcXgbyunUTUDQgjsCvUzOrb0k8k4QMxG/302J
	E5JVyblIenLuq5CzJ5e/7/sg7Ngd1S2w2LuTgEgdyF7OOyZG8Y57hPw793DeKiT9/SEKc5PKwSJ
	6myPhSo4jh90Hlrn9Ss2vHVc2sa+G+mbxjuIlpbzWsCr2y6RJwaGykWiegBtkS2dIyi3LU6YrXN
	dWmdbBwl7YrWzD8IveX+Em7QjCHpvDALRu9n3M/WoLfio9X14GR5h+B9PVCPcUVcVJCgO6zaud6
	6Y=
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43272475ad.1.1797425724134;
        Wed, 16 Dec 2026 04:55:24 -0800 (PST)
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43271915ad.1.1797425723581;
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6be83sm2562158a12.16.2026.12.16.04.55.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Message-ID: <f62ed80a-3a88-457e-bd43-4b7d62712d76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:25:18 +0530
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
Subject: Re: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible
 for Monaco SA7255P
To: Krzysztof Kozlowski <krzk@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
 <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228a3c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: hj6H0BsjTQQ2bNRfD_lu2o51zP0_zzrQ
X-Proofpoint-ORIG-GUID: hj6H0BsjTQQ2bNRfD_lu2o51zP0_zzrQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX/Z26957AX0Q3
 RDAL09/y3GK20PhkOsynkQ+5fwUboht6p3gB63gGhl0r9xbWRO2zObvEB+joi1ELHtJ5js6UsCM
 cqjVSec+myJJKcd+Kzg5J2mwaG5ZXSUDtpFZZjMJjO6hZ4GgyIExGX/iguffFibKTuYUcrUIaPE
 8K08X9jwB/9dEilQQdth9FRmSlSWZfddNDYH6wuTe8gGMsJjsPJfexB91uEkUWfiQaoJ2jHYmfk
 mUjNPCayD4oFxmjCIfCrEWz2Xu8IgmBucJZ8Zk7WkOQGsA+p36kHZxmJJgXCHtrxirgeAIQX3Q3
 XOrVJUdGrMEIVnGHRMFLvewj4ye9tKk65YDVYOy4zI9dbo904SWwB9Au+hJLgdIK095eZDo8MF6
 g9U19YDB6QTVGsgRoZXq5mEw0P/HraSs70UQ77yeI/caKPjmAmtf0zmcDWnzfalocYVxGO+8AZl
 3k5X1WuqZf3xO6Bnvhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzXOwJqB4HrTA
 +5nMapiIlKOiFJ1gLUO6AJF69NCE+q76uVG+Za/2/qHiw0siHGQSbNQtuTlnCONr8nev8Hk3vie
 Q4oHL1DXz557Uq1MJBUXcKnGdcU1Dzw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Add compatible for SA7255P QUP GENI I2C controller, which is
>> compatible with SA8255P controller.
>>
> 
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
> Best regards,
> Krzysztof

