Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808981;
	b=JjmvRMNoK6cGGfbQ5/XK1BMMMZwfcMmBdQGpBnzL7XnCJF6pzwgN1+Cie1YFvY8iVsRT
	 nyOh2vapMLLHPi3k3kT+Jd8NSMRpybUDSRvA3IioTtr2AFCHdzSqlgYizX39jiAMsumlE
	 CUknRzvo6qDYUlr3OQ66ZpeTUl0BfF5gKtj+EtqyjOFOyIbhtdxESqfd4ZGXuHi/XJ8p7
	 s2iHh33OzLGNTrJiW4KAXsBJtFrwk0tzbJDa0EB+BbB0FGcZykPeCUL+t9aPWm9n0Lmbf
	 q1Io2xVpO099y24BPBK9Vemj7Of2ZYF2xb+LA9cDRki870HjZxGn3aiOta5Yl0iOWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
	b=5aJUEkBclc2YaslOUgFyU7DBkls0iZ68VbECxdvXoXLIUiD/T8qr7JI3F0N0TIU/XYvg
	 Th0X8LEezk0I0Id2gwGcjVy+GTe1uoyAYNHG1bTOw3w12OXrs3yH5LwVJWc3oQXayGoJC
	 0kdLW9LFSrE5EhafXLrJrnPPc6H9pkTeOxWjNh0a1qmlEcNrbqKpYoaJD7Uyg/dYnvEAD
	 ObmbkS3V1aiw8hES+RGTHEZre4kMNSi8B3SdB4prWGrmWdYlBH0uwFQY3OlYHhO+zLziw
	 Mb8dpk41+EmnWulNW2S6AaC34aLwqxW3FYYTp4UBV0z2dJyIs2w+Tj5Egeygth6pNXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GEuOpjLb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f563M3z9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892F2606A32F
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 09:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GEuOpjLb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f563M3z9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aA701842211
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 09:36:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=; b=GEuOpjLblrVlkLDY
	/grTKGYHz57DQv8YcVy+RHOf8IYzKW9Kny7lHdYo7iRg3WlehAlClaTx7fx89mF+
	9rMM8kQQEcbQxJFshqVPe3pdTS/bGDlfcTeBrznVD8sVmPurrWtZN8F+L6ugLOFn
	K1z/FMWwayiXkvm3r6AwLKSm4nsDWYT8IcHgkaX2X8Jvqp7fzCWuOrxT1IKkUUQX
	MbMwowy3ade3L2+ovK+5kRPFwMYY31wTEjnpcOydjcvXwlCxTJeUzQ1MXZYqj6aZ
	SR1zOUmhL6dSonmQGOJswUtSQGhQ9w+X7Ak58yTmcbvlpKuJ4WTp0aAu4FgbROwf
	KP4RZQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchhf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 09:36:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso731834a91.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 01:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808978; x=1797413778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
        b=f563M3z97ZjaT+4Fm92Cqz1b656IvNq118FmRVn/TPz6CwWPaS8h7mdiH1a8F/bd8C
         RK3h4U0jhCnHMqBwqaXYnWO10wfw2McxKC6RMuqYEwGRDpTSbNHDXtAx6ZC5ju2/Hec+
         1r4mB7eyi5+O/lnIG2/pk3rHMYNEo/pmnyrEk9z0QRnOyGKDrltyc6nqBHJItAHpE16L
         no3NdgNN57zRd7mzARtHWPzSphDONE4ABq3bLhggOTVDv5/VssaM8YoVAyolWwX5bFWj
         B8aEu10ScL1GDcfNUkDYyht8j9MpqjWEJnLJJvz4hzvDwQ7pW2VhZQWDrtyuTj/8MQlX
         CfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808978; x=1797413778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
        b=dcSLpSw4SvYNbV4MLF4gC0UYvvRi7LR1qov+G8zRdZksIWiN/6uS2tj+wTfTlmoK9C
         1Z0pid4LyuVEV03dOSfMMXTlT/qbPJ9/rpYAmPwjxzXVgaVW/cGiECbYjUIV2RmJbnQf
         b6rfwug2drCCEjjdRRfp0BSYmOmghxHL7JgBKIc7uNr+/948CKq41K/s0KVD2/c8Qg85
         2Pe0+YyRbuwRkSE/LfgxHUESeyAKXGenT82pEN0ChCbIpuTCgFKWWhekUTbOYTA2fT1u
         aa0STBUutvn5qrLu92uH1fbo9NAJZHWiDFcVpz+PyquRadGWxtW1fkQrnXS/w/jHdeFy
         +/rg==
