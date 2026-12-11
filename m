Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011121;
	b=Idv4bBkryXNzgr5CRmz9Eu/yyOZabhS8Jq7dtuN/n63UG+l9ex5K6wyewgca6NdQtyTK
	 oY8ZOfMreu4hWGGY22yRi+JXkK/y05TtgJ2xIpt82w4a2Viq0+ibgFc25LBxQN9UBr9GA
	 45JYa7QM09dneraGnsqIon4QUjDlwmnekzEdzDixYpPqnbljuapccnH2J8nEWsMJRtNG1
	 dQmq5qtKYEDX6tfGB2T25p5hTx+oO1QAbYEWXHX5rKDsGo61jk8CVmZOXwzD0LEL1X1li
	 o9Vq3agj47xSyTtBUZC0mfOiIGhpgo2j2Kfr6u3PmWzHp3ttwvPydSE8PlK9qJIWI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
	b=2DQPackH2WtiyQJUloCs5u1CEVD1sJVvOpoOLTx/QCKo2TvO8C2HNMk2y0rI5t/kSt/P
	 NpH3Tej7RuGIVOXxUvwPVedmNIocClg5lbB3NHp+EPUZ0ptnp2vD69OQQW4XjwcDvPcsv
	 D8ld8Ih6o6uV2TlMdErr+pTUnMZsftHAmPjNzq2MipTmCoAgki+0UP28Rqea7v3UT/NWw
	 XDdKHQRnU16oqQYXqoZiPsL3msulas4+I6KRKxID15JLCQX8ryM7a1oWkkEWSEutXg5Hw
	 ne6ULDtZUbVLAHopo8fi0ATmjvpgmgambArWGnQMWuBh+EAjDallNwo/N9fYqH7XL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8xwpIpS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brHBGdP1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D1D606A686
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D1D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8xwpIpS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brHBGdP1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuLbx418057
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=; b=T8xwpIpSgoe1Y029
	gZv24YurarmLhk+SVvpi/4pgmVAA4D2rwTyNRey7RwfvsRnoey9OjPGUB8RZF5Kj
	Aa/ZG52BScHHNA7rYNJzEu2FSLn+39mAJ/bI4i1JbWKPL7dXN3MdGv2+Ap8A05C6
	oBFB70Vcui9yqzNW7OnxM7JzE6uRzSkAPR9An8PhlZRi7eZ27RqMu+gDC+r91CyG
	Hybv1FtZgelKZDiyuUVPwvqvSu9XaaTmQyhxkEwC4KSt2iq7gStBMJY1wJcphDaG
	6mysSDc1+QlgJyp0gQxV4fCN/eY5/tJpg21T+6N5IjYXQoDE7svnSlO6M5Bjq8oR
	2zintQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdchss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:45:19 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1064422b3a.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011118; x=1797615918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=brHBGdP1Cs8IqYc7NBSxG3o8G5PB6Kr6vQWceKhroBR/YivnIYxFHhosab3DvYy5XB
         ledr8oSjrJV7L/VAdDKvt3qRluoh6VoSMuFpiN2PX/c4aG07fuZJCKnldyf+/5xQS0hK
         F36WmDsKvrt2YVfkCws2G4nAsWBofUV7vmaCtGDjwA5nTn8bdg1HQvhvRqffq6rTv3p3
         2C/BuEMcDfukQVOVc6hPXW5G7/QVJAUXv5L/Ag7GDrMk/bgKSGYzpLv1uqUHrFsPexs0
         uT6T+zYN4AYVmL9ie+4nyb7GHNJJjmFQow+AYO3jxoA0pIPuj+PN9o0jNe8InL7YXY1Q
         wcqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011118; x=1797615918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=dAUMNOkmVdcTEZNU/B5kVSYHIhOzepjwiUMxE0mDjopZlAQB1a1JBh8kVaVdTQMVoF
         hPgxdHPv6gGxjkHxDgllPSObYE4Ot2tOmjNkAuHQFbAXpkMKD/w2AooF1aaZX3D2MmKd
         keU6MDDrmUr7V8WpQTBRRfG8l5HFA3uwfVVzu5LUKuLbr4CpjEh7JU6jNnRQwhPSgETg
         B+A5UkZ2KwT0Dj+h7Wz7FEzv2JfaHa9aqmF/bRLRqOX8E+cufCzcZDYCzOb6/W1C1d/A
         RidYCo3p4rQ+eUwARusfrjOiufjHKeA638cqOOIm1QHPhtVbpV9aZEK7p16mhuCviDAY
         nT/g==
X-Forwarded-Encrypted: i=1; AL+hErFns/M0MyDPhUVGc8ps1OwCeXcybkpG/XLc1aTwTFWxfl7h3OfdyRYBQv8NZ5ncCF8l0cSfF0FLOO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK7y/0ISZcfopnrf2DROddnMx011sg2pJPdFz7XdVcdKJ+3yxv
	k62gxVbmVjLZy6mFPj8D3/IkEhy68pdSkAv8P2ZBjznlGdS/rNFqPLq9XJSJinDRGQMCuE0+vRy
	ZYLgUnYdqq5NPicsuWa54kZVF3E1bm3rqcDYep1oBM+yUJcxXdGcLAIrLkGkDzOc=
