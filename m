Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909406;
	b=vToowp0jZ5KFVmigo7zMTnO8Iy9oZ6hiRby9OE2BRPmyAh3LGAwfMbUCxmp+ovn58Sxl
	 XWGJpTLr7vJTyrOEHp1Lwr/Y7Ro1sZwN/Sftq0faZ15Hwa7DKP8st3capTXfmGALkQ0QD
	 UZAdac7/B+qLR5cvkpjvggbsrE7/KspsJxc3Uk7081MpnrLUXWdGAoaOYMdfCjVIRorry
	 qLV6f08u+bOae5tOqjOCucyIyJ2ievmEWeNExY7lj199sdPyo5BUFCsPLycjVyZMARsAw
	 MYYWLXGZnVj5BVilTgODkqWfyOStNhY4vEEmx30GulhlNjdeyoTIjNaLuF+vTQB8xhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ciXZbyAC9qhoHVbOe3Oswv676opiIhueu7nppRp+eFM=;
	b=FHGiB8rfhIGItuaza/QEefw4FuxSD4s6a32kOK7zXjeFYafVEY3bf4dQOIO7oZQnzFyH
	 nRp3BhdkVYKLiOtGjLBIzlZjohvgteln5S4lDVuYP/QiTp2RufYL5HBXBgdPdJjDR3tp+
	 KvDeqO06V4E6QbKEBsji00vPgBqsJNFKh/9laBRJU8v7asqw7jTP6ny6oB/eF2onUDQ2o
	 oUcqs0n2MR2AFhDCYSO27HABmd0R+oHj1KzOlepVqfpWlvhKhdNUdal54ZTHDgeCuzwNC
	 Izwo8BFpuRf7EYN4RBgLdMKHFB6c2gDXeAJGOmlXivVI0QLWleZmAfth5pRLR+7qtlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUO1smNv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE607606A334;
	Tue, 22 Dec 2026 03:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE607606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUO1smNv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0jx3i880786;
	Tue, 22 Dec 2026 03:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ciXZbyAC9qhoHVbOe3Oswv676opiIhueu7nppRp+eFM=; b=QUO1smNvn0wpGoEK
	B0rTtxlVORo3dSk35Bp/6md0Cqzu2YBZKRuwQKJjTpS7Cs6fWk5KAmVoLneahPzi
	qlhbjirbNn6Cj7oF4FuwR4U4PqNGUIQDoywnaArwtrQ+O6/w6tDX7av07HJVJvjO
	LrNVZIMNJS5tpG7M5otJL7SP+2zVAZUjTgKhI4fwCdALp4BaiXmJ+otoG+YMckZg
	4sGU8gvTpFSWy7mmXooKz49OvBtLYEmL2MYR6GXJy1j+SWfdxigiRUPbL1z9Bl92
	dIQP9ui9I0XuhG7XSgrnlRgsPlaWiTEOqR7NYCWJuJvoEGdcCED6EbbnwtA5uAPT
	G/KdwQ==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvarvsk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:42 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM3GeSi548220;
	Tue, 22 Dec 2026 03:16:40 GMT
Received: from cse-cd04-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BM3Gdwf548197
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:16:40 +0000 (GMT)
Received: from cse-cd04-lnx.qualcomm.com (localhost [127.0.0.1])
	by cse-cd04-lnx.ap.qualcomm.com (Postfix) with ESMTP id 382144061;
	Tue, 22 Dec 2026 11:16:39 +0800 (CST)
