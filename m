Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011095;
	b=cM3lQU9Ns0yEw063YokPHZU3SBJlgsl7iIw8qN66m2g8JvH4POH3uZS2u/20u+NeUzCb
	 MdjMADDIBNXByH2qww+xSDMqNVBv0bV8MxqxBDhwDUM9EZZWxYQwVZNST0Gno8EGfJVbe
	 i35Xm+xbqgLPTCuc7qYDtGL5PKYZEWfm3Apv0qj4zmpyIU389g5zEnDD/OeKs5K+jcG6X
	 QzkarfNm9Qz+pe/3CcU/OETNNVS/pjqoV3WvAgFXuAfKIJdrU1cTihlOVEXwPmEnoRoMg
	 zd/3Mkp+2eiLWl4KhQ0e4i2h40LCfRQUVfTI5YVHhvD0skNsXyVcd4pBiGsUnWxaehA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
	b=FZvqihjU0p38iDOErWCpSUlTH1G2UAk8+tc+yQjWeIy4OPGLfmtlR1EHNWlSx29pkRuG
	 n07yZO/Q6+esx7dO+46WfykTuISUkZRwHSJaCPz9SLScpmXLH+oafrS2+TAJqhHTbeBpd
	 aHSn0y4cHZfN94Mrs5QhrLRSsKXE+u6KKDX2673Z3hB0A9z17V0ldAVXF/AxcSStsX6//
	 cGfO5ZZfuLwgqFRObiB+YL2oifenwvCiSeQtCt8702J5bGagc3tJjJRC3zt5DugCq32IR
	 olw6QJvEWwTvtBVIyq6QOf9tjyNyM5VhyCoEuOADN1WhWf19g+vlpSw8u1TW7hz8Tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I/Rfv/BV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FF4606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/Rfv/BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGulis298546
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=; b=I/Rfv/BVpQqKnbXO
	1cJiDbWopBy4FO+Q/4fxLRC3fb2JdoR4tGwuAJr9OSKcFfcFjH/beNr+Nym1ZWkd
	T6SukpR3Sow9hsK45mZ9EKDCRN1oOCPcg9yI3wQeSR0R0JeTWRxqhWHrsnknGR/4
	LqMXTN0D6Bcp5aUmd1P9ooOV0mvrXBkP9D2uzj1VCvSby1cvIzW//J/Buv/zVAqO
	Ye4w5WEnkbh6zES2eLLLnJiBdR96NlNjG3eYGAGc7BjZle2CH8BXtkBcqJcU/fr0
	nqYYqe2SVCYJ7/NT4v9sAO40SbQ1HUFzbQVkJ2VZxGEMjz0ztWAyyUAk+w+lEAp7
	r9hX7g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbs25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1051723a91.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011094; x=1797615894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=NJrif9O7xXGk7ZYnEU4xeSuIWl0GV3Mf3l0f/A5HU70N6GollGswQRh8+7P8j8KcG7
         35Jzt+IzweguMDf0tAsLIsHYu8RaFeGyXXPeJEDK+HwTLn6+PDRuFXC22gZl2ghDI7IR
         xUI8B4JcDzTqMKeMZKr1XNfaEHeFtgzbyaAj5nJNOub6T96q87a4N1YksOoHVt16i7q+
         QHQo0ZEoyjd42pYag0CTKirYvz+dOYcxjatyCAaXGgfeFhGU/UJ2zSge0F1oAJqYCyG3
         llkvl1opWXqGq/JdYJDYvZvLkR9GHJed6Q3VRaO+IRhayRtQonYBIHsL978b6x8CxBiz
         jqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011094; x=1797615894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=MDUty9d6BiVVvbejqrbJ6kCz4ik67bd3OQgbsUlz3Tcg87gSlniUXHhR0j9Ck+YuVi
         ax5tPeXJlu3SGF66Re+t8vO4ksBrKld4J23cyhX1CKYz5cFxFGleUojuIoY1qmxeN5uZ
         y0fLXbcUD0i27JGYykxqq46ttN0qnwd7gJfeYrfTqqzb6ScJ+opEnCHDnKlPOgHkm8TV
         FNZB4SThYYaq6evK4IVQ5FrdhmvO34yLyGhHOxYLkg88KYqhf6IGFINIQjbDBKoc/Ra9
         zlo8oCqb08CFPuhehKVnN/hMO7S0rU/Q9O7ujESduMk1/2UuK50EbKAhefiGsV+47hTi
         M3gw==
X-Forwarded-Encrypted: i=1; AL+hErGtnWBqG8F/BHPmj5VdQlEEuGV3JSAOjxNNNCE8DmJ8us/4bD5mmWXVTN2Zla1QpHfQ1knELJLoU/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUvkdonG+FAkNLRrP3SY0vUdd4LuZR4XmNsrf6K2/FuKU4epwK
	P9MfgEC+VwtXZ5XRGQagqZrFq2pQiLtZn27t8oYPj4EL0Qo0Bz56vixhQ/t/M+Tg7FHGFIfAaSc
	NLftlma1r47PpijjgcpC3iH4uoVWKOd4MUzH4N0kalxgT0vnUB9dXxQUqR9t1zGk=
