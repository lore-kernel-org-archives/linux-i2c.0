Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326557;
	b=R18WWpIMvSw4owq96B9JgpZM6bJnEyKGfa52VbYIakD2VG9mnaGFU8vDi7cfYIn35rVe
	 9W9YloIXCetezzu76ugMZDqe1Fm0AOYgU4hlhXT9TxpnkLEp+t+MUFWlJJoKrqPMXQBDM
	 NxW+vpZcIv9HFBXlKy9xpnW2c7/I/HEL0Z51mJ4xRDvp7gUxkM219AHFZxWo+mQGzH8I6
	 2eNNtSEo+PmrGD6adhORI9hq+egTKkLY4ab4YRxQ7mOJ87SeXWrfKSd1BsRqnNAtusrBc
	 6V4yTTZzWYwLrXJKqlfbt936w9wnQmKSxv+39vDLHHSZQQczv7HvRiRyemDZv0sHAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
	b=G4i24J1g2zEbZVImGdVGwysDkLvseKnRd8k9tQOcF3o+74l1uRVgvE/nUg3yx5Pz/CGK
	 liD4MdPt2ZkS1QJDREypBp54L12K+vVPg3VMnpXxL3SUOk+kzcWxRCGaT0XSAoiCxarE7
	 s+1R999rk69rQ+VVVDAOWOUARaVLQdzlo4Sfev8qzM00MfDwOiBnDU69rphXBmuY6aFOJ
	 2FP7ETUD8Dv7s1z7gnfietNIr1dppCGDxqbFfi2EeSGSp350O7QBSG9lopdZ990eyMU+L
	 lbyRsisA2Xdi+CsbuuiP6kB+wCz/lFAAW9Kxqcotn4oCmJ+IHTtRzc5s8Jw37jiH39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3001606A321
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3001606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53F7Z144732
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=; b=auFXEF3h69oWH2AT
	HT2dm9twO9eiXNz+pKxWa+XWb1jOqavdhP/9RJMfxUccHzwwGlJCSrInmUmR6nbp
	IdAkz1yuQmR9itSZSzxFxbZbXYGIg3TvQmbeJVwlorRuVg0b3Qo81Dzgs0/YaapB
	gtDxS7KX/ZZ4oiMBhVN1FX3jw2CY8VuFUKNvuVAfmpbCXfKcZwn6QT9FN3Y0/mcK
	hDmTKcazOyqmiREYrNh/o1OZQFYtonFAJm542zb9xB9NSoxyKa7UskNk8OZw9UwS
	4PN27ji+GbUxS0VpXa1Fn0d5gAc0wslbUE8uz+huAR1PFqMinBL5xtd+M3mvHGoo
	jO9P4w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh0xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e7acf45aso8486356d6.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326555; x=1797931355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=VtwYVMdgsuKiaJouRY5y6VWUA6+k1m33Toe3MTtSZkdSJdR54ayMjV+IFN5F4ewJtU
         BIeL3pj62LnAlJA49tYdPTPBGPGfHnHHYw8YblMh3alqkDxGF+on993LoELjBoaaF1/g
         O49vJ99bLfXYmLe5VidJk7yCrJdanJ0zX7BeNZjSzz7x3h7shE6aNyfolzyc7H7BS1pE
         gHfpz9NczwrtdOJHSSiZqJqArsIt+cIVMddA0RvW6br+qFV+EppOaos1uvnN7f36YuKf
         IRWcd+c8IXg4Kn/DaxJ8YJZwhBnlLlV6tGttaCdjar1zDf1glmz1QinkhkkXY9Ic2q73
         vXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326555; x=1797931355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=lNuvzDRfbrWoNJZp51x5kU8tY8t7BzB2geQLgLPszPUxEa73vPVV2RNwJomMMA+Hcq
         gzyYS1NeMwaXRMBbNsBuNG47yRa7SdghtyHe8x3LD2NOi99Qy7fABO5+AVvDEgld0MUz
         Ookn8o9jL70sMN44IRo/HCogRoSYkn3AwLiHvHqedLkvtq3BWzBEU65yCbSVfY8YNLVs
         Be7Mg9a0I/5PN4VNn4rJymywtNoLmh81YCLYELGin/5f7tJXOx6nQfCdwxtiMIBz+tKG
         rkdQtVDUl/TtD3aFc52lAKbQrCmFYWudHzu9V4tMGU4sgX4QDhHHWcamZ2iGbzOG1pef
         Yw3g==