From: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-i2c@vger.kernel.org, quic_jseerapu@quicinc.com
Subject: [PATCH v1 2/2] i2c: i2c-qcom-geni: use GPI immediate DMA for short writes
Date: Tue, 22 Dec 2026 11:16:38 +0800
Message-ID: <20261222-b4-i2c-imm-dma-v2-v1-2-1037500e2a26@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b29eb9a cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=T2WMeaWo496Pamp2xpcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfX7yf448JYAZL5
 4ocz2a3ZPoa/GtzpS+mfmjf9NlnBIXPhCJEfuz8ZUwq+p2pIMJVIcYs/MRtovuIjfbwVJ+E5Y/x
 AEseU6ht6yYpScPO9E2o2T936jVvBmKVEIJ7vnqykhu68A9ASU3/DZmWO1/qKq2GcGySj2jR+Xc
 xBkh31B5qzCWMcwpInXrbvxRIW39W8XInRGwTzPwZj/oyo6k055MJpK81xUjb0faYwl+ntc38oF
 bwaaO/7xAHSFjN9f8YdUavKAbW0EXYBgzKkR4gmZgmPae4iKafqMekNdCWYX7vxHL/pI/g1WCZa
 lk1S+NxMZ8KDHln9eIH+kSzdEDKRKaIl/6B1E62kiMucmV/3ozzdLcyX7uTtu6oRc1r2nhqPziI
 LU+HH9fGfMT1aLZtsgWn9LNIYzzji6mMr22XRxeK++CI1Sqq8c9gMkN6mRe+0j7jMuh4ZbRGm4n
 SB8loAN3URZtYi3l0cQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMCBTYWx0ZWRfXznPslNL9rpax
 WlfeBpkSmaGv/hmnJDQENQ8I/jp64Mf4klPwWoIh2Egrfm2qsy8vnM1JZx30CZhCsQJwKsH0xoi
 Qa0nS+qAAj11ebwPj/hIwqDDjlPj19Y=
X-Proofpoint-GUID: rosqU1NcoMHKCmrden4kzvFjwwJ3wwFz
X-Proofpoint-ORIG-GUID: rosqU1NcoMHKCmrden4kzvFjwwJ3wwFz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1011 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220010

QCOM GPI DMA supports an immediate DMA mode where the transfer payload
is embedded directly into the TRE (Transfer Ring Element) instead of
being fetched from a DDR address. This avoids the IOMMU map/unmap
overhead and the DDR fetch latency for short transfers.

For TX writes up to 8 bytes, set peripheral->imm_len and copy the
payload into peripheral->imm_data so the GPI layer embeds it directly
in the TRE. A non-zero imm_len signals immediate DMA mode. For longer
writes and all reads, imm_len is reset to zero and the regular DMA
path is used.

Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index d2f5055b0b10..1c0d02c9030f 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -638,6 +638,8 @@ static int geni_i2c_gpi(struct geni_i2c_dev *gi2c, struct i2c_msg msgs[],
 	gi2c_gpi_xfer = &gi2c->i2c_multi_desc_config;
 	msg_idx = gi2c_gpi_xfer->msg_idx_cnt;
 
+	peripheral->imm_len = 0;
+
 	/*
 	 * Skip TX DMA mapping for a read message (I2C_M_RD) to avoid
 	 * programming an extra TX DMA TRE that would cause an unintended
@@ -648,6 +650,16 @@ static int geni_i2c_gpi(struct geni_i2c_dev *gi2c, struct i2c_msg msgs[],
 		goto skip_tx_dma_map;
 	}
 
+	/*
+	 * For short TX writes (up to 8 bytes), embed the data directly in the
+	 * TRE (immediate DMA mode) to avoid the IOMMU map/unmap overhead.
+	 */
+	if (op == I2C_WRITE && msgs[msg_idx].len <= sizeof(peripheral->imm_data)) {
+		peripheral->imm_len = msgs[msg_idx].len;
+		memcpy(peripheral->imm_data, msgs[msg_idx].buf, msgs[msg_idx].len);
+		goto skip_tx_dma_map;
+	}
+
 	dma_buf = i2c_get_dma_safe_msg_buf(&msgs[msg_idx], 1);
 	if (!dma_buf) {
 		ret = -ENOMEM;

-- 
2.43.0
