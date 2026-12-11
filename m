Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998606;
	b=Jk6Ae/PQJaIVhSTycXwdlmq3KmyoYkmgP3OqP4MiHQTxehnRIFxR46VFMEi/XuZcJWLS
	 lApLEqwTs5dmwsBQHhT7tSgmq9tzoQBOjhFo7dUpdTvogyCxLNpz7puWAh67FdKlGE4Uv
	 9ZvT7hzaS3g+QBXb56o56JfiOza7rkFMwfx8RwZufYG+lX0LkCdH3X5Syxc+/1Z9NTbzf
	 wOFIMx70ZV2jhXj5rYvG8vEbhywS7e5bop/XpiDIKtKPJfAweyD+2uOT4bsTkRg1dD8vP
	 m3iYIFZJT3i+i4lHldDsRNRcHkbLL734jI8Y0eXTkW86uegviFsBFj52+1l95w3wEnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
	b=p7e1t+M2ypRx5Id0OYtkkU0XxwDZyolq8+s2AA0hxIiByRzD+U+0xjKK12cONOSqAbBi
	 ywRRIz9vG3Du3EiojdGxfcTMSYc68UoDr+3nA0JPCwxrN5Fyp1DZ44hJa+5daFLYgUmH2
	 QoL0q21MKoBVP85eJuAWNG2s0NOliZdT7xMpfc/QbrwcN20y26AL31nFCm2puMUNgcFqF
	 Y62eA1dcCRPZ16SGJTEBi9F/oHdddvpigm+O4llo7LzvJX16CZzc3L4p3VhY2YqWJ5Ueo
	 pwb2cjNB0GMQz54256IviWK+UTX2k+znS9mt1KbKNCLoeFXYuEehkrbho+0IXOP18vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97489606A325
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97489606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p59N1483842
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=; b=WKSpkbWTCUQ7K2gB
	k9wOojIabG32j3X+n9JAuywaZyKPKHaaSEjD2SON+mlYy6TqDWm22XkPo9XGmbwZ
	qfd48tfYVDI2Q8TnQd+rUXX3Z7mOloonildImlQG8V2E7i2nTciELX4lQjQCA/2A
	5HebtLxpkwjSyn2RYdBMRgwB/3l45vESvSFdtz7A8pKfqd9NhpWgzp7I9ozoZQvP
	OZPM8sGad6z/y9US4LAZviiQFLGxKEqFY0W9W9U2DEdcR+FTtpgshb1t6jbOxTFl
	TwBGwmWg+QfeAyl9zgLwLjSuX5EXIV87d246BoNEwyBcQ/eLEo96GC1Vdyw7FhZB
	ooOuUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhkdv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc3a482af7so739403137.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998604; x=1797603404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=ZQtAHR5D7tG2i+TZCi55rHAo9Sp6XwXSA2eI0IHQnOyJear4tGkh/P+/MoSUTl+TEg
         Su+TzucWpRt6ruDw9IEAXgjXmP2Ns10I3vnl7II3yfdvFmGna2jdhWppqsxKFVnyPkmg
         l0i2kFWMZEIbFxa5UF8WISkogt2yGCTfFGbZX2e9H6cvrvEDe5XkOJxsOWG/M0w07Yna
         8KoY8TtDv9vRKruLMTqTUxUGPp7QtLi/VoCeT6WCS9KHIxv8/iz6IHm5b3mhhsxpp4a8
         wTU/1cOrhkSRdeYHU/Yk5NUIJU5Ma9tlbTm7Mrhzk9Y1qTYXvRKF9vLy5XL5UiQ4E+Nc
         BJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998604; x=1797603404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=I71BE73uXn6G+zr/k/bjkUBZejVKpiVMCulPZY5o5Q1icn6AS1A95p5bIyjgm0g7dS
         nysi1UfzIH2hyuiJJT9CSUmrY0iShNomxCFQA7PLYsJXHCcRtrdjxoSIu0VaEVIJHBKD
         ihCngE7EOWNbcwaa84hjkNInV++k4vbGLBtMAC5bDVyFUaDF8IfT2bQozbW4BJGkdg/6
         GjYMAZRLleUGCXiNWJCmsCM9AvxzteetF3vLG6KXDx95bPWjYyLTe8woXTNbCdFxmv+v
         Nod1ginELN3bqanHVDFIsu2bDp+gAz2xIfmRe9jHhj28WiitMTvAReFe/fX1vU2DqtIg
         euaA==
