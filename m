Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906037;
	b=zq4EUo2T4+YTLqkxLWE9aBoBYHEpUKxUq4ATclOMbVIalj43HgKQZr4B4qfFqiphuMtU
	 8tvnOHNJamMFqtui7l2FgXPxKC156yHm0zJ0hOIM9kdrsAjQ+iZ8/lJOuRVpj351Fc9yA
	 NrztYVzYEHcM/KB6XZ6h1r7CfepJ9H/YDsjupefadky0elKweKwZy8AHq/ZmpU5CEde1U
	 mOOxARgixPspD/eB5O0572RCPy8k5DcOZcunfARzXRuFHuNHViC1LxmLIAoXNE/krUoQp
	 fWOTq5hynDAqb5APOzYBHwoCpYbJsbCEoUx5rL2Vq1xaEmtAiUFmnDNOAEcRDUnQhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
	b=hHuTG16PYIwbpbSH3gja64itbkzD8RykvHB9qi/3grE54WmfKCj5OHgy5xq5Fq2Dcoum
	 lLu5JFJxpRgDmdhQ8whjyWzx0OKGYQhgN8Vr0KRm82iWjNOGdZDj+saFlyeS/KcPLCPXV
	 UAYnNsqCjColvkrVJOQDFhotdncO7lUGcpjKxoUoKANp2IO9tWUOW2+KHYBwNNVHO6MwL
	 3tXC8zHFeALSSwwm6RRZa/aaBnEcfuoAuURHEHMlj6u5XIUgCulKfnY8u3YhaJhLqwTen
	 kotCPg25grIPV7oGhEPjIpO/5mkNURlJ3S6oIjOu8gQO5JjlsQZpQ+CVAYe2Bv0gbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VwCh7bDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5p83YNP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9459D606A6A3
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9459D606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VwCh7bDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5p83YNP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACHvbn2750261
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=; b=VwCh7bDYe3+jhWeB
	DAWHlLHhHRuyK9fS2q7KGzk+0V8DlCW/5T86CUtXxdUFVIbygX4qiQ1rM4FT+pei
	ItCc0LsewKmZgasXMMCze77JESF//OUGzzjfYnRszTNTDZGRPEpxD48dZ8VhaHqf
	/qoScdjT1u6lbCIS6e/EbViF2bn7ieEadR9iJg2Yl3uQYM0bQiSdBGSVfNIDMx40
	7NmbslaWlPBkEVrYZpnAqebMgw7WvNI5cHk/mjYcKB184weFrFTZRB9Bwc2Kj9ni
	qI6okvsn9eYif1t/k+QEXw1asxtQ+IVhFkubDB5PNQ9eVTiu9NgnH7EjZwq/5Ggs
	345p3Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc6am-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so17366151cf.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906035; x=1797510835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
        b=g5p83YNPUE3IGYeCYTI5D+jXGgJrmi8UUaci3CLNczNcvipjfTFus+uG8VNvbRVSCv
         7/KY1VrNqE0M0FDF8Sv3RlqHXQP+NezUMjWgRmZSnJGW48CkVf3fWPALLtjoVnKWSWA7
         VjRaWwyTq7YpNdWEGRINmcy+qSRNTvorKWPjMYUuKWOMnCxE4oUup1YmAHyszvv0ytWb
         hmQe75hvRglfDRggMwkWVJeZ6jA5JWM3ACeySC9yEL7xMiTrt6RiMDFbrBFZKHu9v3IQ
         pnwa4ZZxqgUc6BpTGRLuIY1l/OyLW9yrSb2nk0VZz5QLLbgg9Sf9Mxceffdvc5+tb3D6
         1gwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906035; x=1797510835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
        b=jzs4QPGDXdjruAEf7uptuqXm992yoQ+QKAk+W2kL2enO4+keThsZXyRghbk7mv8l10
         /RTd4SbJGcR/b2Sp8e4osdtZ63NcZoq+oEkOJQt6qmojdovNfj35T+uDnJ5gJ1aobPOP
         vN+gtR6aWpk99yvu00RoG/AbiO464bzyOsXQA6NUXyfBY2UdOOzspM0wG63eVhRq04PE
         t28SqvHDvAPRgaGty7aQk2GLYJADzK5jKy9Bf1R8ob3WPCNG1rybv6GVp7EpiJ78LCaJ
         2NyXbGBNpWUA6A04g5TzPL4hFSuSo4fphYLUiVOh9KJRHGNUAkeXAbGXuk0ZOBTbFzSl
         +0uw==
