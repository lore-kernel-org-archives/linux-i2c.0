Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909406;
	b=E43PBPELNxxYKpITQrge/jEkQbJvGPRAdiM7s+tWM48tu+SVvXzdzV3pO5XYkmNH404M
	 ls5g0Br6ZQAOJcRowK7GyWXj+nvWYd49/xQ2FvDsgRe1md6cM0/TxHVzC0RSZEo59syws
	 8cHHdDk25dKcF3eE3y88cdRsHf+Jy22UoXUltmHdHBnGU7SuijiJx8zShwEobAYqB6G+k
	 VcQJH5KxToJBhdFU+7kQNMwhwodNrWTf7I574kEbE29mkM6Q4zTYszyZoGF589GTP2vzg
	 5gbZtsA7jDVqEMRHpcpTlRkD/siZKox5f2Cbjsu+xWf6a77uiKLf4TKv2Bfewz9nS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FM0/mdlE2CWm/kp2S7OSZs68PEpiEOVJVFVuXF7XW4I=;
	b=srbYXdvtU6IGbjZtxWeLoh3EI4NTf8xfu7Cum5DOm2eu+H7Y3QERvEkvARILVp7SaGc0
	 GKuh+kVuq05flzKmy7AfXuq0YDRmppU54zx3/Mma1DWjVHY4w2wd22DFehkibtvv7bFOW
	 FS6E+D1VETp5Vdayb7b5geEOh4/7sqzC81S+tE/ib3di7tvnI34FjcSmwEEuZJPTTrI65
	 j+Diz1X5nXM/Nx3FG5Y3f41bT6US6tVbkd8S+/T9UTvZWAxciypLg6tZlrPr0rnoz9xve
	 Qk6GVu0uPkCobJAnSGztYinG0f9ZWX+A3G+zktY3xNkF2AsxveM4/oES1M2gfzbtPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qjki+vaP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C4B606A333;
	Tue, 22 Dec 2026 03:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qjki+vaP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kVur1045842;
	Tue, 22 Dec 2026 03:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FM0/mdlE2CWm/kp2S7OSZs68PEpiEOVJVFVuXF7XW4I=; b=Qjki+vaPZTUevfWA
	Z7SSG0LpQYMRrMGzeQaf0jwL4JPiJVFxIuPOvJ7IQ5fGl6nNzvlLg0MovddvnsSH
	hVT+xxAcA79gwX9lAMPZs6aUHnTza1PJPYhfcgxDfpKCF3j7USilWb+5GIJnb2Sc
	4Ae48BxYpaNIW5YkBZ6wdVr++1RIinsUegv9lP0dSURoXnmutgLGD/jZKCLzzBTd
	qXGOU+y4t2rVgWeIkUBFQ2q2odsg41MdMAiT9LHyiIqqcVIlO89/4FtNZMLNDMCE
	u17WtYIvxHel8gGa0dsRYnCkCMyIAFF2Ep//nCTTzSJJD/8VJYhZ4sjNeat8rNYq
	4ercEg==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyk2mr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:42 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM3Ge5Q548225;
	Tue, 22 Dec 2026 03:16:40 GMT
Received: from cse-cd04-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BM3GdTF548195
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:40 +0000 (GMT)
Received: from cse-cd04-lnx.qualcomm.com (localhost [127.0.0.1])
	by cse-cd04-lnx.ap.qualcomm.com (Postfix) with ESMTP id 2C092405D;
	Tue, 22 Dec 2026 11:16:39 +0800 (CST)
From: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-i2c@vger.kernel.org, quic_jseerapu@quicinc.com
Subject: [PATCH v1 1/2] dma: qcom: gpi: add immediate DMA support for I2C TREs
Date: Tue, 22 Dec 2026 11:16:37 +0800
Message-ID: <20261222-b4-i2c-imm-dma-v2-v1-1-1037500e2a26@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222-b4-i2c-imm-dma-v2-v1-0-1037500e2a26@oss.qualcomm.com>
References: <20261222-b4-i2c-imm-dma-v2-v1-0-1037500e2a26@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfX451Jdjeu3GKh
 de/3Ss/RTXgaqIGi5zoRl5zY9Jym/dlWUwxHJtia9REt2tR/5m0l/kBns3dLuW3zdksJTGRF8XX
 dlMuEkrO0LKPjvhOSygCMokhk0pdFvc=