X-Gm-Message-State: AB4q+uHRS8gwEixKeBS9rBNBkuDTPYzBrvA/LgQ37fL6RHhf0Z58BYWA
	Pwz6jCXKuFygwmnYX3xDRviVP4XRoPR0wQJism82NhJuwv48KzeBuYm1xUK7vMtERY/g/Echsby
	9DOmBBYhzEbNePTiBivulONfDllVBmN4htVEkH58Ini4YZPkhAkjlsgW9n87DJiI=
X-Gm-Gg: AZFdTZdzAQkoXgQNrq0EVdSQNuEV3CjIFzFlaZHWmOURNLBilNsOMbd/kkrIQ7LlqYb
	nbViyPS7cdx9cDlCTO2ndEzt59GLMKIiHBbSRINscrPo8VqDFPl7l4ogFBvwlUArB1858/J+BYD
	UgSLvI/4AwfS/B2K7I8swSc/2gEXn7pQEcOLwMLuopDKX5ciycJW2yHAtFGlByFdVg4WFv0WTGU
	NBM4ARtLoHDqnt/+Ls7LSFqA5e1nUfxdCLXTlxIKJv6ycmkppoB7wA5s6tR4iQqyeOONgix5VCr
	H5kaLM8bbysSLG1OP2zoUOkoOZ7Crte4B4jNeI7YVp2HQc0f11YzIpyRJLMZrB1p1FXBnoHrI6J
	m0paRKJZ21OZ8PuezQKLa034VLzNbdumME9IF9uyFFXFi3p1v6Ad4e75KF30+7o/zYZ6fFEED0s
	CcMOB5l1rkXiboVOSDsPVt+8Hh4I1U0Dt0u2Wun7ZbNIusUcGAcE0eq9XB2NfMWxUpQwRNmf8Ll
	p9XPxz9gAFUuJtDWrlfv/7QURzvUhjOYkkxm7k=
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117156137.37.1796998603566;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117141137.37.1796998603063;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:37 +0100
Subject: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: QHBA9zaDq4EYj-izVrb6qHrKiJm08m1L
X-Proofpoint-ORIG-GUID: QHBA9zaDq4EYj-izVrb6qHrKiJm08m1L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0e7uF8keWlWD
 7IN1ifM0pktvjSuopc63w8NsiucKvFCKedybcyUpOEUsB8MnYFeZZMA57zpkUqu5Ly5sBawcj6v
 XIKneFno1xFJvCNgsbu2IeKGDQ9gWeySNWRxv7hFkgroWrNAd15sxpknPXzjDfA2htDq9JmYRRL
 0J82AISw4GmXHgSxUNBtJFkyeTsukRIk4Bwu0fIW5OH+hiyby2ApzN2UaszEQijzCcK3R2eK8yI
 ThNYHIyI06uL6EBZtpIbfFYaZZb53F8NKb/Uu+U2Onc4Mr2X2JYykPku1k+crkEv5Of/fui7drs
 BzOuqvGZSzgMGWCT1WJHWnt+fnaFqgaSbdpf5c04fSshbXbhyCsWHiSMWsw3RVmsoSxxRdD5kFg
 JaQb3vUiF4/uG1qU6SmcHCYKy9RC3niqMH1+mANFUqoXXcIcgJFiRGQtm9bLUG7g4umCk2zKPv7
 ZYUSdxoOp1XX7u3DTdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX43DJQd3AsCIT
 7q/KblIo6jjb3+DrNnYlW7aN4/Pecc3QNEDfGgaCny1XmUCzGm1Td9w5wKHmVVuBoZX78H4rrxI
 PD/PG5TGiYJMGUbFxliwZmc1FAUwUaY=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c05cc cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZWNgk8IprpU05pjxKp4A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo and must not fall through the clk
disabling.

With CONFIG_PM=n there is no such cleanup, as
devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
on for the lifetime of the device, so the error path still has to disable
them itself.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/*
+	 * Runtime PM owns the clocks from here on and releases them from its
+	 * devres cleanup, unless runtime PM is not built in.
+	 */
+	if (IS_ENABLED(CONFIG_PM))
+		return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

