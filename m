Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246394;
	b=ySMAwCWPlYL6ppf1c74bGCCwORuzrn83E4sO/tcyzuB8Vb1wH6XdjJevVVCJJIY7aU3h
	 +35+4coQh+R23uNHV52prSoI57hIU+rv/gp2DmaNCm2+WQwfw9yV2msLGQ3yxaEocPSoi
	 7Jo4YA2MA/Imd6SCSnkI4L1gNaazsZDkk3hcVHI8rJ11PICKlMKzCYAVZQjSh9OnZr1DB
	 rvdXqCGW3JVt01oJy/242TbQaycZ7cazRNYDP58L6BTa2KFPOe5aLF6xljFYxCGMUECTy
	 WPCYcp0jk2cro04dg/xkLSVBRxIXJAHl8gHzTMpKTMEFmjWAzzAi1jKJ5eGClmMQ9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
	b=e3ocEJU1xInlHE3AC6BjSBby13sb7PPVv+m4076rqaqlG1+di6aGxiz6tO34blXJvaCa
	 pdOWy3tKqazKNWn08K49fYbBeKHyxzsqCEoZq4g/8DmGNwWjipuFWGQZUdcNeGVIrRsNd
	 3FeDPdU2AW6cCGVA86Bgb3UqRYpYFZkTuBEp+E/2iSFJDjv+pWdfe4qmeSMFY1nDPI0lR
	 EGJ7Wu6m7CdKteKN5Ro6aItlOJ0vUw23AlS1J3TqfgD0cOS2Uzel1TywaFNmLrM7fT+e6
	 qQGP8vKm0sy47iWLyHiILGcvaZmY5UwWlieeTsfAPgB7tvmZ9n8NjwdPwsW+DG3s+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YTPi/01C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+a8Vona;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5EC606A329
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTPi/01C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+a8Vona
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3Z701047272
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:06:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=; b=YTPi/01Cat36S3/S
	MFkx5S6WFDPu2zSbE32sEsYU7CEHjQp7NrQaWd6mHYZooeDC7BTQk9+4MVO1NdBT
	DAM0GqIAuGM5fPgniVrvmjsHSYgjqV27mImFvS1tU0WfdiiMCxYENIE7dIE4bHdT
	U/tl/IPO+KeItR/AtNYJ3FQmif5dSXSRulMlOhszO71kHXDSN7yRKX1dcEvUHNFI
	nn04ufYXs8dSwZnMe0GGpQbynN1/hDp87xPPe4YBYadifmi1hlzAIJwEz4NW5klV
	6JeKumJBGCtM9CNPMTr/8PazqY3tfvghAgrSTTTyuhRI5NxlL+vXk6ROPNBeC3rw
	k4ftvA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr09t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:06:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c97957d83bso68682e0c.0
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 03:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246392; x=1797851192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
        b=b+a8Vona/qJS3h+YFYa1ExMq12NxrKP4hEMCSxMVlBfFTG6M9O87n1HK9/QrRKoS0f
         +gk4piXy4iP4CXSyFNw4gx7xfun57bZTJJao+dGSoLD0/RgbegnchHU7ZdPopiGPTtDz
         K50091PH6Bh0BzzC54x2N+daFn4fKTuhcFHMJAQ9lLJugeDQ11yMiGtOsDQzXt5VNeWj
         eJkj0gn82FNUYkN3i3FoXNLJfZsGORYwsA9EAOmVI+fSWKBLIphjVj9PleGL28anKcx7
         yMxKW08tuLmPcn6zZK7tE4bhdATih6fgioEzOZygCdRiSUew99ajlgyFMsnb6Ns6JRsO
         zU/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246392; x=1797851192;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
        b=foGgi0vFM+9IA9SO6++Gww/g+zVA+Bdj6unfRSc7rHFVJkvXnXoLcOpiYpuT/UXdU2
         VXL+/fVqkntEaWoI9mFDcmn80KipSEIa/P7YuzOjhq+4CS3mAuq+PjMfageugrxrspuM
         ll0kxd5dRY/PARIgytYY8JL/wGWBtF3j2vijHUu3NbeucnkRLZtMaY2oP17gEMXS9Twv
         dpirR1vn3xeFn/VZD80j49Vl4V2AO7S9t22IuWKkOOSaPw3MWPsIC4Gy4RazZCyPbT4j
         pvagfIBlIHxjZIxg6sy1j4der7ZYTNLtmSCDA8vIDr6cd7AzjpzqZPdkLOQdtl+vj/C4
         AHlQ==
