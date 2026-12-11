Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011083;
	b=aJCugFAzC1XSD8H3YHfpWgZ82QoC1inSgQa28bzH0PBd0rGRS1LlxsfNjVIIvSP3C5yH
	 mvBHY3FnMjuwjfpYtjE/bMqbb/cTdFLaMtRfmB70ipC+rdWcjDkMTzrwCYOvHk+XD5JH7
	 VPaVvnu1jgO43mxG9rvGyiAsECnY9DMVmI0y0fbLn4vepNfHxHekmy9Pb3EZO3kvzoql1
	 KyQRyF3w6mTcJUEGzJQiZEaNT7KIwNYo/ih3ht8Dd1vMkKZ3wvkjf0lo/cIPLfYTvTIJk
	 XIkt+HLjcoEZr9Ry5S0YKX45vyzQfp80RRKbFGTHj9BoMWnd22ZtK770tXXa7Re/CfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
	b=nLp/v7w+uBdCvcrair2VLoVQfKmQA/DbpYJowRTSX3oFWlxuojcaPKmA7QJfMtkx7OmD
	 YUPdkkwg/rouAPyb6mAELkuJ8jdwOGfm8Mw0WBX3lb3PZFFVM/UFj6marHxFK7btOzidB
	 GwDSBj7fib+DvQ9a6qYnyvj3gA7YQU7ZZUclQCyu1u1PoFupHLJR8YQVuVcXRbWQGVy/A
	 HgRAMKLusQCkmPgXh28G1ewautq4UejuvSgd4ooFQjRA5L8xi1DdYkkJO453iOfLtt3mF
	 QWaxOjikzn2KmSfTk6pxT40aPcS4mTkjfUMYChXMju+dcczDsOA/jTl8N/TULPbCWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a3J/kzHH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A5E606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3J/kzHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuOZ3787675
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ljzEvr4jjo6hj32Bwjtv3w
	+JG7nXXx87TNBxLnn60iA=; b=a3J/kzHH5ekqc7+7NVmlkwIJLUq/4eAmeRa8sk
	PVvykEUogzYaH+d6xl4NK6nNzOOpB+veLX3mAEyZGo4gFF8r9xnCIMEZFDLoLGRH
	064tE9TCl6tkEDxNUz9vcAGxedA7kZCJ7p7teNfgPA7UoTovRkCeRRTwPWyqBcyE
	TJo1+Wzhd3EhcrXWkb1sBSxCWoDYlT852p8EU6Nh7JU14hUHFgHWOCjwoMr0f6ET
	AqnKtdW1wqrDjn1b8t3L/z4iJIYwvY2GS8RGT9b0jgiJK1+59Vh8FPuBK8LuWlOZ
	vQ4J4ivqLKaRm90ZMmDaoLmaPcbBpAu8iSy7e9cpFAOqEo0A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2mrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:44:41 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso770739b3a.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011081; x=1797615881; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=JgLqzMabkoYpxFEo/7+0QNGairwQi+YxmnS5WfhUPoYL0rzuX83M3PAyiCkTxzn43Q
         YzsDOqGfvXBy03BOmAnLMtE2/v4nNuU+ljOIgncVyOVeKkrU6tKreVNRSEF8DZJJYc5F
         7HPx9+JWdQ/MxG72mCMFClz9KDVojUDZ7npJcfKfrMBWmhYKhdRMbxmEV3f/KX/nNP2h
         LwPMPPgwOQQ2X8ca9AHv82YkVdENfg4yzHsI7VsFjxwikCpgs6pXyge2cmN0Psxdcd3Q
         ZHLvyT+hqXYfCHtL3Q9AytzUaWhNiZ1M7XwVZL6ROEfF9IPE6556s/rN4zBQmbTJTkD9
         aBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011081; x=1797615881;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=LYTpUSstwdhrWMmOJvaMdTmpyFzV90ZhRF00Zmvz59BXHW82rGK5K0QzgEqRj+lPIS
         /yZGBXFFBYD6N/T9i4ZnByOEwnJqCSx6U1rMnJemSvb8P8GB5t2HPbCbYWiw5JPE1PMQ
         z903hISDwFFBBV138+sHT2uCPEW45DoGdfy9kyKo/QgmkikR67rrg5f2s1B9k+IPz9/1
         LvubT/dlCHOdZbpGguNZ35sUnaqIGD9SwK00Yb5wHEUpXeqjz4OG7YQ6b3eagElXhhrh
         Qt8blCdrb6K7ajifAhMvRrDyiesfrMrEWrwKrSQqveZnT1gTERfvZzAy40XWu5PZ5a+d
         pb3g==
