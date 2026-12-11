Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011090;
	b=VlORw4ctzBvZJokSeRHPOAx2169GfyAP5CuH2rXg+/iN3ItRa/zpx7hElYkPR8tHE7MF
	 Fr4IF1J+1FNPsE/GM6O9nC2442R1pgDy4UJB6S1lB5XkE8Ozu2tsnj6SDacXj4bTVL+gJ
	 wOpo0mRj7eiqmeaP3mSZwePdBtNmZLZtxlLgjRoElgMy/7xOfXNcoUWiUWkmf6RURHHZd
	 S/oAOY5yX2mSsdf3V98tVGV1lgrcOjlntIOzWn1Vfvhza875wpZqIoNaIMdWaJhu4RAPU
	 FAtl3y+CyTwke1GQkJtBBkHPeEWbOZ9YPW7dd+IlLze44UO/HpYhYtTVb4TsNxJlhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
	b=jXSaTzLZ98+WlKadhv8DuiFqoCkjTkvHEY7sDmuK10/xDMm5KJH7/h2KnUZMz6twHv+K
	 5JGnzH79Ah4D4F0zIsSDEBHP15p2X2owUn8bGtOJsQ7FLcw/eCSAzhcOh8TP8IkAUU88L
	 HzFKyJSbwzn2FFGd6MeL0heajU1YhIoB89clTux9y/urns1ey++KM+0DhvlRg1fzebB64
	 WvPnPfikmmxZsB/W2VzWUHQHo9Dqua9QLX1VZRnGYBgonGlE7UUiYGxHc+d58Ccc8tamd
	 G6ahMN9C3dz64FQVryf49BbYrB+pPZmhJPpXCMownaQa3gwUX6PRFHHmd98W92nCRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F9D606A33A
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F9D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuUhe019278
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=; b=DjTiai7iUGX4414X
	K4Sp98/Q2OBrgrdNPHjVorrlnnjVs/3aq4gcb3jDdyGPxTlIHhABn/gvJWO9eSu+
	1HEz+SIsYjVCYZF7gSPlROCEgNKso1SfMZNItqKxEQNdpDWvdZOIHJgLPS8ipass
	yxx4URXe/qkGo0ZsZD6qWV4KbCHUcRyFhjau6aphTkWqSQfqC1Hl0yEguJSPFa5G
	8Kq0xD8DCVI9Nv6qWqQARPlgJ6sxUnE9UjG7g2K9Ms6424Qng7H53baqlkzbOmzP
	Ke5QkoUgMVYEK2dcaJ5D1qfhuJtPQl9gNwZPvZNChXZiIHyKuL3OmkK1rvuOQxUS
	UE6TcA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7ruap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso1880972b3a.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011087; x=1797615887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=PkuPV7PHjsCaenhXpr9SKoFZM6pSS7mg2iOgMPdKqunGsO/eLZcc3G3zr+C5pJLx7D
         yeFSvCQfuyVNf43dzyJUUrzX7di1VBMbNxvFL4FuvihOmjNgxC4dmNOziA1MHTUE2Sh/
         q2y4oPbEMz56NMfWJptbKuAbLo82iyOX11CrfH8W2Bfnp1pjo8x5StBB/XO2pp4Ey+f3
         WNphQ9X0gS1w2BfvUN2Q96Kl1ZWsccxFKGxuj+U2SDhkYn5sv4400RKC1y50PUQHBu1i
         qvAlfUwb+d0pxYdjLNh68jl8IEAunHmHrNA8rzwlKv1zy51jYc07a89mGbxKxi9gqTeV
         QBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011087; x=1797615887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=yzT1I/QXeZwGLaPHXw79edJo5ck2jWMnAHcnBM4wU+BrjF2Zuaqht26w9/HRcKi32h
         Jw0LxO6GS2nADHevjI79hSayMM05FIql10LFFlpqJiLrAWX0oa/u8WgDPXbO3ln/E1o9
         +8C0WWsSU2kXYc8hF6MiIDDoxNjz3KzrP2Ix0Hlw4SIBoVGe/qi8XGtkZvI3ljkswegM
         ijrh4u6OjYNoJWfXL1uIQg4Nzw40HgqC1DdiCQik72xt6f90h8r0CMom8RgL6y9xTFWM
         NmZCsLwIcxA6Fq9r5vmn/SH1G0VehMEUFpM8WIWO6TLrCeDI/8w2gQWtMTfReszzs3NR
         H0+g==
