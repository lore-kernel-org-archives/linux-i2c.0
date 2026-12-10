Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906029;
	b=RKemkn2cfJqq62/GPX5EXSJcO8JWwTBybcReSIDzHXec9NKEZ+ThfQAjAwKaT2XSn6hF
	 Wcu+3ui3jtLbb0GIYaTMdcvPu0+7a2i1+SfopvLrir0djcO8Q1P0E0OwkDVxvIjXnCn2w
	 J4PFEhsFhGRlarFgjeoRAfgXEwuFYQni7bNTVQ5HU/uXpWbRpV2qLy7gK1RcvKocl27GV
	 XYgLROg1F2gbKDQ1JbPQg/FLq599g78xnBXkLGggcjE0h4/uXiiCeTlrH20g8v0HK7ESk
	 1cyX3DZ4SYa1VMr6wT1F/rv2F2UhwUkYd3tcAU+kWQcIHP0HZRMJ0vvZvp7ZdWyCCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
	b=O4LzYJ1pPiy9aDKCsgBBe0TrGm5Hms35fkRIysNbURxcfv2BxPF+uEY+KVWLM+fvy9VP
	 t2JnGVBm5JrVu7f1bFnys3uYYjimW7w4aN95vjySle+ez7TKrg8Rl/qvyKVLvt1x3LBKK
	 EPrj795uP+O3y1VnsRi1cr8ZxLxGaeSzcYB861nD+oy+s2Xcmfn9YgrCzBITXTqryExjO
	 RZo2ghUJajjVdf/kHJ7g6B58SIskY5efR56jGWzeonsf8XEiYseiGrjmMhvh+1Ug4DDak
	 owZJyhdXX6lz92f5yWOFnnwuOeoinacSCDoYq2c70Fbg40Rp3d1g3XQfFxPVrMDUD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B764606A33E
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B764606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NsSl098037
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=; b=DavYUY4FSrQslKA1
	ttyVEC8gkp+02RoEkefB5GMXw51hQkooycHX5gqQx89NcXK1sMfkTMsUTCXNgl7c
	S3ixfhjm2cuugl2WMtqtQAB+gSseU3uFhHtNRaw+B3hsX6itcipCVRPPTBXXrZJS
	Z6c68kt0oxyRdrt61JKRl4dzpp3tXdu2eSypiB8Er7Q5jxFnD5CuaY+QPz0ow7Gt
	6bfxWV1fbLG6TPwaP3LD6qohB02Z3Cn9IJEp3iR6F5+DbQlF34VTu7HgpgfIHdm2
	/d03HDb737k0srnHPHoILDapsUukU8nhJOfEt2eakvy1+kcVKvtnUxHmDWbWbj8o
	EU1aMA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh5xe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso7033541cf.2
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906026; x=1797510826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=j+UOrRvWHLFME9VbU58hv6YIf3SLnBm9BJkE6mgTKANOtP2RuXaBJIE5201zIdbF3s
         QKLTE/Yl60RP83aChkJBFiyBPQw0Qf3R549Kd2IcS14tPfCPVOsvOVq71/a7sjMV4V/v
         ZwK9voo3mNGHa3evaezs+lZ+MqjkotJ3h7FD/2yIuqSw0PuN5I4PiN2AQ2sWzg5vXExH
         hhJwNi/3mko1HcIV63n3a5Kf66MqIqlM8PBxIjkKuhg/+5NClzYFJRCP2XkoGPL9MeCm
         hwjmy+6HErmOVazIYA81l34AQtQN9cw6qlpFCTEH0EiRrwF3E4ImS9CevuD4+d3x8P1W
         9pPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906026; x=1797510826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=RwYgPRZPObW+CD0O5rDL30W7Fq5SGYJoblW2AIh1BvIwjOTobjly/6Buhi6V1s3kKg
         WPkkA/27Wc0Kp7oQawzTC3IL0d48SGbs998YbWjviU0qiPB6fNmsYtJfd384A6g1WJkF
         JXRO2F+PhKtCQOoAyS6kjy+ywuXXaxfwyTMZrVsOGT4nCcTJPIOfFW5SHF1cYjk93lP0
         3nlVd0hpeX5wRa3ncXouggxZTbGeMOHAc8Yzmrls4fJFVgyggi4jP3hwCMpbKhHsp6QA
         Xc3Lc49jy8SnsJn7+vQjz36QO5LqZOVQPeps3Ei2xUdm0KeNFwXcGwnmvTcVEG6L4DI+
         ynCg==
