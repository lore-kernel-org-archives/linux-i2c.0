Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011102;
	b=ZwuTH21yln0X272MwQYCwhdXZIonhzHdaJBz5dT3Wi/OKoWigj7yqAuDLAasNV8Yas+K
	 M66/G1WCu5hyF1iN2ZLWaEdRjeDTzq/IYEy1vLd0V3736SUOAoRZwFDPdXJxAF5DZRYjw
	 DfyPKKciWBuke2c0O8XJdbAz3r413fAlSYRCfiWWJS2kcjAIScCVWk/GNRInwXeUL3z8j
	 RrijlcnN1s96gzYaLB3WT43CWUlBiRvhu3v3N7yQC92yxW9TSQGJQHlYK/dPUayfVkKL0
	 fOangHfIcON4QQxGYS2rG2d8H/WekkV1vIGx83xvsDDihjHux9F6ez9GoMXbJCzQN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
	b=QPu1A9yNXo2L951w16tqM0AA6t2k9BWxiQ+Vvm0ZvGHFUUpqeA8YYjfyTIm1dayE2t59
	 odnUnFBOOb+oQySuTsIcU2oQkyuu5WK0FYzlpAlORai80JnMN/02Yu+QeA8HclGZ55Lp+
	 L/+WeItRa98Pc9pUaE5u2qBSZviggC1uV5h7O0HP0Yn+IZMrbhMugnM2kBnWxMGqdU+x7
	 zYQHimWTHUglfpCeG8ZLhQ0oO+3p7NtkCSkpvWgGEp08C41hxbc4hj3H0pixXADsLhKat
	 gxOb94aWytdY4LdafDitJBXwOsIKYr/44tyf37RRSQaL4liOgTtPLkgvqpVh45D68Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D444C606A325
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D444C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuKVY019146
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7rubu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so903387b3a.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=MdrmkeBq7bHd8w8bKY/VVylxN0XvRv3usRAbblkl27kdo3TQGrb4qDQc2MVxFJwtzZ
         iMY5OOCNH9VPqQTlLh72qDkcaBd1hLI/G1cT48FMCbbIIWGrn2kObXTCLOdN2pubZhG6
         OnxfAE4blYYy9heLP4U9XPmEMlA8lFBDd6yVdv4Fv+kXBbCYg4B9oe9i9qkw4HCDOftK
         rvmaz0bPxmt9Er07HC19W//zZheSj7so7P/fLW0jAYhP3NfY7YsjYy1eGqxOU32L06lx
         jgvwmBRcXBR+1zLTMR6yPwKuAwSyoZMULwAS4boN7riU6n7BYPv5N5R1pH1qLosEtaEJ
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=EpcT9tplUuYMxreM9DEowo/8HoigntW2TQ3W4i4mgK3SMvIBOlyZUWmEVTfxg2ge8H
         VNg7n0uTAXYi5LtAaBfjHSXUdEN4xrjkTljo1dEl3PnyOo67EvrgWwQDK5adXZz2cBzG
         O22ABhbMZaDdunQy9EiRPF462/ATjFd+47+vY36Qy8ypU+UCLwkmm7ZVXyMK/wm1sWZR
         D4evwWHTA9WJNo6qiULBzhcai+UHweyKdam5MG1DpDjd0pRz6Xx6XWtXb5i826iTLU5j
         Q6FZSSoont6SJeVlfIdbB/ut0tPgGnamhYnaMr/SyfVE66wNEEzD8/WpSz5sRr3dtGjg
         n48g==
X-Forwarded-Encrypted: i=1; AL+hErFSNkM6V0gO5vRCrxM1TMie4dxIKbHpSW2tg6y4bU3rrDAFPTBRIpwSkKxnX0w9YnAVnnP6+InD8JQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeCtVAw5k69XGx9SwVBhKFXM3PwiaIrIaTuKuD+kFPn3xgURiA
	+y89Zx2Te3/NGbioI4Loxv7ZFUgxFDuJbs/NHsZ7+X9MNBx6ysdTamxHXBZS8c52s1gjHm2hebO
	fSPAImdDsSnkAD39AsRgUpuAHwVESEoS8iy5YldT6XrHtL3/nV+eU3b0+Ch+kFeQ=
X-Gm-Gg: AZFdTZdouxgKfw+n1T9R1Wwg0HaPmX+2N/pJpfoNUx0SFcKroxsNjcF8s6TY+UCmGwy
	p7jzxjYENv4EqqRWicoYCm3sWzSLS/l8SEaqdSHcfnC+8by2caS4Kau1YdOt48oGZKpgvKkVmz2
	81z1fLx0IgS0c/UmTquldPG+0fxkNXzLDK6qNzye30gOSlMcNlJAzJn/pViOeSHzjmMC5sVr+W2
	P0S553R64kknFK9Ow5ElDbKQRiQGw2cEVWITU/2qh3eBhqg8w0PdqWugefzQsAO/rcoGtiDep7C
	Lnob249TlZM9As+VffNzKPHlph/DZbmaCO5TzRuTqMKpELMiuz0AFZZVFzS7zVOqQzbCaNPLzph
	ZS38Bj+kYGU1gyHm9FB12WQOdeH+gf+1McK3+W0c24gNpIBaJUV1NE/eXnQlSZrqO/lZKfjMx7W
	AeWeigZtg=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571886b3a.55.1797011099690;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9SNcBU4RoruT
 cG6y2iNxbph+YOe1023z2IKV8Go70fadE8EkfH8jWzyKWIc6Iep4uXnKQmH4edXLWvnEZg5I5q4
 gV6eZwg+vcJp2hqp78INwvzwmNdqVeg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX81DchQGn42iv
 RJHEHtAorGkbsW18Mqf2Sz+FH50/EGylfyQeNXotfGEKt4TR//FiwQC82bG+RfM3tQ82C/oQgBX
 nb1HvVzorXtraEk3Fu7gLbH+4W21h0euN1w+TTQ4/4XGWZC8MojgZ/7MJJNp/EfW88/Wnov01c5
 1Y/qkxBJi9QE4WCQSQC742P1dAqo03TnvdDnzYAKGSISXSDwvbtJhIR5lpto4KPYLtpO4Hjp4vO
 wDiGHmJLb4UMQjATWn4wlx0yVB1H+jr/1GwEvjxYT+F+wfRI8322HOrummf7/QqD2x22d+m6BUb
 76T4D2ja01AxWsTT5ceeSah/u814V2JfHZqJj046DAlAZHTAIS7q55PNzDKNSVw37Ebkx+0PtPR
 XbBmQqovMFrhamqUMnlvNNBMdz3qBiFN/bWPiyUUum+WiNin9E4Yh2mzfjt0ywdAoIwuML5ULdM
 tSmhdBiQnzWd/HniljA==
X-Proofpoint-GUID: 13CBEeMm7E5Y3f0mTuWkiwGqm3GRPJra
X-Proofpoint-ORIG-GUID: 13CBEeMm7E5Y3f0mTuWkiwGqm3GRPJra
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1

