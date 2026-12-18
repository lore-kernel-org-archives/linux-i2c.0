Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588673;
	b=xsc3ugWXkVqekvik5QSgP/qxanSCy7R9xX5NHiPag4zf7nsRK4+1MhggDEhnnuHZAAAh
	 0RF+Xg3RsqGGz0mRqnHCDygRlesqftd+8HEBET/qPU0EpXcxDZioHnEUx5PIr4K84XWCP
	 Wco4KXcT5CondhzrVaZrMkHOYGWaPyJW9u9wwhm8PUOzBQIp/Ofkg5r0s7Ts6bNVB6QfI
	 9OA9NiAPCx8yZiBQzzgNf8mRhTFJixFq5TYVXGRD4u6reW1sVWL/tUKdK2q+5bISH5EUW
	 hQaF5K1uM5TELvj8iJyz8rG9ygdQckzcj69nfx3BDr+OhU32V1HaCWgu3fgnATR90qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
	b=eKHEopDed0z2Azv7K49R/OUqePTRaxpF97elovDZZFX3kRJ4Lz+wK7A0pVEEzNs2d3+e
	 KCuFpjXSSBzYByz6Phn9XH0nYQyuzTuz7sUtaoI30QLq2kjO/Bs5/OhzTTwgf85EcsWUl
	 +1tU9JHC70ArSta7Nx63yJxcVjQvQpSWBFUNy7Mkk1K84qR8M2XjZVRaJwQ0S6exq2rZI
	 5Tv+uTERF08v/+jv8IY2VN+lQLs4y3+iq6c2m+scuPjv2i03HCW90JeR64bKx3DF7tQ0y
	 jREiozZtiN1VIb4w8CH0B4v3ARiotHIFIyJR6cZdpbLQHlZ9JcCJhHJjF+zHL6SSDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8869A606A696
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8869A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Ds3189071
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=; b=k6uK9AMEmxKadwI7
	ygqdJZadI3wU1Hkvc9RVN3jmXUguV+tZ+efTumP1Bz1joIBHO1UuZtyNdGYVhzxB
	2A7WFngFkiuqVPpwfXuaVJd+6nuMrWwCVpu5/zsHMUOWF7fHqXRTOVbbyfuezAuF
	cUR2uvC4b/nhp33Ojv7+Oeomz179E8Pt9BBJYdHAEHZJC/3OF/UcW/FQqHdEMD6E
	EwHKKULcN7By/ODwwE/oWut0FJ3NVev0Z2tdE385CqJt3JAG9yyOMieVJXp6rOf0
	B8pz3KLyX7B1FT8+Q2vpKnb85BR0SLY+IYAGt6Pohujq2LEjDh1CxZ2UZlt7C5vz
	T/2mLA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313pmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95041ca2e02so155329785a.0
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588670; x=1798193470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=bGrOEZXPV7nsy+eHuNH+C77HEjxdoK7dB1NmDB7342gVmowsQ1IIY76+1TJrmBtLKq
         6O7Kz8ksFGsdN0EAcmjCdjgKb+UaGxfnym+O9NuQ2CRrddVnTdkV8zRI88neVjZ2pzgf
         NkyMors5gwQKDER6GQIq6nY3pW4SVYiI63pqfagqZ0OxLWdyaHjEuXwpviDr0Q0GQt8g
         ln+IULsiaD9rVl1O2QJVjjeTiHRw43Cfs3HT9ge43s/nn+ca3hbK/FM4mU25A6g9kGyy
         TfmhPrXlAxZc13VBsRcm1lmMcUdoigtrgtTiF18dyVunupkAiSgaN3db99xqhxpYosn2
         7N5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588670; x=1798193470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=bzJiarF6K5oPOIEcCWThi+60u57290Kb/mJF9yqHXjGrK/VcBmhEbMTZnp3UpmSbxk
         UqWHvZx0aMXEmp98cw1H4TUPZQiPB0C6ziMrRBg4cgfVxxV+GRIv/8Y9xJ4xgxaoVK2z
         0ifcQRepwtsEOhSDgj8Nqdm1VpIOS0QFbA6Pk/lfLzP7Q9F7Sixr2i7yYNQe/3sTWXoT
         Jvlco+tNPH835/UhcIXuUjdZSMOGFYvHdoH/8ZblqSws4TDSdJTTpi7xo79EO2dH7yud
         fkUglzZL2XjHDMa7elkpDyQWMfv4eCj98S42pLQ/f8JlaUOO9uk2/szf631nyEdPgfji
         pNtw==