X-Gm-Message-State: APuU4Z8l8uhB83Cuxln/1XgHQPYIDvE/iGqQKSSPm7xMOD2EHdhubAQe
	DSXneuU2HtOsIcIoYxOJrh/+9yllkQQgyAgHFRABaQmm0KCCmBPHRyc7H2aYkFliPbKI3Zv7hYj
	3Fz9yqUoKkpCqACt4sHG34E9XF9ENYHv4zveACE9TRE3ac3g4HH1GCmwjaR7cP/I=
X-Gm-Gg: AZFdTZexfPZUNfE+dRSH4xaWrysJftFUZ5srimHnoitIjTgLup5LwPgMkPkoxeEDTBS
	N5r0GN1W1OCDY1MoGqyBdNTHzrFzy5bosQy3ze9hHQKl+Y/4RJCSn8YJI3B8XX9XkEI/Bybo5C3
	CIXlIZaAkbWqUTAPytni0XarfZ6qw379l4hxk30L2Ii/luM8CAG7WF6HylXmPak8+bHMxDaeE25
	7LNGZAW4T5lRHcQp5JEjy/HhGokqCMxo/Rp347WQnHMDKp0GKoM1Shwqzp+hxI/ATZbVPIEyeZn
	oW/VBzkv/VrbzRTu1K+qvo108InOLxV6xU4tVSaUDI73/0wRUeyzJlWb/ghBq0cZR0tb6HE8VyS
	KI/+XNO3FfPJFHfB5IHAWCHXqS8+PaHljfW3ktidxOzlqABUXkOQI41fFq42asKsnWjz8U3fML0
	USSqLFep9hXkBv+8QJZyulmf2ndkP6c9uzhWPK4JpSgnJUjyikaqaIlQ1a/utObjfHX5+bS3PXd
	VwrgQrQjp+q+7V8RyQ7srIPIS8a
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161391cf.9.1796906026148;
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161031cf.9.1796906025631;
        Thu, 10 Dec 2026 04:33:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:41 +0100
Subject: [PATCH v9 1/7] i2c: qcom-cci: Free the interrupt before disabling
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
Message-Id: <20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: J2e20eL_Xuv32H4y7adRbc2FPKyttQJ8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXw+houQrveSsc
 cdrV1I/iFTDulcpsNQ84BiDbuwWm2TSmz7PB8oQTvrgPe+KsB2wT2cdSW75hl9uyZHC7Lgn4hqp
 3EW/904sGNlViVoCHSz4xvb7nSkX6hXx/ZMEsUzLJ0Qhdq2QtaWcbP2nc2g/BMj9y25+DKzU0dT
 tB5CK2A33KtVSQ2pjeQUnJYwRs2Vt2/P3c8zFZYTWQcUEiMCc6Gv2pceHjaSej3M8u+Ne5MHlYn
 fNjIirsUuTkmo7wwxvUNkyEIQFQ3j9Qny2Gao+x+t8lywwAkYaZJbMKoow3XkEHnXD+vC5PscYj
 iJhY4rAH+WyWJXOJSpqFKLqFzBvg7yDNKW+WOmfvByQHsrBPLPAOANKDhnPD7SANO9kMoXZjnFg
 deb7uUosUrSb+YxiX+TdrThwFqxVyML+xgiXHJNuQ16wUQuH7w4QoJlJ1wGtcpbqpL6g9JYyMlB
 RYjL6vzRVJKRrSO+GSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX6b1QFKkoQ23T
 554TUZqydWD63mwpd9vLSRJnZIKreJKObOMkE5vurX6bRMdWqj2H8/U7DkAlPR4K+rivCPjDpTn
 Q1TxReguus4aS1Wa5wPBBC/t1yi1kTA=
X-Proofpoint-GUID: J2e20eL_Xuv32H4y7adRbc2FPKyttQJ8
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a9c2c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