X-Forwarded-Encrypted: i=1; AL+hErEoeCSFohppPHHaSCRuzxZCV3SXfm/aCWjGUQhkvkDz+KutzqceZWwerRbxsW2rH9NV5OSdt1/OZNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlDCcLVVFKiuLjujXTkluA8ECIb5kDmVw90MIOECYjsmb8oNfr
	C3bzfJNWY01hSg3m6/iwIESvJ9ksHdY0xW5bKPwa+MJvpTF53z0LPGExYD9GIUyqqHad9yM8+wK
	54imG2RLJXfgpLe6qSBQBPeH3BVMXMRMjurBBTGQf7nJTFHC0NRQtvpSJzltcp+4=
X-Gm-Gg: AZFdTZecn4ce46d6pF8+TOF6wLvjg+imbHbCSaOPwZrKN30GU4jPYZTgvfMnnPTo2s0
	jFtkMv5NuO5LbvQxO92yK4422p0n38MaUFrEwaVELOtMI+So1rtzkbRjeyZ4fH0QG77flm1ymPZ
	WsSTwcG3UdKwEgGCHspe1x3OxJkAvgE6wZlKvsUcQHe0hxO95gIAhJ6AyLly8xk7TP+VbhdVemB
	KA3uttRWKpV9ZcVfjcquOAV7vwqJqQKh2iIIPQ9vEv+OWw2B6Xd0MczVqZJXiaFuytaA1KabCdC
	ix4r8VpDvvd/HXM8n1+Y/9IB8od2ad91455c36jpcjIYKq3MpNV19Habf1rMayTTf9qYZDbYQFx
	zTN+Wz9BJkP3PVbsIA5wNgWJyqAdgXpNQffCobNl9AFP5+1X1dEklhdgEzmorvU/sBg3R0MUPLd
	Vk5QzbXMA=
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174081b3a.46.1797011087310;
        Fri, 11 Dec 2026 09:44:47 -0800 (PST)
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174039b3a.46.1797011086682;
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:29 +0530
Subject: [PATCH v4 1/8] soc: qcom: geni-se: Populate clk_perf_tbl with SE
 source clock frequencies from perf OPP table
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3405;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=vuUn4yWEa7e1eRXufXiELEjcwBdJodi5IkVqwMOx9VA=;
 b=kPrFDgEbA0w7ixpLU8pneBbiksgJ9nSDYkTL085XEGyZiVkRQ21pS0+rrfeXCEdwdhFQVmJdO
 bsEbZU7fkPxCnVMH40YcHmtmSmLF/1+DCbaWYjMz1ofR9yKcchRAZfy
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3fW9Pa/lwuKJ
 Pxzqzr5YZK289Lcy4LIaB/9No2xqJsC6oxCq1Lq/Msqyvd8EU72jVzM9VSf2y3cQH0f/BKlnmxt
 0lxRDOPz43eg/BJaxHLMVlJB2hiek2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXwIMnSPrWziiS
 6BGGVlG/rlvxgaDQlt7xeQ3B1EJVFvvfzsSs65gC/hQ3+lAwIuoxx11LZ/KP0JgV/tk/0hGtlPL
 72JEYd6nyIlYnZ/L7WEEuCyDpF/yCITpbxMuBk1Bm6ZbP3hrYCSTFeg2bLxoKRhfUwOxWOVwneQ
 rHpkC1k2f0w84/LK+3Ey3OZIWGuNby0ZsCUAaxHGuOq/viLZ64ITE7qm414a0x1L4flW8aoSBY7
 lecukrJGY7EuKevmgC+IGN9Vnt7L3A375PcVjO16s/4oeY80VasAPMPCyiVFIzedvZuXmVZiAkt
 mwDi2W2MkQIdfxGNzDKyY0g+Yk8zWGQPubHjzNrC7U6h3j3WXr88IQzcBz7saF0UrgsUDVsqyes
 4SQBjiOAzujycfAbI3xGFd9pP6bKQ5npsw48QaCmbLWKAouA3+NtLkUq1xFXQTkKYeIxouqgbcS
 H25kFpVkFKtBsP63GBw==
