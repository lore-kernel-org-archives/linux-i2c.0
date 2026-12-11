Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966708;
	b=2o+Oe+KfBxRK2cSkW/t+BerH4zzJvDl66tJA8jiG6E6LM9M2fqoD3hoSb45u2KauAQhO
	 0vRm13Cidg6jBO4eDZjnr/5Kqtm2zdaji/0Qsx6UmY6Kd3YYv2ZvoxzNAhsw91dHgpMjE
	 qP10EBLtJoHiZyAVGuYJZdPWlf6fct3ua/e/Qn3HcyyTUDnn0WHtv7JGn4T6q6WWWnYwz
	 IOk7OhgJAvfVXByLMso4MMpXXN+sqEh71kKXJIdtbazFXHT5dHenb2+xAngPV4IeFnoqR
	 LCWGkOWqeV7Vea37JYL6Tdldjm7aPQnt6Cqdk5wL1Eb7XgSVlkXkG2A0Pv0HHRA0zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
	b=nurVyJenmzNkjWpKAQUvY+WY8frP9GX645vRNj1cGeS47USFuGCWemILV517lEeS7mKb
	 2kncuThpz+xnDv6YoKFx3xFsAJ2iBs6nT45hSLcD0Qsbpvg+lsC66LeYf+puqf1GAfWX1
	 dQDrLOOQqOwMErgVRHQ+bFJlGJU59IgC5CyVeA1cF6LiDfsmSDTxAPOqIa0++JS89eufq
	 xm1i2xYmhply1d8uSu7hJQsutOE3Axu9dh26ZDH7p0bhOhAEn++wIdNO44bEOWgoKCkRn
	 3ihGGXtsmEQ3R1zMvdVXb728TDBzPYgAujRJ7n2c7zIKWuoUKh64tC3nhrGjeFq+/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF165606A325
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF165606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uMZS943498
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=; b=D2eUbNnZPxyETeAD
	lhNOamL3quPCCs4oMlI5WxtPwO6S+nJOA24eknpbFqH7KjaKTVT+bN8Cc/WdE2+0
	KH+octedwbuvDdOcaAwyVjk/6r4M+FaNuq4mTXIvM0RfcqAKcto24dKAArYjHcBs
	7PZkMS0k3NyqVDgOB+awBg49AqbOJBm+CEFlb8SlcXKE9exjJKprD0+XKnVKbFHi
	NNk4siS3CxMLUKnvUMNq12a5OOL8rzXcGz4LTQz/RzjtQHx/GQCqLoRrfQyRkwJQ
	cPkmB2eaDEI9BgOn/j56/QBmJFlnnY/yi020PWx8KYcJGAanbhs6+DBbeeDx+AM+
	A8EPmw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4fvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 05:25:06 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so590558b3a.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966706; x=1797571506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=WEAeluYn+TbHShApUFpl2xFOT+WBmU/EG6GLGNdZl1LDYyRtR/X/Pb2mT2qpTxMZh5
         ynYKD3xECJYn0aM0piI5QlANbUpp1+Ft3WCrzWfZeuJ9picXuL6be2RYUC8x4bRoUn56
         HXy4rUFKT6MSbvD18ws0UK/bl39xy9FLRNRmBFFQbfV0/9GlVRTzYDA95N51yEn9ytDV
         l1UtNN9SqGVPTFaJnyGhS/Iv8fNbrjJ+3qSZ87X+U6MuC4kB0CS3uUCnv1U+zlcAfHJJ
         0tzQLD2eB/1154BHgyOFwfbk4gJ44XeDO33VAdRjcFlTm7pQXPFzUvXcezLf9eULbufp
         3Zfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966706; x=1797571506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=JJL8N+zpgrXvF/0AC5nen5cHo5c3WA6E4lQ8OdylVThEMaNYbA4H624/DdGWuRvdVg
         Gb7yaovAIW61MB1R5cfyl0n1ygMBJIBeP1o+nTp0iiFxt/Ll3kQpL3VX+lYMSE8GAcnU
         bZ6vNR+9XCrMC102p6oGdbCj8Oa5a1rT0raPTvgWyKDaDI3QHdEl0P1RsrGSSPwpLAR1
         o+O8B9pIl+mUXqefYvXn9GWICXiTfxArObS7rHEV6lCAUG17doMurPrK9/s2n+viKE5/
         D/WQuurn4yqOi0pknE1m+ZfEgihwjTL4651gkIpKnttHCKU9sYpVCsWyXonH5EgQSEDA
         +tTg==