X-Forwarded-Encrypted: i=1; AL+hErFvy2tlIsBEDH9T6QzChJ/g6i/mwMAusmNbUfppeqnHEl4PDS/RQ/GIYkD6Iihog+PODiHLxRRNoOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWKVt62g4Ga1Xf700W+KpGhi5ZkLaOWap7XXHCZT4CAB+DHReg
	DZIwcad/fA9AuAgzQqAUxtzHRzGuUegPULi9Wc+qyI/k7+SSpI0iuS24DSXzHIb4ncmbEKRXXrm
	tKGv01OnvJW1xDhqSq2XQEftgdGyZi2/gihVnsdhN5dgwrSRTIXqVI0dNicDKB5I=
X-Gm-Gg: AZFdTZdcBGqHcURbgpgbvS7xjO9w+3FBG034D94TljHuaZyAYjnUnKlXgDQ2JoKT8UU
	Lt9Z5RJKUbMDV90uKsBuM3ApRFqUQtBXXki9fdSqz8mwgloaynzSE5N7dLi1e63OGIZ6b+FPTqv
	eO8jMRZkSN34G3/eXi0o/4qCsSdXKFlXI+NByGLDAp4l2a0aiTAnMk9b5WzC6ka6dAe5mjVR8NY
	FGal7hPpjf4xxZMTuVk/NvprLOb7XZ5KYRgHMULS/4w4hj+zUfSu61yMm48yjcNTmNMQ0Bfokjd
	031y0QaOtWhDld5VcDxW2V4DHj0NWfHiBPDFVmksME5XyGeRVDlbwe5DnVTjTCrpQ9sUHuue+Bt
	jtyzBJrnySB8T+YdKiAiRTL2T0Fg2KZTL0n/v9+tiivIRGEF36yMHnBJY8pZRqaTyrVvKN/7ziS
	g8Ax1F
X-Received: by 2002:a17:90b:3bc3:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b86f30a653mr2514869a91.10.1796808978351;
        Wed, 09 Dec 2026 01:36:18 -0800 (PST)
X-Received: by 2002:a17:90b:3bc3:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b86f30a653mr2514860a91.10.1796808977830;
        Wed, 09 Dec 2026 01:36:17 -0800 (PST)
Received: from [10.217.218.20] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cc0d1sm1411751a91.4.2026.12.09.01.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:17 -0800 (PST)
Message-ID: <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:06:13 +0530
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
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _JRXNflgFHv6pzrNGjsF1sFa9jjvdclx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX3H/4uzqahy3H
 ztFwZ5bjVL3Y55bi8/l0RBFac0Z3yUAz6DmXFdRb/BrDad7WtoXkL0K/z/SwJLMBONnyXajV7gd
 WKWzlEoUPZYFb3GVcPCwyTpsZyrvwhY=
X-Proofpoint-GUID: _JRXNflgFHv6pzrNGjsF1sFa9jjvdclx
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b192113 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NHw9Vugk5womXUklIAEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX9bb+SXnPPa3s
 wt6xAwMAFXY+1ipoxBUFQRSDYHLspL0O1WXibCiXqXPANzflRaUf77ZGMHviyBjcMiKcXpcPGaV
 dzqcqhcp2A6tJ8ooQY31WylRc41+If7OvtUbvVyPy/KiS6ve2m6AZ2DO2qB/Dklrlm+kbkzB6Ei
 XzeYOQnW/dO4+AlEC5yb4qHe/OG5Cn25TinEpEm6a7oPFpom0S6hAKAjUTdiySHqNyoZV+t8xcU
 AgGVIVZ8G4If0kybvOMWeeXQM5iTBo3QN6G7mNQ5n9NlqpkNzWLvLTW+/tjHnu2EYOGlFz8CtAR
 G7hJ8Un/FtOwIdzcYA0Sz2NUZmAUeDZyMCS6TLTx5Bu7FXZh3h9Kvl+71nBVk/A6NWDTl1qPXvm
 qAm8hxOxpLh7xUMzsXJKO3sJzvYYtsGNUXFltAFDk39Mhv6gJeYzQzhO/rqOejDPxw46ufC9yP0
 afxgPn60RXg4zinSJ9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035



On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
> On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
>>
>> On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
>>> gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
>>> This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
>>> fail, and the requested frequency is assumed as 19.2MHz.
>>>
>>> To avoid this allow for a +/- delta in the rate comparison.
>>
>> By How much ?
> 
> In my case it was '1' (i.e. 31999999 Hz).
> 
It should still pick up nearest one right ? which is 32MHz.

This 1Hz can be an obvious measurement issue also OR deviation too. And 
more is possible.

Should this be fixed by clock API ?

>>
>>>
>>> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>>> ---[...]