X-Gm-Gg: AZFdTZdVyhDYIpaeIVhE4kiy3btCU+EvSCvNhZdwo7PqjDsfqyMGinchHlHhpntArBZ
	GeT8eALV67gp3ZYAy8fZkwbTfqs4m3po9Ok+XbdMUSH9J78dZebn/5GBImFM3bIuLf9Cli0zRx3
	FTd2fmC+d/+rTms92lMaFLkt1fsvU7P3nrFVnq+7rHMjGu0IvLeUoJIavHG3VPRckNu30U1Ft/l
	0y4HHkk+tXQWpHA1BF9fZXHeMi80xynsDs6PeO6W/g5k1ViBnhm+//aUbOx96KaXj7821ZuwV2x
	0sdpspCQe0tmHNKXgbfOe3ZaftSrx0j7/jjqOIzF6D/RLOarBGhhfal574fZ7BqFGZSGjUk2zsz
	reWK9KBwnd1D6DhctBioysswTZ50veKqY2V8n/EmbrKdtW1E5oOdt2yYdoLdPaZ+q0WJWj1ZqNz
	Oft94h1AM=
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349401b3a.46.1797011118323;
        Fri, 11 Dec 2026 09:45:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349374b3a.46.1797011117708;
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:34 +0530
Subject: [PATCH v4 6/8] i2c: qcom-geni: Vote for SE clock rate using OPP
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-6-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3052;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=12O4bJJdw0yPtXKMd4F/BrDpuN7GyWFI3kOdbRjW0o8=;
 b=hE4wqIlJWB9dQGlOpRRZf0HlZuBXBuU/stmr97nYjya9YwZLR8sdw7xfLYGKeeBKDqI5mkZts
 uXifqLB/64sAGlS+tGes2mLyzPfkrbno8K3a/l/WallGUPuwsS7Khir
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: luDQ1aoX9PmVMWN6XFed_rcKTpiz5i4U
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c36af cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=naqKnnrhZPCzqLgBruQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: luDQ1aoX9PmVMWN6XFed_rcKTpiz5i4U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/pF70miF26IV
 olEdV3phE7m92bRiKyfkKLGoDxTUImE+9N1y1MDaFOECNxs8no+XFMTr6NT93ahqLjFRSGTucDQ
 J7SUeCnTPcgqOcWxiY+jcYIXnbxxL/vBu3MNTDeY8gAmw0Yff+0U30pOG8OpuaFChFhvBcVxK7e
 xPd0YLGlYP3uVIkboULlSZsikL/p+BDEg3QwMBqU/T1aiNk+uXZ7BxMAR38K5rnxsr0dfAKE0Cb
 21f1hlQawLmgdI3nIM9djKK6TrOk0jCVf+OV/rWoorIi1d6iCzDJ+IFU0WgVQXpD0pFpNwECgc6
 B6f++rR77dQbw74xUsmTfTSdP095Ys7bdAh+ip6V/RBiQx89bpKuRHwdClF5qV2B0Qi/bm18PG9
 Bb5tKbDMNKUiWbI0qmzeAB7ErsbSrQDnly1reY0WeUj/aRm7dx6hH7xR80g2ig3vx2PDLsfiGEu
 0NDaoTyrMWyU32V8KGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3gk4ssuHHX7J
 5NxuBB6A2/MqfIAJHcPpe710IfbXfMqGoI5hqP9Jwhw/2hRTbrPf+KA0BgYsATDMIcxy++EhWtS
 uVyI1AAMUUGHaOFnd5uNWWymsZe732A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

The GENI I2C driver selects a source clock based on the requested bus
frequency and programs the corresponding clock selector. However, it
does not request the selected source clock rate when OPP-based clock
scaling is used.

Store the matched source clock frequency and vote for it through
dev_pm_opp_set_rate() before programming the clock selector. Also remove
and restore the vote during runtime suspend and resume.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 6779719bbefa..e678507438ef 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -136,6 +137,7 @@ struct geni_i2c_dev {
 	u32 clk_freq_out;
 	const struct geni_i2c_clk_fld *clk_fld;
 	u32 clk_idx;
+	unsigned long src_freq;
 	void *dma_buf;
 	size_t xfer_len;
 	dma_addr_t dma_addr;
@@ -206,7 +208,7 @@ static const struct geni_i2c_clk_fld geni_i2c_clk_map_32mhz[] = {
 static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 {
 	const struct geni_i2c_clk_fld *itr;
-	unsigned long req_freq, res_freq;
+	unsigned long req_freq;
 	int ret;
 
 	/*
@@ -223,14 +225,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	}
 
 	ret = geni_se_clk_freq_match(&gi2c->se, req_freq, &gi2c->clk_idx,
-				     &res_freq, true);
+				     &gi2c->src_freq, true);
 	if (ret)
 		return dev_err_probe(gi2c->se.dev, ret,
 				     "Failed to find SE source clock %lu Hz\n",
 				     req_freq);
-	if (res_freq != req_freq) {
+	if (gi2c->src_freq != req_freq) {
 		dev_err(gi2c->se.dev, "Unsupported SE source clock %lu Hz\n",
-			res_freq);
+			gi2c->src_freq);
 		return -EINVAL;
 	}
 
@@ -255,6 +257,11 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
+	int ret;
+
+	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	if (ret)
+		return ret;
 
 	writel_relaxed(gi2c->clk_idx, gi2c->se.base + SE_GENI_CLK_SEL);
 
@@ -1290,7 +1297,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return 0;
+	return dev_pm_opp_set_rate(dev, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1304,6 +1311,12 @@ static int geni_i2c_runtime_resume(struct device *dev)
 			return ret;
 	}
 
+	if (gi2c->src_freq) {
+		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		if (ret)
+			return ret;
+	}
+
 	enable_irq(gi2c->irq);
 
 	return 0;

-- 
2.34.1