X-Forwarded-Encrypted: i=1; AL+hErENA3ah6Innz5RpDxdISqHfCd2z/U8NKyhd5Wx172s4dTR8U1wQl9qKcSQ4xqVMLD4Q0r2LC9EADVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXHLV2wD+TShYcHliSIFJS5yfaAgKUQUNC0nMpwDbFhjwqQYNX
	9TIxZeiH4quTpri7NTZ092i06DWyew164meqT+gMjFlV1mKhSy0L29scdzG7UUSVHaa73saN3cn
	YVwSEqYgdC4w8Qbh0gM3hTlnJfQ2HD3BeJRLk36sKes28rl6dCaxG+M7kCfkeAUY=
X-Gm-Gg: AZFdTZcWBKGOsIyzYUBkP1khbfuwelwWpLIBB57dAJjHWT2g3kcow9u2hVNCVyda79q
	IvrPH5tB/Qv82z32pwLUe1F9Gi0xEbZPypD/3suTjFq6dgdQgHTORIlJTjSQtinGqnWbip3jJeY
	c3hMkGgKCp41Kt5GGyo/XSTOQDJKzA/2M6InMxoduYYZsN+TTDBtiJP9luR2KbeYgu2kgtZ5W4Y
	z6TH/Ugi7XETMuBkIYT+u7F9xyQohmcK3bv3RfYAGELctSWjdtHkkp7XONx/Cwft1H8jVVwivAO
	91SaRtEG6q8ifQwewRZTjWfwPBlMVPazSLsR5cI3LIp32p99EYFOzvPRg5E+ZXK60tdMeTJO2lu
	ayJYDzA1f3VukoRaF4H2NrZB2H+7ECkbxfgZlcl0Sd2Hk0rJ0gyHGu87WMlZvROBy+JSniIN2px
	1t
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174167a91.8.1796966706152;
        Thu, 10 Dec 2026 21:25:06 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174133a91.8.1796966705626;
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1513082a91.9.2026.12.10.21.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Message-ID: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:58 +0530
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX2HnAzgfUUbDX
 knkMV4bh+pxmCLaS2suxmOpPVnOznx79rbrgB6sO1+4AoSX2XmEjtynPiPR6Z5bBn0yad8SIFpS
 xCrs6R3nJEk3rcYhmVAD3sOUzDO/Prz6FNLiJIGuvCdsHxM5ey9cjvJMaU30CbeO2+EpyX7NtPt
 fHO/f0dW9BBHW1oBQq9NV4n42VqqYv/2E1tpocfSbnsl0pPcLsDiw7k8izdh+sYIAq52vUkmhDF
 4Mob6Tt5EdTHnFbguEKrwfKDRM3gXTLCPrwTd2BneKUs1J3q+xIvDuC2TZp8R/Dv1A9imsd8UeB
 f1OxQDo8hXZnxJlvm1/3KfWfE4DF1pxryAtE7zTbR/p8hEtg9TKsA59IW8rbFjBXI+ubkhAjKw0
 BtIxYYJeno/Ssalygl7+1UY9siuJbnnR/vmFOmLmS4f3GVTSAAnTFlujOojLpKH2xn57LK7+nHt
 v6UNOL3lDbINxJ1tggA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXw3wUsttp39HJ
 RzzE1jpsK4mc/UoGj6v5u/2YyYQjhXjxjQTTFiKQ7EUVEAUAyOKfBJmZ60VITmX+w+sCjxs9nUF
 3bj6EVsm4vvU4wJKmqdm9T866PpahgU=
X-Proofpoint-ORIG-GUID: -fHKIDIFhOQWyPu757Ep9vxtYkqahzwZ
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b8933 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=a84Z0TuvFgdpjECkbFUA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: -fHKIDIFhOQWyPu757Ep9vxtYkqahzwZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Hi Andi,

On 11-12-2026 03:23, Andi Shyti wrote:
> Hi Nihal,
> 
>> Hangxiang Ma (2):
>>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>>       phy: qcom-mipi-csi2: Add Hawi support
>>
>> Nihal Kumar Gupta (1):
>>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> I'm sorry for the very late reply. May I please ask you to rebase
> this series on top of the latest i2c/i2c.

Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.

The other two PHY patches conflict because they were rebased on linux-next,
which includes the KNP PHY patches.

Would it be easier for you to pick patch 1 from the existing series, or
should I resend only patch 1 rebased on i2c/i2c?
-- 
Regards,
Nihal Kumar Gupta

