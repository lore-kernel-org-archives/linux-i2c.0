Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588682;
	b=jQBAdxGoFYUWiFF0YS6MWMpbK1ScMx+qRhrYtJ5DqICRoFuHU3dSFYXZimQZgcjLby4b
	 y239ygsszOGo2jisrexb8+5o15LqH5qRF+q44+6AdM6HeUBr9LZva2FE+TDwqlDSNqITh
	 BKtqTSMhxW1+LVfVuwL23u45JE5vhNi1OXCWWOwzKpVffDD0rMFA1dVyP7JuEPwWab0fN
	 bnxrih8r6HKce5tK80f0DgIUQXK/ual4c8NAPybIbSn+9lQdDYM+O76LhG+dC/WDEKx3B
	 rY985xV+wX9a5+bMh2Gn4/wW+oYZxxgvnJRm18qOkPLM2cwQ8jEZKABOegmxntyGhnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
	b=k7O3H/tnt8GC/67QMftSJoWfiJXADjAARnUl7We4ZKsHamVi/I2+wmB0VbRCgptu7/X4
	 CxIZw2TmM7akTcFNiyMSfa7oqDYyex3sr26Npv0o7OXEbW1fd07tMJbgY1OW7XlR3nIhA
	 Hnhr9foJyT7zkOLz2DLcCJZGYKsznpO2CGDKRsowemBAnuKfzJBfAkr47BmZyBiuoI72s
	 2WHAbHga0nDrLEtaisBI/jkNJ6uc2d5IUB5fx1xOYqXb2kps30Y4PK3mq2mMlZc6E9fuQ
	 inCrnNWvO32aztOXJqx25i27EBkNJ8E+HxuwyrvHT6A6xRoRbOVyIT6s9wXwY899+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M7LJiTXn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAR2Itdt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5403360A2625
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5403360A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M7LJiTXn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAR2Itdt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwtB1844581
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=; b=M7LJiTXnQ4I78g0y
	nVFtIbkI5hJ68s9pQopNRxxn0VN0V7qctvR8QpsnLG8OfUG5W1oNpieJJPN+6JKo
	j8CJHPFvfyf+oexvHbirFohafHW3We/5/L0eW1AW2oPFnIDHRup+cYGsbtkT5ys1
	69jKRjkKY6MalipsuuQmcPYZf+PUbjalUDIM03/o2KkKhutdrZb5pt8anfkZy2ya
	QTmyYFw4k1UhhDr5uGI5uH6Gh4M/IkSsQr9jhHq8uKwJVRivReifrNcC8EAvbqjW
	9B5BU2+L7i6LGuOh7CqJoGhVQzMV05woWvVmts/tsdUviNb+4vtz28ww/YxVlSNq
	1TfLzA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so308029785a.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588679; x=1798193479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
        b=CAR2ItdtPmsNei4MD23mSDAc01I/ZXejTWwy7Mzm8rhFZRSeVKKtGxfdhY28DzYeqD
         o2RLQaW+NlmFj/MM3uuH3iFONTu5LCerS1pnYoQ//1+N2hzGkUlHeot+XSUN8OsEsbQl
         Vxhv0Q3m5eTrEo5K20itkNvn5QajYXjjdtJIMaTXreOyNakj3zAuljtoIk4+zumOdMnb
         lKaT6IMwE1mEMXh1EY0nLTvfIkpCqebMit2wfBTj68lE1QlWL12zstSkSJeuK5+L/2ys
         OYoEqhrw82/X6x6QsMV8apdK2RLfF0xFSRRGkGVCT0zJO7ZfIsKJpMhUZ6UkeRkiFfz3
         ZDRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588679; x=1798193479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
        b=Z0f8cUq17SJ1f7NhgfoMdBj7O/DcZ5fu+BevgQdi0/CgwHCIHJpUhiUhYI0vBP9KdO
         5jcNEEEDBPiA7mV6zH3fbTnyi5kuO9vuXiDjESCp9i1D6DBS3wU6bTciFnoP2mIriSAb
         IbUDrH4dJRc2Z0VdC1hbJ+88OqjQkYeLJgfNZJyzuNAob44XAY6gKs6o0tOSWFyQF4DB
         AE8Mh02KNdoDGCujtx5KAtn4NVlovUtb22mPZE+CoEHCZBRSrNoqD4y0ZMWfYqXXDRhb
         tyJJaFBgwCM9LHIj+77UYNHMvI0bseaMvG86SqWxJUeFXyVn/tVZ+44VUo4gb/ZJd5EY
         drVw==