X-Forwarded-Encrypted: i=1; AL+hErE/qZD46u17n7ndq6jIMJZZywW5H8J2kIBsPEUk7P6KHiesmiNbw7yofuP4cjuzxehw2DDRbsjsBsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFufGgl8phbm7V+eZCGBRi0TDOs8DeU6CFv7LkISmX20Vm/57yK
	3OUTa+LYFhYl/5dccxclXmdyEIAaKsi2PRu65EUQO+79JGoSIYRyVqVzLCWRsYoXKNtFbyTigRL
	5tIaqe+edSEZivTnCmzLxa9/yDCX9XEA1WlkH1Qu69jdG+exnM3yXWljtP82WIAnhG9kszH+Q1A
	==
X-Gm-Gg: AZFdTZd/HElcVX29xrb5n7o0xiRmIutHiDoXhxuwNGMfsj0cxaFhy78Z0X/drE7lutR
	1ZpbmujlSZb3v18W/F0rAjvEcI/8/v4KRLXgswNZGXQaAcQ/HIo6htZKLzdIW90OuxTR//wNwQr
	7ChnpGGZIlC8bXneusLqvLgCoDSRZN+YYDeXrS+Njedma8plVzfvlM9i0eXWHVav2nLpuFXx40B
	11al4Vvecb2oZNiN9zkyYADxOnqHUBuPBqr67r2jP+mW1TfjELO05e0Mm1KNLarDpYorXI0ufCM
	YhDK9cnJUqT0jSOpyp7QRlaGLWhlA6xyjmJJSpUlBrrJVH5yTS7HvtM5KVXLcScSelDfq46RyBZ
	qVHG9hhE9SYyTQSjAuCi4MPJFYBVQYxF8uerB+6vmca23tSYpCLxR2rlMA8RhOTZkpxYjLGylVk
	orWw/YJstZHJsHxLspuTBxuOW4QitVIes7ww==
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109576d6.21.1797326554954;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109286d6.21.1797326554396;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a3f197sm6728776d6.27.2026.12.15.01.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <7dc23e92-32cb-409b-95b5-47148d5f7efc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:22:26 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lee Jones
 <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QH1qWG5rMNFW1kgJXwmTkwOKKzXwVbhj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX8rS4AvEImMGN
 eAuWPuP1ntGeA6sve+ewD7pqfzoQrNtsJEyyIGelkn0r3IvnVdRBQx7tv7lPIJdeY88eqb3HkEU
 EgP72kvpgeb9iW1IaRhuxeD1gIR/VSpr9b3V7dC4RGTARK8RZBKbBuMwsxJaVO/fv+fnuqegPBH
 yNz6WSuqKBLMRVgWM9kV8e+ncWcXvjAiI28wPk3fVLA9zkzDdxEr2dl6Z1PrSbIakP8p5yIt9+P
 p7bKEpYJSbcoWN3ohaOaXyo1j0zANt7pZQxucEyIpK3qZ+pxGUidWZ4pq5j6wslCFsHY+63ysAF
 OqaUC6W0nGLedz8CXJAz6zOPrcocfPCy9fBUndqxHkdXQ5X3m568Bljw875Ih6WAxFvTletmeea
 cZRlu5/6YGmeJ2401jmEs1woFwOQWO57ZmcwpBUa1A/5ITryAfrZYxcUYKl6E+eIZO7edvcIW9T
 rfm9LJZsFB6eewus15Q==
X-Proofpoint-ORIG-GUID: QH1qWG5rMNFW1kgJXwmTkwOKKzXwVbhj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/46LM5+xgS/N
 ixXrUKjkhzY0hrxqYYatmVL/mWD2XXr3UCy0R11L2tPXDcH97twK+wc+yk9qTLLD4QtOl5kcpga
 N5EMrbONyQQxVFnNrM9kkJ6eBUgBOuI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2106db cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SgoanK2AN2gc5uhRNOcA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037


Hi Konrad,
On 12/11/2026 10:18 PM, Konrad Dybcio wrote:
> On 11/5/26 12:10 PM, Wenmeng Liu wrote:
>> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
>> CCI I2C ports are routed to the CCU, and the CCU output mux must select
>> the CCI before it can be used.
> 
> I think it would be useful to explain what a CCU is here
> 
> Konrad

Sure, I will add to the cover letter.

Thanks,
Wenmeng
