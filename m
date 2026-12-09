Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828003;
	b=G8Vy7Bbl4cKmhW0hewh3KK+MsRcBqLzpz9sIRB5AEi3k5Zw96mW2a1S/q++GkrVlEbCS
	 Rf7hiTLnxLfSRSJQImohqLJttqP5xSbcPbqc+Zbjmme1stGbIKQUNZz2DdwQU8sMgQeWc
	 tUNwaD40hUAyv03MUDsI3D1exXY9JDCmp01fik1JTN2xXPA1aFMgYWR6i+hvyv6p3A6P4
	 PzMKf9+scOKO6OXCD0fP4mn5UnvQMbQpX8l2o4x6R5ADn+o3bcIEqgcMJEB1FAvaKv+Eb
	 vdPEhO4gniT1Leq3/fpGc4jsqflsA+ej0fci2fSpKB9+/3Exr+dO8sa0sKSYPGTFYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
	b=atZTCPG55ow+uZcd9xsk9oaZSDP1ODbt0WebpwI6kCrCbpkd8HrDU13hwUalExtTViX0
	 ZZxQZNNjmaKTv0X5cSoeLxPiJIb3Hgp9QGXVtJ//3Ti0m7PdaAQu3h2M6I/QGlMt0IAZH
	 I3bhA5/ungLfkkzH3UEHD9nMsDpLySO/b1HLeX+AlRcahwibdXjOXoroN4WptJPV0+yfD
	 N5Wx839MQu7zGMO3Q5o+vsOk9EjmNW9cvtaAqVIloKHzz1xYCN0y8lqmnf08w9L6A2ScQ
	 I+M3sZCN/cEuLFC+fKkbLchhJilEms5790L3GbciCF6aC3wlTtjVziMgAzRbyZdcxEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PMJAQGG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C4E60A6F75
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C4E60A6F75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PMJAQGG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATKip2236128
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=; b=PMJAQGG/038glHzL
	vofFVabVDnVrBP/xZgeGI0avpkzEq/sn2dWaaYpdON0LbuE5uryGFM/KofT6jIiR
	809DHcY9/eTjhJnWwJyCso7LSKSX5uncp8m7y2/PkFal6yOCP9D+u/xfjD6hy/fc
	Gsux5QWpDVao7UHe9dq0wuOQ2I06l+bLGPF0H5Yuhyzdj7ZjjC9VNcEWZ/2CNYTl
	wjgBUZLwUtZm++ydZOA+Uy2tHl0X+J42fnHMQsZ6RFji9MB1rxAmrTjnWFegxpH/
	L9Ie9R00YK7WtHc+sXXxCQWws0BKccMHmQKF2uFexnJrsfGxdYuO1W+TRp+G7QKU
	fbnVow==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjv6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso16236821cf.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828001; x=1797432801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=QJ9CBacignHXQ1uR1eZyRgn7qlmeelUU+iwDycaA/mkc8f0aDCI69jCyjV1f+VIOyW
         q7oFBHSNQZX8xyz18hfXunuMHVd/o1dncsGmTPb3AvkyPNTzbxH7xNaiBMQKDcWeNOOh
         sxtNEsToHWdDoDLXQvRvw3FGjGShdWvnKk1XqHkLihS/FZMP7hDKGyPOPEVSRPoIyQLy
         WXcuwul8XtN0wJ4yv+3xpGhYwCkM+wpxqqt4TDf7BbysoeObHaL+xu75QiY4AaTO+PAU
         Sd7OiL6axyprmyLO7ikpDWE9n5GwSZXeuG269WKBtPilNw+oXnpG+zqK5LhZAXhJAVhH
         628Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828001; x=1797432801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=YEHa5B/04mqPf9uIY2kQu8LXFHPK1C0qlwgD+fSG0xHa/hRw3S+Jd7Sf9B4198HwWT
         lwuM+AuJw59eqnZrTCMwhkJZjO9302y5m8kICEdBoUQjtmHoiEkrlG8nqLun3AEtEl5b
         HWMsGx199B7F/sqte3V0GS09b03Lnc79tWaaxSUL06xyeqsjA/79++AhRmYES7jp25a6
         +JsTwnZw8X16FE6hH/nNn38XIjEegf2eCguD3hLEKc2wNTSS+CuslkejxBTw7m359p+m
         R6C7LbMltlIoiCoUXExrqIbNS2dyk5Wt19Q85roGzBFjPkMrgEZevjk8Sor08p5oqytc
         9XKw==