X-Gm-Message-State: AB4q+uFsD5Ow58cVXgmB/MQWSFKjVIk9gdnPRVTNmvUX5Qk42VKsJjTe
	ej8Umgyd+krAeqRJqdnIsC8/V2bOSsJXM17S6qP7KVtp2Mn0gjLW82s6xWG9NhSoBhI103/3a5V
	KsVEMzKzjEGvw+gROmUZiPnFgRb4pnoyfkHDbd4SrNBjyJGr7MaEBy/H87xjgsbg=
X-Gm-Gg: AZFdTZcGD5e8ts2TLSOg7wSMTj5OBtHNFDfLEb/zyDGLxgWkyBiC5lyJTw+siDGZq6T
	ka3v4Lc3CcR7VpOcqxQcwNSuzT4D36BtVikG+gnW12KiMqFFg8nlItlR6HNmrFM9NT8S/wwjIQG
	j+QZ6iLrCs11HvM5MOajs+r6tiyoKWrW0O31dXXdpCll8X3colVOA0F0bQXWGnv23RctafGC5/c
	kS/dashIEv6ZvHH6h4g1dXqveDMh3Hi0sv8ekFvROpZvb0sNW/Ea5w4MY5ZZpuFi6o8Os2VX77z
	W/Om1UHNhLLD3ebcL3TTe7BOQo0NGfywzUfVYSAvDhVtdv2zztyzkoDA53vfTP9fYghKAXEs6Pw
	0YnJsYTonibVvJCBCFzmS8/q1iDRcQFL1RBiGf4ZUYYeXyFD22++V8jmOwqm94ePbK7HOBjywtY
	CjkWh64eTACps7w5LOl/s3Ho7lKtRme5BPraCTE1cF7zYMQAhjfls+ksCcYO0aAtBg2xFrYpE4N
	MnLgIl0tUaLTXC1zmfq9sjqCDwQldSmppjayS4=
X-Received: by 2002:a05:620a:4594:b0:949:6f9a:c049 with SMTP id af79cd13be357-94f121eeec0mr976992285a.32.1797588679329;
        Fri, 18 Dec 2026 02:11:19 -0800 (PST)
X-Received: by 2002:a05:620a:4594:b0:949:6f9a:c049 with SMTP id af79cd13be357-94f121eeec0mr976988085a.32.1797588678822;
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:12 +0100
Subject: [PATCH v10 9/9] i2c: qcom-cci: Build command words with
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
Message-Id: <20261218-cci-imp-v10-9-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-GUID: trsVubZbRNnO99e9HaBn0CMfScWaU1sn
X-Proofpoint-ORIG-GUID: trsVubZbRNnO99e9HaBn0CMfScWaU1sn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4AXehPXUb0N1
 hfam25n7pSsONZVNZQ5wqd+dP8EIxKMSQOAwPnE/En4kzGXzvqeE6bz19O+zrt39hv9eVHU6uut
 990uX14p6tdBiJhDau4UXg/u5ORu5wnDeLXLHvi7rGYbjuFfbSi3p7DXvNfAFflPQysADnoQcDO
 4o6yWzDsdFuIfThFdynQPCUAEuRkCv9S3mi+N3Le7yUU2dcUvLdtL+irSJOlQo6lLoQXW0dUg5h
 HHw4O0OXWTb3m2N3I62XGhn6BtQoRMjOj0DSuZeS6oSMQuwExoZMTBRDSf0ukKAlbEl0Ah4sTEe
 UQYmVkcZBtsxFnG7H3Kk090V9/TZbCwwiJkbRK0hEnjhegkFhXiZESFwWlB/xP4SSS4ZaIpeQ/1
 JgQdu/mLa7k4Dh2Z8hn9hFCzRlpwQhjV5avfQRVkkRKhe+hAQh+zrHy6AI8oNP+YfeOTJ4qIfoZ
 P6W0sF6S+8IXH2KqUiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7IR82vHyfGrh
 oxYmXZeVaBYe2Zih9UAu9a54UVb0fthcVM4p3zLn8hNz8g7i+rfcp2o9NRPPYCcghXjqMaELqSM
 d4utcvrt6pB/t1J1Axc6JmPzgVjeDrA=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=IhszoAw819zHkwKpO0sA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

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
index f3b84d022047eaec0bd05efbcdbed5b1f6156d33..4a4e30ead26be5a029f3e8e0d1b07f6bf0c36bac 100644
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