X-Proofpoint-GUID: KNdj_Ie07ZAMn4I1hpG-p647nqJ42kno
X-Proofpoint-ORIG-GUID: KNdj_Ie07ZAMn4I1hpG-p647nqJ42kno
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c3690 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=CVJBOM8IPza3kUTEG1YA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

Currently, on the SA8255P platform, protocol drivers attached via
geni_se_domain_attach() treat each OPP on the perf domain as directly
corresponding to a protocol value such as a baudrate or requested
frequency, and simply request that OPP via
geni_se_set_perf_level()/geni_se_set_perf_opp(). This does not allow
computing a source clock and divider combination for a protocol
requested frequency, unlike the Linux clock managed path which derives
this from se->clk_perf_tbl via geni_se_clk_freq_match(), and then
applies the matched source clock frequency with dev_pm_opp_set_rate().

Change this by treating the OPP table exposed on the perf domain
device as representing the actual SE HW supported source clock
frequencies, the same role clk_perf_tbl plays for the Linux clock
managed path. Populate se->clk_perf_tbl and se->num_clk_levels by
iterating over this OPP table in geni_se_domain_attach(), so that
protocol drivers on the firmware managed (SA8255P) path can also use
geni_se_clk_freq_match() to pick the closest supported source clock
frequency and calculate the required divider, and apply it with
dev_pm_opp_set_rate() the same way as it is done for the Linux clock
managed path, instead of relying on a direct frequency/baudrate-to-
perf-level mapping.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 6a7bb9807f50..06d4e8e56ecb 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1172,7 +1172,8 @@ EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
  *
  * This function attaches the power domains ("power" and "perf") required
  * in the SCMI auto-VM environment to the GENI Serial Engine device. It
- * initializes se->pd_list with the attached domains.
+ * initializes se->pd_list with the attached domains, and populates
+ * se->clk_perf_tbl from the OPP table of the "perf" domain device.
  *
  * Return: 0 on success, or a negative error code on failure.
  */
@@ -1183,7 +1184,12 @@ int geni_se_domain_attach(struct geni_se *se)
 		.pd_names = (const char*[]) { "power", "perf" },
 		.num_pd_names = 2,
 	};
+	struct device *perf_dev;
+	struct dev_pm_opp *opp;
+	unsigned int level;
+	int num_opps;
 	int ret;
+	int i;
 
 	ret = devm_pm_domain_attach_list(se->dev,
 					 &pd_data, &se->pd_list);
@@ -1192,6 +1198,32 @@ int geni_se_domain_attach(struct geni_se *se)
 	else if (ret < 0)
 		return ret;
 
+	perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	num_opps = dev_pm_opp_get_opp_count(perf_dev);
+	if (num_opps < 0)
+		return num_opps;
+	if (num_opps == 0)
+		return -ENODEV;
+
+	se->clk_perf_tbl = devm_kcalloc(se->dev, num_opps,
+					sizeof(*se->clk_perf_tbl),
+					GFP_KERNEL);
+	if (!se->clk_perf_tbl)
+		return -ENOMEM;
+
+	level = 0;
+	for (i = 0; i < num_opps; i++) {
+		opp = dev_pm_opp_find_level_ceil(perf_dev, &level);
+		if (IS_ERR(opp))
+			return PTR_ERR(opp);
+
+		se->clk_perf_tbl[i] = level;
+		dev_pm_opp_put(opp);
+		level++;
+	}
+	se->num_clk_levels = num_opps;
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(geni_se_domain_attach);

-- 
2.34.1