X-Gm-Message-State: APuU4Z/yuPvtllhdrxjN5EMogfo/kCROYurzCon337h8jZXCspQhZmsO
	seAN4JPDbGn72TFwECElKEkG031v3G19WaIRzT/BXKpbZ0hhfozZHP+ppls0DoDhxZurQHQtOgD
	uLh+6Qp3oVida5+qDHjPTXtxm0UT/f+SFxvmPK4NgCCmYOwmYZardMrzUdtUC6sLNi9Crzn6rqA
	==
X-Gm-Gg: AZFdTZeOXDR76yIjXNa3V9C7T5Pg8rwHuLhrCRMvjtOyVTDwgD9FvqO9yXDyoaHy4cz
	LxAXg53a4BfgpCzJYM1uxi7INjyl6/Jdt6jVQzbSuyBVdKOu0K52TO11WxeQjsiXVvbwWkpipNn
	R6cCMteAumbzmlfn7UfkZWlX16HKjbUTRf9oixM6PirL2C0Y9MgBR0X6dpeNR+3M6GAVkK3/Pos
	Pcaedjnf94wRnNdvmwfIIBjXULWMTTmbs/dHGbs3k+4D7cyY5Et2Mg3AAab4663XWFR6UWelYaG
	KxRJnVTcMjvJ8ZHbu+k+n4P+c9p+N40dwkq17nDs/GcWEtwyYUXXiQHIpN5ET3bIsF2vK7EmnCX
	cH6APqw91Ohe8y+5GfYdvHNDdOqLrdAwHzhPTGapCpz9qFalbAQ/Ky7RN38sj62ZwgD+7R67e6w
	LlI+EdA2+ZFmfyuXlghpP5kWivf8uDr3m+UrKklbnlUmravcLKnfZ7vw9Mn6V6VLGrI/4doqnRx
	P/2EIB3zwnM5rE7G8C9rM0MEAcq
X-Received: by 2002:a05:622a:40c3:b0:55d:2e33:a614 with SMTP id d75a77b69052e-55e8a8d926amr33828111cf.3.1796906034895;
        Thu, 10 Dec 2026 04:33:54 -0800 (PST)
X-Received: by 2002:a05:622a:40c3:b0:55d:2e33:a614 with SMTP id d75a77b69052e-55e8a8d926amr33827781cf.3.1796906034399;
        Thu, 10 Dec 2026 04:33:54 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:53 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:47 +0100
Subject: [PATCH v9 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261210-cci-imp-v9-7-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+KV6gHC5BICc
 GKWRIf80WT0f+u/uwZEeZAxWDWYFraFqOCqzEiE1ug20gJhU0DSkyXagrCsYIihzQTUOkjB6856
 cawHhh2vqMnCpe4tFq/HGE1z8Zt8pXo=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a9c34 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: N7rH_h7O19ndQFsD3oer0MTgNCM8RcwN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+yr8rswo8Xxa
 HFz56wwm/UOT1qpaYMv6/fi+21Rzs/3ZALMaaPOS962kpbk2PcYjqXvdRM566F/Hz6UpPQHq2fB
 4VUAUAOxYNPtHmLynFnepeAOlpJlOZicWHemRfXTzM7Rx54ymqha7cLtKwJ5f4ViR198v49bUb5
 7jx4fgjSmfCptNsdFrVz83CRsg18oJIrZW/fUZnMv1EEFINLfqNcwzIjUDl3a/AMN5yyKv+PMzv
 YZBRlpYkoCDMmxyoQ0NTLmPw+lyDytMZ5dqYusyx4OP5EEelVUZ0kAwoGmkNLql/dk7CSfIdH23
 61TedcGVcrKBXvRtdzeXJug+Fg9NAj/HXGFOJ3hzOA64XD2zlbm8E74K49dcbOgnXeLHENFS3HA
 /ITWnpEq/Hq9XzxB5GcChs1v9NL09zX5wVsYfryA+S6v6KCoVHyMXCv8H5uBVHiUq7zAYFba52o
 2odz5CYi9UsYsPmzJgA==
X-Proofpoint-ORIG-GUID: N7rH_h7O19ndQFsD3oer0MTgNCM8RcwN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 966a888e6daa084d05dd8dd2b5236edf90e57037..41d69b1c4203c2db76b13445d18ecce26807871f 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -88,6 +88,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -472,7 +477,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -493,10 +498,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	ret = cci_run_queue(cci, master, queue);
@@ -529,7 +536,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -557,9 +565,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -571,9 +580,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