X-Gm-Gg: AZFdTZez2mJIN7Qu9Fb/3Rboe4nausoTssWl94VbA355VzLDxtXyT/jAVpVyR9Em9xG
	87ZBM5PaqzgZhih7BoVOJcIlq7HmiGhnzwGhvkyRmMohNvz+TOwKZwo06XrKVullitVbS3/zxR6
	xoOTki9k2TCsvC+TlufvU9ZeoCXUmWBxnp7Goz+xbFCCfGwLb8LjSoY0NO8SKzdZPDuQ7AHNFo0
	kxxgdpj4MxIJ6MwSmZhgIgbcefV+tuAqmys3Sxno9MK1JmhUjFH1nKoVto2wr0cVAXx2Y2jHPX7
	GfstY9xe4gnTcQ0uhE+Xcx5kReGskC5z2QXYR36yNPIvTQgewKiSk5POOb0urO3iCjdcXWtCTD5
	ccJIiZvoqH0yoLhFHqo3gD72NyEC7woiwXV+IIovbYlJ88N6jB7l/waUF1P2e9DeCKEzJX7KzVP
	8NPaScXnY=
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661822a91.63.1797011093626;
        Fri, 11 Dec 2026 09:44:53 -0800 (PST)
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661793a91.63.1797011092865;
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:30 +0530
Subject: [PATCH v4 2/8] soc: qcom: geni-se: Add helper to set SE clock rate
 via OPP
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-2-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=2852;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=Q87ZR/zZF3rAXmu4RWaNE2QzKbYnG7j31baL3O+cmdM=;
 b=HefKnn6CGOLVoigVOupk9rORWIrMfb7WSTjaArdTNtLXHoPkFxxMNWm4zgdT2WULJtnQmJU7p
 20dZdObJxWhC9OaLsmqBBjXHNkZrVApUsVmfas7W3jJJBKstkUaBosM
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-ORIG-GUID: NnqtjoRoWms_ezZtNrpi9_cChZO0YU7O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXyFHAGmWD1MbF
 6b55guGNilDOsdJLzkmuiW1z8EMU2U6df7l5/8mNVfrOxQlujU8GB1OpWz1o5lJk83WiF5dE+nu
 krV98rt5RsHi/0W4t3nERhYrubjI4N3h2bpbxvSjuS8At2xSaQrad3P1MnseUdRNKHzCay1pgfE
 x9JcPIwbihnB/46U7G+pRv4cObLDw1YTi1mvD3ArVAHjhWuiq0ZbnBvvBKiMqMohz9IFt69GuoE
 clV7R8rywjIjZHgKrlm+GZqW2jbMFBECHBkik5uHSPU7E2/vEFctBAh4emlSjw9ymPeZBjsAIpv
 jy5YBQqsm7yUUluH24ntN+H4pCohKyCE1XDGwQPWTSnExHHKpTjRH+uWgtp+myENeRThcMDDP6+
 57Lm1m17K+pDwOUoSVP45LzLkzb0d8xeurLOrluq/3cHVKriFdwWWzfmL5WV+hWCRgy52m/+m0u
 COU4VATIzRLXcArJYIQ==
X-Proofpoint-GUID: NnqtjoRoWms_ezZtNrpi9_cChZO0YU7O
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c3696 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=590DCAjQX6RtSPayVpcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX7nusjC/RrzWV
 ZGrG3YGAgDdNns/wrMsblEgH8eUOpecH8p8jTe4KZsAsSf32Tu++08zroNCD6Sr6aGYF5Wfe0Xf
 E37evBNFiix/E88DtR3bkuTwvknIg/A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

GENI protocol drivers need a common way to scale the SE source clock
through the OPP framework. However, the device that owns the OPP table
differs depending on how the SE resources are managed. For Linux clock
managed platforms, the OPP table is associated with the SE device,
whereas on firmware-managed platforms it is associated with the
performance power-domain device. This requires protocol drivers to be
aware of the underlying resource management model when requesting
frequency changes.

Introduce geni_se_set_rate(), a common helper that abstracts this
difference and applies the requested frequency through the appropriate
device. The helper automatically selects the performance-domain device
when power domains are attached and falls back to the SE device
otherwise.

Acked-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c  | 22 ++++++++++++++++++++++
 include/linux/soc/qcom/geni-se.h |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 06d4e8e56ecb..b9f6183b68fc 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1166,6 +1166,28 @@ int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq)
 }
 EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
 
+/**
+ * geni_se_set_rate() - Set the SE source clock rate via the OPP framework.
+ * @se: Pointer to the struct geni_se instance.
+ * @freq: The source clock frequency to set.
+ *
+ * Applies the given frequency through dev_pm_opp_set_rate(), targeting the
+ * perf domain device when the SE has power domains attached (firmware
+ * managed path), or se->dev otherwise (Linux clock managed path).
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int geni_se_set_rate(struct geni_se *se, unsigned long freq)
+{
+	struct device *perf_dev = se->dev;
+
+	if (se->pd_list)
+		perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	return dev_pm_opp_set_rate(perf_dev, freq);
+}
+EXPORT_SYMBOL_GPL(geni_se_set_rate);
+
 /**
  * geni_se_domain_attach() - Attach power domains to a GENI SE device.
  * @se: Pointer to the geni_se structure representing the GENI SE device.
diff --git a/include/linux/soc/qcom/geni-se.h b/include/linux/soc/qcom/geni-se.h
index e18e1edd9408..f836cb064093 100644
--- a/include/linux/soc/qcom/geni-se.h
+++ b/include/linux/soc/qcom/geni-se.h
@@ -604,5 +604,7 @@ int geni_se_domain_attach(struct geni_se *se);
 int geni_se_set_perf_level(struct geni_se *se, unsigned long level);
 
 int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq);
+
+int geni_se_set_rate(struct geni_se *se, unsigned long freq);
 #endif
 #endif

-- 
2.34.1

