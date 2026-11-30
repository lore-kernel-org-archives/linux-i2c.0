Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042642;
	b=yA93bTUKPad0ran+3WEQRxM0JxVb/JyboFx6Q4zVTeFRgBVjyHHS/nV36Ye6FD8zL95E
	 HJA0muYPdFcj3vc6YYmQUZ+7fX8uHhNzSCA7tdVoUvki0REUIDnijYKfhkeBfCoCe5Dea
	 T/rMu5YoDRYyLstyX5kqzqGzondDK7XPYapFfUR5BgtpwvxckHJZZRQOMKvcPCK7AzTzE
	 xErwzEzWmJNHtxTw4ONeHfhfJ49Amwqx1o86pE6bfe3GhzGW7ajwiaoekTkB87xfzCtLz
	 dl54HkYvxY89ZDrPI8B3APh6HebteNWzMP7HP9stDGaylJyrygZcUisLYx+HHM8UgYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
	b=Kt1nDFaEgO7/WK+1dEXDny5prH4xOKs7MpuwWx5lOQJgj+scuvYbvMVl7pv6vZGTR0bO
	 j7HWqLeGSM9eN6WZfzGkTAhRTVlT1OJACijNLkiP7Y/bDueEh6g706/1CXOWG6B+EgzkD
	 o2NmW50iruzmQ5tntdsUod3uMPbCmdpH1hQxGG/YPgOtNpxb5eKqEB5pS6u9KShGk5Yg3
	 3i0hY134qtW3lTV0TOBZ6t4OLwdUko6f4v0Wy70HRSscwls3u/SuceNpe42xbttCHq/YJ
	 FF0Hm3v9jkHI4Ooe5OE9XD/+J9bTIWa8JB18Xs9KUMrgS47A8UT+NM50WwmSjxWjQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3402A606A31C
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3402A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0h52004036
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=; b=KoB4BsxIp8T6ybxM
	sObYD6YloI9eyofSl3pHOTERF6j9FbrNbGH55hBz9ilrX/hZrbSv4tAPn1P/eHSd
	Eyx+JCPzoWugo4035O3U/KUoBKwgXOBUTjTyTHp3XE7Z/919ZqLyuSLhyr9mZwjg
	YfjKefj5mVIa9eQCJWA5MWBZqhTgVNKBXzTB/n1kM6TKel/A5N0CikJ+/pp0xBb+
	PZoIoXKUX/3c+A3oXzaLXNkyPe3CUlA3NNQ5IcZYXGBjyUOR2xAgmkK7/wSNFBvb
	w7BdKP9Kl9Q2/ygTz+6YVZkvsnjuuLPwJizQ7Fw+59aKadTUXetRZ5E7XQTiA+Dv
	IcsF1Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hc57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so34599071cf.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042639; x=1796647439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=Ub9DQiOYEdxlc8qoz8IiAuutqAo2FWudC+Fn1bFYMGYM+z5/Fp6LGEP6DKCFNLO8mR
         FMSg/qJNYxc0Ez78Ovbk5JRPIwqD9aO3WWueLPk38Jc1N4GpL25S6Ij94a4ZVgqoCgnx
         y8FmrHGXBJsR3X4O4a7Ns+zpCy9B03UcoKJLGj5QoNHd5C7A2P2gSXH2c52pHtnU1YN4
         qhrGisT4EDRv37ZSN07+kv1BNFwhHcA1QM1vpSCJz04M/7hPso4yxJ+Bx/eb4xaGMTCn
         yN4Zscjdauuh89Avyy0/PDcxbrQVR/XmTlJeTWe2vU5qPqR7v2CveeudVN/TuPEov0YP
         aWJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042639; x=1796647439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=C2DL0OHkQLx4jNgjeYgrw3i0m5dtRsxJBjj0Fsy+ailzFebzwDNPkfxwvce2k/w1ix
         nFD7Ilb8ZKX8Si31PlOZLBxuEPmrymv66x/rEJAA0o4G5Eiw9jA1Lu/njk+08SMizcCr
         Ca/7CO69X9O+YZGPa6I83ntTSzIa5k/eAS2wEWV75Tm0xUASWfwCNHtzxBZrgfRpBOGr
         y2QC13p1ONNkuM3N56n/I/z7ML2anIuIyhlXs52EU2OC7tspAJP2jND+EDHBuylNGYM/
         92kOBjdA4JITkeVnSiAIQJ3zu4Pc4llnKwQWWuZ6LEkxaaqokLiPQ449ouwvtZNQoJUW
         vOaw==
