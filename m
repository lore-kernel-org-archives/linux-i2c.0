Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011133;
	b=KMcOsfgI42bylo88QNGdf868qEAD3aDY2eaZy+xuuJtdQNY6bK9G9gXM3Xv8amrInc52
	 SiUr9iVKjLOO1agnvWfF3alx/Chlb7N6tzaQdr23twdX+FkzZtkg69YrfpJSvgt4V/KqG
	 8dQX5kdqm22yIV/7iN4aoOV1wjWJ/lFEH+eQXnjKquc4Ow2kaSgmoybryhmQw8CdVkkQv
	 yZdnPIyvytDPfDd4M9bVR8Cgll5IKCG+URxbvJiD+SR8fq7T/GCKr5jqrK8Av7SyhhIKP
	 ac20G/oq9SMFUfm5B4DaI4steOiX/AKRKmpLzHXjCBRxC3JFPQk2AHj5kgFifvt8E6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
	b=C4dyn6fyO6S43RB9svfqh1FwPJIb+sot9/ozwmvvvsWTiQuGNpdyk0TVF7bh+oaso/6f
	 U4u5Fvwy611QphGnX7SEZcR+sEGtkM225PiAtLvXWLoBPZo8D5cn/uHcmyg2/r5Dm+wKF
	 5W+naFjMUR1p/eGpGbNnBdViLIVhTVeakwwODLJYbgF2U+RC1DlsxILEEEMgb0f9vY8j4
	 TxnBNWpr+yG2KCujTvL/FR5i3BkhqPhFOMWNmkR1IjObkElOvlHGqQ2oME/VstjjCfkts
	 onFrChrvNI778d5ODvcLlkQ99+ZdSPQyjv+fjgg0RTHQ3s21zQ/V7ksOthnLnzjiaWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3314F606A680
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3314F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuPPJ019162
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=; b=YfT6slWWwD6Orv+5
	Y830O65IacNn2xkQntu3iqApxgg1ktrj6Hn/L9x+wwgmRU0FDJefdOCol//E5CAl
	+1elURPHi32PAU0eePi1OGm8LK0n5aYGT6XiB4Bh4e34DsVec5r21ACMzGerMT7Y
	ZGrLHjO9LAMmQPvyuoe9AMB1iLEGtiUY0fCJXxDlMT6/SczxrRNaCZhLgv3oz5g6
	Pcod2yHftWiDpVOq6f24a/uYDec/BY3d/+RrPF9275LpM+I+D37/Dguo0mvqYFyc
	uyqNTixek1bmipPytCdG1zQcQcM356kYQ2Dne2L6VeKQlnyd9p5gu7uKpkea1Ezk
	iVl6Hg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7rudy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1215765a91.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011131; x=1797615931; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=PJhHGOgFkD4sWVClbmLNIdHiLvGhgOzKlW9+dGAyr5GoALbFJ8hyTEMlpdItwPXcbf
         eLVZPvbT+jrSX4e34LnSYdvg3JnDxhDvcSAjzncdTdEoSoNI99pMOlfYNnUE5vb3vU2a
         yBSAUvYwT13/w6aJeUwE+NYJEvtYSffh3kE3mGBLKKg17woQIROqWoa8Kg6jZr7L0J40
         ROEDjbgvzvSoiUfuk7x6G+f391xxSGuyCBbm0mGKUtwtitpHuMjvO6nt0tQra5Iwgru9
         A4iS6dvtn5k9MA7iLXG/w53pGVte66GgFXEI8Bso7CVOeO2UmxjDKRmDAjFEIdf1QNkZ
         2VCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011131; x=1797615931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=ZE6RjHI78PECHIUw/nqTQsOSNXLXmKmLcAPLTF38M6uZsihrw9DQVf2xzRMXcXivUc
         MNykNkWS+SJ0SwjxnfG4ITdWzYh+JkNcmacBj58nfKGa9T2CD0FEOiS93J+Nfvkvi4Cn
         O89KspJECHLB2vwIoQYkY0GujAx2/F6lr7EMN8YUIfgRSxRQTKg9376Nsi8EFR/31N1e
         rAfL4LDytaUwMUiTBX6ArzCwgC+vwLXF8pobmIaFAJ63PXosiWWinDr0z0aOZ9lMu909
         DAnbgXqHmX1hENojjRVp1OqizRD4hTVdL6b94R0NzLBMWyX0UbZYy+HnxZZh+4FqmkMN
         22Xw==
X-Forwarded-Encrypted: i=1; AL+hErEtZL+gDt7vmPm8Ebjhtm2runmq6Fz6sj38DrRfHt9rUMryUvI+K34z5nsq6to2BzlwDx/n10FLOZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCVg8cz0LD82j70bCs1RMWH9fOsPgZvIYpcs/4HDGowVEYKbdr
	Dp/HTDowADOetqH3JX8Dq2Vo+Xb0tqU/k+catcWfmX+Sd/xQw/8/RmLZ77ml/ioUHthvF33FhoE
	nj2zWLSfnQj3a9NAdDyaLocqQHeY99kZeWct/AgLO6F7EB6pvtCDekYVj15R2kT4=