X-Gm-Message-State: APuU4Z+XTlRLaJ9FkSQteS2vGqrRknT09PTWxuQx/93oy183CfHmCmlg
	JBUJzTiGFElGVrQLZCW6QCJV5l2X0a3uwGgQKZLANY0HnfxPxTQl6NI8d11qIfXOW2+50GHe5g8
	FN4AGoooWGFrIPytOxU7whuiHopRs0jBjTYt3Oz38X/VjdBypedwf7qsrZyGIE3QekaAFM6ijOQ
	==
X-Gm-Gg: AZFdTZc8QWAiTxRe/nt6ClibRg0liL/LPaH6xBVA4pvec3eERgVQFUESJcHgJlPSS7z
	RH0HFr1GjHHLwL3JYm2Txyzo1gyvAP+g8Lnks9w0VZMmT3KbNRXxkKgHq1MqH+Mc9ebygFALBjm
	qIJN2votd1lSDtVyTTSIZBZnTkRinCxMWsH7mdnnlaS5cefFoZBU4jqUpRVF3fLt5epQcmEA+7w
	OnmuLpTentQSYxao+EfVdtqJzkFS2I5p9fPNwdX4MloGhJM3PcuQMND2l+V4+bvtk1MBQruJHmd
	Fu6hZx1X9q0rcn0k9gxM11Tq+KaC8Tm1DaGcVhDVFAoXRfj0MLU829zjVQh2BxMMaoqGxoRYIYa
	8Cz8b+2K63jMvM028A14gT0OEWltwhaqR6dxBFIaRO/jFPJ4dmZR15hmTw0WGI2pIJG7dvNXzbG
	ux6ix8GeXqAURwfmF9YMOXWOB5hgKYdUpE5x7mRiaOzkjvFBOrfNml/6mQTMwNTHfNBLAc0J3iG
	22pHpNhquncV3A3Zewn93q4Ky1b
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90734551cf.0.1796828001291;
        Wed, 09 Dec 2026 06:53:21 -0800 (PST)
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90733961cf.0.1796828000675;
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:15 +0100
Subject: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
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
Message-Id: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: -9L9W9mam3svLgdvUsf3g51UNti1wCQG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXz6gjG3FO8Gg+
 GSA6lxe3985c0ceLbC6EZ4k/xEib/oLlgaTqVuIAwlzxHJFtJZOneR3tefkbRZN/RHzUbIpkBJ2
 8TgufdaMeqFMbPq7pZzQzF62aFeDf+U=
X-Proofpoint-GUID: -9L9W9mam3svLgdvUsf3g51UNti1wCQG
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196b62 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX6SyML/fvZ20T
 72+OAaDQjKMxYHWcdeUneCC2mvh5hFkfphTh3JVNagfukZw4/QqxrVEqAniBlfWOFO38DUpKYxn
 zGpux3mrx3ZkA+4KT+x6ZnzRC+YqwsDahfzAc9HQ3Mbqfvclusg7/jKpNHePjyUFpjHAGUV5aNp
 1kDXS6K86fR/wKR5e7QMv8rbWwdybzaofvbEEkkzXoc6KD3ctU38bo8hPmKyH4SAYnlpMFEB4ri
 Qb/mgZdJBNqIIVAeqPEd++Eb70usNhSc92+FAX0lOstw/8l2GQDYYIC+6lQfhiYf1qw06CLRBfD
 FxXv0GLLMmBZzhOBVERWhQRf1yV7tWQ9K8LS+vC+hpgm6SQt3OHrKqfpGkNmow6PccrO6h+FfmC
 GCc3aqPpvieB7BFJCUXdzmBwY/vSwmccWiByH8ui3wU2jFzyEzfZxxWARXhxM6CZ9eA53CjzYzN
 jqky8L6ZEumhXXf84YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

Release the interrupt in the unwind, before the clocks are disabled.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..5d12624f0aa279280422d3104299a483cef64ce8 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -779,12 +779,12 @@ static int cci_probe(struct platform_device *pdev)
 
 	ret = cci_reset(cci);
 	if (ret < 0)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_set_autosuspend_delay(dev, MSEC_PER_SEC);
 	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_use_autosuspend(dev);
 
@@ -805,6 +805,9 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+free_irq:
+	/* Keep the handler off the hardware once the clocks are gone */
+	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