X-Gm-Message-State: APuU4Z+J0ppccxhEHpTJcvIiy3p4nGRmYZFO4VyQQW5goEw2u2284Fmt
	dlHpfnfnyqJfo1c0UAqjXSDBSyA4skQxxak//5QedOfxISrHOGaJSuaTcc3mG0pExHVsjrooEcr
	aQtM4KYGhmR/746SOKu85IFLYo8bBcTAOm/0ym7oI6eiPRfx0HIWwXo95D74/OrU=
X-Gm-Gg: AZFdTZfLB9jGt/VcTidV73vkYEVnxQTVhoam4C4aM+/NH43hHWhNUTaSnfKypQSGcE8
	VolrCvDBSeMyDtj/VpMPkU/c+fQyfBDheLolztdMr9XgP22WaRQfVB5jZvVIPwuSlbqmTMzD2kk
	vKM3QYdIwMmBjgwSQcfNsjqN9l3M/XpPfAGvm12WWe/VV6RbxptKEB1fvcxgbxuKrvEYdIocvTy
	VDI4E2lloOO8mUNi7CI5qbiHgdEp9fn//43GmqZ7nOdDhS/YIU91CRTFcYCfX7aqi60Bx9hBXmv
	h+oddVqJqx0U00cG5DifQ9RbszABbSioIqwtjDlutmj5xw/xj/fP9QUjsKLna26YHZ07h07ofdK
	0p+7mUnx/sdsNjYYIXo38NqcSJK1uKBqNHOEVhW1Efu5VwL8NT2CwQFf93oEC27KHxD3EpyA=
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339928991cf.1.1796042639373;
        Mon, 30 Nov 2026 04:43:59 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339928611cf.1.1796042638946;
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bd3sm8337798e87.27.2026.11.30.04.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Message-ID: <c3942d2a-9104-430d-80ae-b9ee865ad263@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:43:55 +0100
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
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NNj-zmfsO9SOQqbTy6PE0Jk3dZVA9ngV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX0lrlf+eASrVU
 udABjW93Wk8UYTTrxNdMDGgDVgov8JLhOBQG5HU72v0xa6LdcajelP4iUWsIX4++1/0Z+N+KoCL
 bL/9HI/K02KKFnFCOQL4t7wHv3uGeTk=
X-Proofpoint-GUID: NNj-zmfsO9SOQqbTy6PE0Jk3dZVA9ngV
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6f90 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX18jAWNl90HuF
 EQvEuv2QpE+366bEuKH4PgpJJ02PRIlMTSlXt0+SmJSloyGe1PLQDvb/iSDozOkGMcxGdSffWX3
 9khpcg0TVAvsjR+LsWXRG2UxwzPNh2C8suIB1hKDZtyfdm64hxHKY5eBVCvfK4nNQN8fDiWluz5
 v4o5JEiJHf0bggbpWp2fe8ePJ2XZmNNFX5W7BMdrocI3IXna0IOrS8LCcOhZeJXUvp0NnT83UUl
 7HuNRqxsQ+uP2VR0DH4JSZhHZQ2VyGVc+r9WplEC8izVNnnq4GlzhgNMaWTQE+P3574l7Zxrzea
 QGV9DuYROna8cMdNGjcA3ZwW55h1g2RTlZ8N+1yVtEGKs5c/6VjMR21ew6u0pqwtYtIOmVkTMDn
 caCpeZ0J6boMTssmO+/iMIi2VgTFZH3GDcSpJpidaAXJoRn8ae7Ub0U2uM2KcDJhXnwN32Nhbej
 x/Cu1fvW3JMyUv4jt4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo, so return directly rather than
> falling through an unbalanced clk disabling.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")

gotta love fixing the fix! :D

> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