X-Proofpoint-GUID: x4lMr5Eo7iLz39W-r7yudUYtdmhpO36-
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29eb9a cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=dM9AGfsLOhfBm0QUAPUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfX5jobcyGzto/d
 WssKXic0/yAsGgdHD9GQoqM9X7GWmUEUqRqgCEirWA7RoV1v5n5ai80mLg/WZ7aXZJBS37BihYP
 DSYwFB0+aBnrWBn5bUXjAbP+Ax+MmrrIW/xOuFJDeOB4sHl6FAcQkvyfvKgN2Cr6KQbegYI30zQ
 9/K93b5j2tKy2nJbRbFlh72uaVzIjgG3heHiKsHWFPt6+20yp7Cl271dQ/svcOskBIZmWY37LBV
 Sk5fpf97fNjGBW5Fiq+QdgOzFK44czzOCEVVv7nG1fDGlsqtYSUDwpVNMylqpHgDjveg3LQmZFM
 Sb6DgiDYKpJuOCerHJN4ckaE0E8lrSWTvvzGDdB6x7NmyV5H9yFXh2Z5dhTESriHOsQGxT2dQmH
 JP79gEBqnAJI8sMjsRZVEVVPYd+vnHU9BKZTBXIL6obdJFsFM+wTZXERKjMyMMzoGaCIdf7ygLH
 53w6ZwcFpf9cxGqa8VQ==
X-Proofpoint-ORIG-GUID: x4lMr5Eo7iLz39W-r7yudUYtdmhpO36-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220010

GPI DMA TREs (Transfer Ring Elements) normally carry a DDR address
from which the hardware fetches the transfer payload. This DDR fetch
adds latency to every transfer and can dominate the cost of short
writes.

The GPI hardware supports an immediate DMA mode where the payload is
embedded directly in the TRE, bypassing the DDR fetch entirely.

Measured on QCS8300 at 1000 kHz:

  Payload   Baseline    Immediate DMA    Saving   Improvement
  2 bytes   ~150 us     ~139 us          11 us    ~7%
  4 bytes   ~171 us     ~159 us          12 us    ~7%
  8 bytes   ~213 us     ~200 us          13 us    ~6%

SPI already has immediate DMA support via gpi_create_spi_tre(). Extend
the same feature to I2C via gpi_create_i2c_tre() by adding two new
fields to struct gpi_i2c_config: 'imm_len' for the payload length
(non-zero enables immediate DMA), and 'imm_data' to carry up to 8
bytes of TX data inline in the TRE.

Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
---
 drivers/dma/qcom/gpi.c           | 20 +++++++++++++-------
 include/linux/dma/qcom-gpi-dma.h |  4 ++++
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index a5055a6273af..d288fc69eefb 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -1679,13 +1679,19 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
 		tre = &desc->tre[tre_idx];
 		tre_idx++;
 
-		address = sg_dma_address(sgl);
-		tre->dword[0] = lower_32_bits(address);
-		tre->dword[1] = upper_32_bits(address);
-
-		tre->dword[2] = u32_encode_bits(sg_dma_len(sgl), TRE_DMA_LEN);
-
-		tre->dword[3] = u32_encode_bits(TRE_TYPE_DMA, TRE_FLAGS_TYPE);
+		if (i2c->imm_len) {
+			tre->dword[0] = 0;
+			tre->dword[1] = 0;
+			memcpy(&tre->dword[0], i2c->imm_data, i2c->imm_len);
+			tre->dword[2] = u32_encode_bits(i2c->imm_len, TRE_DMA_IMMEDIATE_LEN);
+			tre->dword[3] = u32_encode_bits(TRE_TYPE_IMMEDIATE_DMA, TRE_FLAGS_TYPE);
+		} else {
+			address = sg_dma_address(sgl);
+			tre->dword[0] = lower_32_bits(address);
+			tre->dword[1] = upper_32_bits(address);
+			tre->dword[2] = u32_encode_bits(sg_dma_len(sgl), TRE_DMA_LEN);
+			tre->dword[3] = u32_encode_bits(TRE_TYPE_DMA, TRE_FLAGS_TYPE);
+		}
 		tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_IEOT);
 
 		if (!(flags & DMA_PREP_INTERRUPT))
diff --git a/include/linux/dma/qcom-gpi-dma.h b/include/linux/dma/qcom-gpi-dma.h
index 332be28427e4..385b78d5ccf6 100644
--- a/include/linux/dma/qcom-gpi-dma.h
+++ b/include/linux/dma/qcom-gpi-dma.h
@@ -68,6 +68,8 @@ enum i2c_op {
  * @rx_len: receive length for buffer
  * @op: i2c cmd
  * @multi_msg: is part of multi i2c r-w msgs
+ * @imm_len: number of bytes in imm_data; non-zero enables immediate DMA (1-8)
+ * @imm_data: TX payload for immediate DMA (up to 8 bytes)
  */
 struct gpi_i2c_config {
 	u8 set_config;
@@ -81,6 +83,8 @@ struct gpi_i2c_config {
 	u32 rx_len;
 	enum i2c_op op;
 	bool multi_msg;
+	u8 imm_len;
+	u8 imm_data[8];
 };
 
 #endif /* QCOM_GPI_DMA_H */

-- 
2.43.0