X-Gm-Message-State: AB4q+uFRbGvVkgZ5tD/4aAFeUablecbeSDqBcwt9Mvk7cyG0Dlmdh/RM
	ngetTI51OWqV0C5OoFhCuzOsEXmg8ph7yALze7lyHgk5aVnbM0ffMlMHMS49ZwjfsdbqLH7zHR4
	RB88Jk4QeZ4yb5qQSAhWeXhZwmJN9Ht4q+dqKotV2SU4rdK3OwxwyrOr1KRaAnbQ=
X-Gm-Gg: AZFdTZfJq85+bicvvHSOh2v4vIzhr4b1tiLPJ0hlmpWL0RBiM2fBVZNtcZBnoYoKx4P
	09aIMUk7P9Xc86oPXec0aK1mcMmiUwN362CnvdLJGle4O63KBDYWCTZ07wxpl9HcbdAVhSi6JwC
	PEz9Lz5knmjzLAwdywlhcF5+GIhXkZFVePxvPAZYuVxz7iWQ73lpNZhn2F5AHB8shtBwmLtcan8
	JGv3c7olRI2MYWTxEw033DBhNc/WV70uKZ3ccSec9kg5YqzruOvEr4MWz2P+e4ub9GUWAMXnWtf
	t2A39w12HM2Z77/CsLGe/rGt2DQ0ji6tU7CP+DC4fqaeEB0uc83v3zTE2W6B10RjUhTouKrs0qf
	RDu8KA0XaLAgzDU1c8/GEjvjdcQiwfMkHSQZdr21qa7Exz4aZqpPTrc9y7C2YsHXguR8XfLXOB+
	1WJLoKUSUOS+C6fQhvFqWL60mtzgSQvyFPLKm45lw0Nvb6Wt3oTJLT34XvGK+brfAgr0lv3bTBY
	jWJgWWqlprSJS8caGyOK4RHrVFuOyQT6VsiiDI=
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627891785a.59.1797588669696;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627888985a.59.1797588669159;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:05 +0100
Subject: [PATCH v10 2/9] i2c: qcom-cci: Free the interrupt before disabling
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
Message-Id: <20261218-cci-imp-v10-2-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyGrQnlyZlytw
 tpz3kbsEIo6r3l7SAzBwkpALJIDoOfLypDRHfpQ1fVw205hItruS8QOaKXEcQUaBUAf9LDb4SZF
 5zLCVID/r/RTMqqkL86KpOEZrQOlhhU=
X-Proofpoint-GUID: 3y7sdFcW2AYvFjMsVs2CBn1NwqTWLj5Y
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2506be cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyQNP38YfV3mC
 Q569pqhuWGswURTrswa4HHgiObeQubZapGuGP9lRezGfX/GreJ7rSIfj1/Zf81lHLBeBadwtSba
 j4sMpHbOT7TBVlIJ24gUgYdBhnvkBMFeCvWunlnEEXCgzGCJ2Zb/iU5VIwqsQkzuxZOFHqWNaJp
 5fBZ4y2/EWr8xXXyNNJRY/fQINUwowzr4rahrZgCooO9zvpVh+OrOHmu3gmOv5q9U4XPNGqfFeH
 oADMCz7OVXZk5UusLU4jfhtbS/bmwG1YrfSx+sMLF6ZexmWYonfBdrr3c8Np1V17HKnlGwjAd6/
 gZaiwxyr56p+9nYcyUWmU4w96Gxp7B+8+rjtVm94T6S+v2etGuoteMdjyk6+eLlYF0mg1p8te4l
 u4IRTbPvUM9BtPHN5Af6IsYoCdcZjH2Y7XkxeVLrSxO+dzjAPSPytGVEAJLWwjyNRj5uXVVp5qJ
 jZFj9iXxzdtE20AMaVw==
X-Proofpoint-ORIG-GUID: 3y7sdFcW2AYvFjMsVs2CBn1NwqTWLj5Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

The disable_irq() that used to cover this window was removed when the
probe error path and cci_remove() started relying on devres alone.

Release the interrupt in the unwind, before the clocks are disabled.

Fixes: f0285c286bca ("i2c: qcom-cci: Remove overcautious disable_irq() calls")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..8e1b669cae6458f93b8a4512823a6325e3d01c94 100644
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