X-Forwarded-Encrypted: i=1; AL+hErHe9vi9925rqSniJQDQTJJdrVyoO0vTak9xSLSitJvlIGpkXNYbZfEbvMgMYlwqel28tzCh0MSdK4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/CCkQADll+LqxwwaUnrwgnPXoEdagHL7xoWSbNXniObYD0l0u
	bHCwbVefmZP6VP9Uln7NqhYjtuwZY7Dc+tvXJKcq6dcZA0hIx5Rx9qDR7OazT0d3s+e2UvnU7sh
	GN49/1zray5rlPrDiDPG7ZoQQzo/c0q8KSnvOoWnW1U0AxyPgPnev5u8WRpF+r9w=
X-Gm-Gg: AZFdTZfQXVSAyqx4OrE+PJYVZoqMxCdUlYIV3qLzWYvVxh81BKE9otTJO1Fk02gdUcD
	BB65sI5YBSFP2WrlF4nM9nBMUtfOHm1MdJOLkHpgtwOl3rRjjtKXGoToyrM7AxW1RXgsY37Azjj
	jUfopVf4doahNDKKCtSomxo5pyMd1m1FytgpQSKCst7tjLSYSwnhYBvUfJW+NUU9NQl3XTXSAyU
	KdkYi4m8cW/AfYdaDyx6tcWWErm/vECisAEJcAIblkRsbVQm2GP+kXONGfiexHtMK7nqz0nNsq4
	xXY8EW8RydF0a7RCxYc/sI2aTfUqIbT/KD122EEpHAcImA2mtnrLRuem9E8s59NUtqhTgf0Ag9j
	QYrhrOyqkcUPIBuEgjvOzwgcUjMAmsFJuoGjKF4ghgKR0fdb2AYEF3jdT7CBHTXvzOAFgVaNCsq
	ITOztS364=
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314369b3a.43.1797011081059;
        Fri, 11 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314355b3a.43.1797011080489;
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration from
 OPP table on SA8255P
Date: Fri, 11 Dec 2026 23:14:28 +0530
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH02HGsC/53PTU7DMBAF4KtUXuPKM2kdzIp7oMryz4QakjjYq
 VVU5e44rYRYwKJsRnrS03wzF5YpBcrsaXNhiUrIIY417B42zB3N+Eo8+JoZCpTiUey5r/1C2vX
 veqLU6dn2uktxuCUfBxNGHadJz8b2xLFDZXyDiNKwunRK1IXzFXw53HI+2Tdy86qsjWPIc0yf1
 4sKrL1/4wW44BKgBWPBeUfPMeftx8n0Lg7Dtg623lDwh4Lt3QpWRSiQqvWWrMA/lOZbAQH3/9J
 UZe8NCCVx1zj1i7IsyxcCaA0N0QEAAA==
X-Change-ID: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4526;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=gwFOukTbqSk4rQUGeg8lL2ReyOCY4GDupNpX0LxBeXs=;
 b=LJp59xTqoUmw6pi0uqJ07Jb/KuKV2KJnN0t7KYXMGiXGfJe5BJOEtUVVZo+1prZjYZPtwOCGx
 JeXIX1SXeVeCtB5YmxUfZJhWfhh3iGii6PanZaooNRYCeWt4A5vqe/E
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: gfhAZLSCulaOMyhO-oB2S3vr7dgkpmyI
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c3689 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2LTROXezBIF7KgQVBLEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX6/hOYjJONhJT
 vadA91IMinIRDosBd5RWXxdVrmX/lk2yyv2c4x6pJIUplvurBYQVV7m0MXW0h4EEZd4TXuBBC76
 iWVMSLyUyKhJ9Mbpcps7At+EUGSX3HuCgkVysPF+B8iShcG3vSQin7iAXaCKz1LbkeeX/KzJeSF
 PptnWhycM3C4ESdXb6sA4GraUlukKv1WdSKrsWRts3KKbvSZxhpQCaXGsLbSDBirS1ZCaCSKgpW
 MqEUSUc1GS3aV0oPdlOyghOAAJfFsQzLzth7peMllBnTY0hKAyzU7DunK31pJP17i6n94nUKJtN
 fdGCt/NBeYqTrNzDD4MMfblHnx+PqjHauCeK0NsIv5k9QlMzka7FqT/KwWv0W0cl+tvnrNpafqU
 JvTeDacWwFk4iPDmrvKEijBeNVApEM7mHEBFa36L0NaZpnB+X0h1K9zme2dY8yCtE0Xvogcv0wh
 GCCdmtW3DC/l3LMou9g==
