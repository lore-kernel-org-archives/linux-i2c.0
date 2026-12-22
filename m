Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909406;
	b=WyBtuow9NRNOAa3CxK1C+3dtNA852i7eYJQsO4lkctmbKBw89QbvBz0ZboXYmqurgNLq
	 DMHH0C3Yg+QgqC00Whr+MyeVP3orJ0mHvHLDmwwa/szZypLuMdnfvceRpouafUgB/jWms
	 Bp5Ct2hzclUCd9Uu4lYTvSn651W1liAebnU8DRWSW5sF0bMcyoD6er0ckr8WzGWlh/e9G
	 kePOExXF61Jumt8vuwezMUbeBK0MdEgKrLFNN1HlKiCo24EZqYW5z/wunEumDkWfWlYYx
	 qQS/RDraiD8jD51mO3NaJrJopcKk2aLlzjVRf+q+eIkpxRbVGLm3s4ZLXEVH25A3YrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h5oamd/13kqL3gkEvVUgbhFWlYmP+yP5rLz6TV7acuo=;
	b=lCl5M7Oz6ygikhcBS1eNL9A8uT9ZlvXNvfYgrmrVHiUsFREn0YMEm2T4nJMIDWA8RxyU
	 U+ko4mbEcKSWZqEGOsfysgrmWONbBkNBAbJ6Z/XSBoycvP+jlWlo6Uv79p+tKumEvyJac
	 0V55Y52ZviDTooz96Zhnz5ziMu6BLADlJLQQ39zXG+Eze1XOEl+t4g90m0OPU4wRD+nLV
	 YxSmPEAQ/q5CF7wBOdaBbG1R+F9UHSwD7avFVUd7yZDZ11FX4KlRzKQroDeOLHqamRxVJ
	 Rt40PRj2KySfESth9BEySaSPKDD5UZZ51NGlPMzi3TVrC5IGhX92eUTCI29ZBVVlxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MzS373zW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BAF606A31A;
	Tue, 22 Dec 2026 03:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MzS373zW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k4Le1880052;
	Tue, 22 Dec 2026 03:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h5oamd/13kqL3gkEvVUgbh
	FWlYmP+yP5rLz6TV7acuo=; b=MzS373zWrV51uB9jBqGVLZVqeMczfB3rqOanSd
	KYfNxBW0d5237M88jpeq7/uY0eAzZ3JoD91MrbTV4Z+LAttvd/gucyh76IRHFi3U
	7k/IK4B2uOMYvE/MhHm2KVsWEYhIX43oHlwEqr6Ps6xCk4e1IIQGrovyhGdsuPsk
	xLVlBqMdy5WEhJ0RRdE4W1Gn8o18ne97t4DMfktsZrd44LU12liftcVzoS+j4Iy0
	/EeeWTlSsTmIsTLBMQKTrouF3uJKANs4zmpYwqEUF4BJIsqReZa0ozOHNViTAeJO
	bqiCaAa9/dmaoci1VPUw9akVZXpd5J59TIec+CWjBYCbHLmw==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2am3v8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:42 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM3Gerb548222;
	Tue, 22 Dec 2026 03:16:40 GMT
Received: from cse-cd04-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BM3GdiR548196
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:40 +0000 (GMT)
Received: from cse-cd04-lnx.qualcomm.com (localhost [127.0.0.1])
	by cse-cd04-lnx.ap.qualcomm.com (Postfix) with ESMTP id 1F4F14058;
	Tue, 22 Dec 2026 11:16:39 +0800 (CST)
From: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-i2c@vger.kernel.org, quic_jseerapu@quicinc.com
Subject: [PATCH v1 0/2] i2c: qcom: GPI immediate DMA support for short I2C writes
Date: Tue, 22 Dec 2026 11:16:36 +0800
Message-ID: <20261222-b4-i2c-imm-dma-v2-v1-0-1037500e2a26@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfX26DIXzgZmKg1
 OsezC7Q1VhsGYDfFJIYI6PswUd+1SGZ9a6stkX64bAO/gP6p2DrNzLwRGnyculKa+o1aVctcI8Z
 YkXZ2EhLAk/kxIJdMx6RtSTJeFIfvBw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfX5z6BkEhX0m33
 JTeiQ1vqP6oRPlf7swpvRL/xBiWA6GALNGx+uraCQMdZBbNojdF2nOsdU8ANbHzwH90dGOCsh7r
 Ufn22P20pjkN0TLU0qztQ5mjlbrce3lXG0ZHUiZU8CFHbJ7+2suvix4gJx/Yc2HqjWqMBQ2ctc0
 xpZiVAxws3uC02tjXELzeaAiR+wMUhz7Wcu4HrAYj+a259+e7g/2V+GopWqMGvpYSNdeg51D25n
 75tRoJ2uK+zCfhqE1QFxPR83jrthYIYoLnQ5HWCvtKShbw+0Ap43V+otvZnsrKlO2GqPDYN08uk
 2xPuuJSLjl9MPuDq02pIqhFTm+bKXqG9ienJO5e3KuK727R+S5ycpl4q55swp8RiJufpo7ycoPH
 j90tBGFY1vgINakGMHa/F1za5234EB1GzH1F7fdxdIlY79pHR8WTHYSEOIQt8CjF1RT1MuKkUn3
 AHpAXAKriR9GdGuN1dw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29eb9a cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=e6fEuZahJ-BuTTPbZ4wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 5BRJg6iObaFJpH9fKr7fO8tr1tlv6XpL
X-Proofpoint-ORIG-GUID: 5BRJg6iObaFJpH9fKr7fO8tr1tlv6XpL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220010

GPI DMA TREs normally carry a DDR address from which the hardware
fetches the transfer payload. For short writes this DDR fetch dominates
the transfer time.

This series adds immediate DMA support to the I2C GPI path, embedding
payloads up to 8 bytes directly in the TRE to avoid the DDR fetch and
IOMMU map/unmap overhead. The feature already exists for SPI; these two
patches extend it to I2C.

Measured on QCS8300 at 1000 kHz:

  Payload   Baseline    Immediate DMA    Saving   Improvement
  2 bytes   ~150 us     ~139 us          11 us    ~7%
  4 bytes   ~171 us     ~159 us          12 us    ~7%
  8 bytes   ~213 us     ~200 us          13 us    ~6%

Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
---
Xueyao An (2):
      dma: qcom: gpi: add immediate DMA support for I2C TREs
      i2c: i2c-qcom-geni: use GPI immediate DMA for short writes

 drivers/dma/qcom/gpi.c             | 20 +++++++++++++-------
 drivers/i2c/busses/i2c-qcom-geni.c | 12 ++++++++++++
 include/linux/dma/qcom-gpi-dma.h   |  4 ++++
 3 files changed, 29 insertions(+), 7 deletions(-)
---
base-commit: dc59e4fea9d83f03bad6bddf3fa2e52491777482
change-id: 20261029-b4-i2c-imm-dma-v2-edcdffa88a53

Best regards,
-- 
Xueyao An <xueyao.an@oss.qualcomm.com>