X-Gm-Gg: AZFdTZd+mzBLcaHWnb1+0KdS3sGjmq9v5cp2QVPoZx1PjWnl8EjU46my6qqsVYsOpQ6
	aZ3AKs+87k+NSURNPsg+Whjx6FnuhbUahYpEUkNejAmGHn8Cmc96fXaHgxVB7iK58zKZF19GYhm
	EW5d16JYU0UbNBhh6Q3WfR7diPV8Erqg/nPvXNq2bA0f5uwHwFncx5NomEyuIZ4xjLM8KxvP40U
	yZzzmIxN7PCk+UjBVy/eCptfmFoQnM8zmivf41FXVz/jNa3lSs7lm2nHLMJClpGRHjGpxSNI1n6
	3Y2b0BK4yh+CZxLpSWnJYU+MsIJPPB9M6rY8xGaB+BOkvXwDqdDcJIAa07l3HBOmCk9F5JkQ1vA
	rRBInpyqi3tOwSk8J9bwyf+pvKBn3JCjNHTekVZ4BS6WzPzOGBA3UFy3XQQ8NarpfLB1nU6doWA
	Q2PoHfTbQ=
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105079a91.57.1797011130860;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105043a91.57.1797011130230;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:29 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:36 +0530
Subject: [PATCH v4 8/8] i2c: qcom-geni: Use geni_se_set_rate() for setting
 source clock frequency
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-8-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3289;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=8XeEyiAwiyim2D+fKnQiFceqAoLrG5Ys7wjfM9YSJCI=;
 b=K6Xx+HfHAKcuWSnTXuKDIg6ZPXszkhArNHrNHuj88qjmj57XBWnoJd6NQR9S/nQauis8p6wWG
 cOP0GEFeUBHDzM8+RTKkAtVMVuHhJnPssKr7io1sso8vXywlzqF5Mmx
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0vCTuOFYwUog
 9svONWbTn4iOGG0ZpiVMa1vhFF/unn+OgSo40b1VSe+NI/f39dIqYw+EKSULHg+p9v5h5rVRr+w
 pnagpgiLhv9I0vNIX3LH/XdYo1ApJM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5aJ9PDG4zSfR
 RqEWfTZQfj46ia9eR441AVwAA0Np+yYdgwLOp30egSUqUmK0JXNbyPZwAcayzQ9+wr9g/VueuT/
 NN+ovsU+rMQemGKZHrW4xMqRHwtB3j8L/zplpdHjB4IKiqZG7KXujbUBGiGyIeG1x+a85w692Qb
 V/eBnZdqBtjO+hIw6qL6q0EBdDK1Z3czY44LKL0RgUeBSgKgSZQ7fSG54mbJFgJV2X0ULL76NLz
 KUNUGNNgJqlDsQ1CUO4wk2ZCwUlXIxyr1+z4A8gL/f21RxY6sEBEGMOzVaBvZ3LNDvwJyUc2xIk
 oZk88YqtHXayQhqfWLd1i3oGjmFhJrpXqurpz6YiY2NqeKZlHLqTlIrEKuB27MxUjjB6rN6xvU7
 ywLLx+nDb1miy4N4cJYMc0Z6tqxT1t7FS2Jwa/5uFq6+RN6N6GAsZMZs89erQRVSoejLVmKqDiV
 bSz14L/8AXCMbL+npgA==
X-Proofpoint-GUID: rTj3L3Y2BWSyP6qPs1aXvSRLSONcC5Pi
X-Proofpoint-ORIG-GUID: rTj3L3Y2BWSyP6qPs1aXvSRLSONcC5Pi
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c36bc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

GENI resource management may be handled either through the Linux clock
framework or a firmware-managed performance domain. Source clock
programming currently depends on platform-specific callbacks.

Use geni_se_set_rate() for source clock programming and perform the
source clock configuration from qcom_geni_i2c_conf(), allowing the GENI
core to abstract the underlying resource-management mechanism from the
I2C driver. This removes the need for platform-specific rate-setting
callbacks and enables a common code path across all GENI I2C platforms.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 63a97fac757c..1f0deed4133c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,7 +16,6 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -252,14 +251,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	return -EINVAL;
 }
 
-static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
+static int qcom_geni_i2c_conf(struct geni_se *se)
 {
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
 	int ret;
 
-	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 	if (ret)
 		return ret;
 
@@ -1046,7 +1045,7 @@ static int geni_i2c_xfer(struct i2c_adapter *adap,
 		return ret;
 	}
 
-	ret = gi2c->dev_data->set_rate(&gi2c->se, gi2c->clk_freq_out);
+	ret = qcom_geni_i2c_conf(&gi2c->se);
 	if (ret)
 		goto out_pm;
 
@@ -1288,7 +1287,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return dev_pm_opp_set_rate(dev, 0);
+	return geni_se_set_rate(&gi2c->se, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1303,7 +1302,7 @@ static int geni_i2c_runtime_resume(struct device *dev)
 	}
 
 	if (gi2c->src_freq) {
-		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 		if (ret)
 			return ret;
 	}
@@ -1349,7 +1348,6 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 
 static const struct geni_i2c_desc geni_i2c = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -1358,14 +1356,12 @@ static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_i2c_desc sa8255p_geni_i2c = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 #ifdef CONFIG_ACPI

-- 
2.34.1