X-Proofpoint-ORIG-GUID: gfhAZLSCulaOMyhO-oB2S3vr7dgkpmyI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0Uf/UDv7VGW0
 O6YUID3xlo9/L7FZPPuaPTjZkDQY3iugy1XPaCeIxh7JVcdJZ2HJDG9NXYlDSsySfAg4tiASeAl
 K4BQsEs8cQ+yJt18TOLLDu9Pu21QZ9Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

On firmware-managed platforms such as SA8255P, there is no Linux clock
handler available to determine the appropriate SE source clock, source
clock index, and divider values for a requested protocol frequency.
However, these parameters are required when programming GSI TREs, where
the hardware expects an explicit clock source selection and divider
configuration for the serial engine.

In contrast, platforms using Linux-managed clocks derive these
parameters through geni_se_clk_freq_match() using the source clock
information stored in clk_perf_tbl. Since the firmware-managed path
lacks equivalent clock information, protocol drivers cannot reuse the
existing frequency matching logic and instead rely on a direct mapping
between protocol-requested frequencies and performance levels. This
creates a separate clock configuration flow and prevents
firmware-managed platforms from deriving the actual SE clock parameters
required for GSI TRE programming.

To address this limitation, the performance-domain OPP table is treated
as the representation of SE-supported source clock frequencies. During
geni_se_domain_attach(), the OPP entries are used to populate
clk_perf_tbl and related clock performance data, allowing
firmware-managed platforms to leverage the same clock frequency matching
infrastructure used by Linux-managed platforms.

With this change, protocol drivers can use geni_se_clk_freq_match() to
select the closest supported source clock frequency for a requested
protocol rate, derive the corresponding source clock index and divider
values required for GSI TRE programming, and apply the matched clock
through the OPP framework. This removes the dependency on direct
protocol-frequency-to-performance-level mappings and provides a common
clock selection and configuration mechanism across both firmware-managed
and Linux-managed GENI deployments.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v4:
- Collect Reviewed-by tags from Mukesh Kumar Savaliya on the geni-se
  clk_perf_tbl and I2C OPP vote patches.
- Rebase onto next-20261211.
- Link to v3: https://patch.msgid.link/20261015-derive_clk_perf_tbl_from_perf_domain_opp_table-v3-0-5da1096243c9@oss.qualcomm.com

Changes in v3:
- Added a return check for set_rate.
- Remove redundant source-frequency fields from clock tables.
- Store the validated frequency in gi2c->src_freq.
- Use it for OPP configuration and runtime resume.
- Preserve exact source-frequency validation.
- Simplify OPP level iteration in geni_se_domain_attach().
- Keep level initialisation outside the loop.
- Increment level explicitly after processing each OPP.
- Link to v2: https://patch.msgid.link/20260827-derive_clk_perf_tbl_from_perf_domain_opp_table-v2-0-091697dbeb02@oss.qualcomm.com

Changes in v2:
- Add new patch to remove OPP rate reset from resource deactivation
- Add new patch to vote source frequency via OPP for I2C
- Compress the SPI, I2C and serial commit messages per review feedback
- Drop a stray blank line before trace_geni_i2c_bus_setup() in the
  I2C resource-initialization helper commit.
- Link to v1: https://patch.msgid.link/20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-v1-0-61171ab1cdce@oss.qualcomm.com

---
Praveen Talari (8):
      soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
      soc: qcom: geni-se: Add helper to set SE clock rate via OPP
      soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
      serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
      spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
      i2c: qcom-geni: Vote for SE clock rate using OPP
      i2c: qcom-geni: Use common GENI resource initialization helper
      i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

 drivers/i2c/busses/i2c-qcom-geni.c    | 58 ++++++++++++++++----------------
 drivers/soc/qcom/qcom-geni-se.c       | 63 +++++++++++++++++++++++++++++++----
 drivers/spi/spi-geni-qcom.c           | 24 ++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++-------
 include/linux/soc/qcom/geni-se.h      |  2 ++
 5 files changed, 113 insertions(+), 60 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