X-Gm-Message-State: AB4q+uFz9l3bpKh/3otL+0OYzrXfhPdFOzK2l6mIbo521gDOIBE8L67q
	017UzQraBJiorMkF/naJvZ/eHEIICyMdEKHs2iTlOo1aURQy5Rgz+Waizkqfp5lYZUy1SerpPg4
	40xnvtQ6YgQNCVP3rbIZezdvdOP7gMJXWZeQ68FN19eZfKHQiydaulcRxgFLXqaU=
X-Gm-Gg: AZFdTZdYAslHSVncKzZKzrhNfDEthCC1TUdR2asbtLOJWBfSErFTnauF30rGGeNkUYm
	2QuNB4C5WGV50DoIBgQeZPMoeXIloAIyUwwFTWc9SkcbVLvkWvAkWvNN3ftqgahs4hX7JjbKypk
	t/0LUholZy08VR7TwdAslHBniOcEyRKYrWRAbmaXG5MnJ2UAoPcMUIGLVmhaPLDFz5kPJkVWUm7
	FlmZRNmlyShAZ16umy2ss4S+A34kcDAIaYXEvfQWsO80ku1zsuBm7n5E0tQBXeXa1N/v/RPIe1A
	RaVc2CY/HxKTzpp0B+0qKWSv2CpD5OEyaeCbgHLtZ+R4ynH6TCHCTw4QXfdFHeYOw9C+l2CzCEg
	vRSBJNNTJyBaMZGPPn1M5E9zRankO4LzAMmZqGj2z7R356VUt+OD7rYJlgKB4E+UHkNhpsDU=
X-Received: by 2002:a05:6122:815:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f17ca3538emr3261805e0c.4.1797246391871;
        Mon, 14 Dec 2026 03:06:31 -0800 (PST)
X-Received: by 2002:a05:6122:815:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f17ca3538emr3261785e0c.4.1797246391422;
        Mon, 14 Dec 2026 03:06:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56018074cesm163978766b.79.2026.12.14.03.06.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:06:30 -0800 (PST)
Message-ID: <b7fd43a7-f60b-4391-9cb4-f8e43c8942d5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:06:28 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX7a3RCLhA7Cyu
 aDWAqmQN6rbJgtDfm+mMRXqjsVL6fV45Q8iWRaYc5kpr5sQFlCQUhpzH6k9v41gocR9Fb77YDW6
 Siv9hkfajOG2ezh3HQzYNlPIuCkfLSzyGdAk70NchcXzBUqVBefmbsXzUtXpsQDF8piY91xehIR
 LXBsgwUiixy05II7kniU8Szhh2aHiqFP3o2vERdnAUCEwSnmEZls+Mq+LBJC1AlLfWKQ3hCudQV
 hbKG0ZI95xg1veqqppbDjbLCV7yaob9kwoZfD/xkU6LgpMkDL0ShwUQBUoqpTV0Q4EJy7ZtbylW
 lXF+PFlRlg/YanRI6jQxV/HKdjwoAHakIjO4Y/qcjSxw7cfEpcbJQ4ecbTX7QsrdDWyuLdZyOdj
 LeBwXtpgPjE2Rnb9cWy5oLItiqufhqnwkpX5kwBlmZTyZwkV1Q7fOWsWxbJ7EBnhd3wrySlJ7d8
 zaprlPXD9402XnNxTWQ==
X-Proofpoint-GUID: cFyYw6zlPnvFXndwlYObj9dAzJpmUbxx
X-Proofpoint-ORIG-GUID: cFyYw6zlPnvFXndwlYObj9dAzJpmUbxx
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcdb8 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DNz-IBaXRLkq0BLZuBkA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1/Z2mzr5vqpI
 OUkA66uyVUf7/fEDUyP/JxHz8U1ONo726SGyux6M/FXoLJQku+cIojKKtAFvyu75Y+G/CQ08amh
 w30ZeRn/Tau0E7Sl5TwWw9DFLOzlKPE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 3:16 PM, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo and must not fall through the clk
> disabling.
> 
> With CONFIG_PM=n there is no such cleanup, as
> devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
> on for the lifetime of the device, so the error path still has to disable
> them itself.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

I feel slightly uncomfortable thinking about anyone running
CONFIG_PM=n..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
