Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205629;
	b=j4ysQmdB1+PM3nDpTTPo8oBH0nzaQ4wgEtaevYO5He4nMpM3n+8xjkDBKdGw/iADnHEg
	 vO6nJ5+M2GH+lR7gOG0DC9jQ/ioZ2vyWl2KGFjY3jILO4zv/GpaKtbcvWCaVP7tH4m7/F
	 uEaMcVRvHrinAz5FqZdWhnixzLnHUfRNLmth+pjQgMkRaJPFQ7wEizEliM4ilBLQ1BZ9c
	 d21m6ZmoCznfaa5+YqSj8pwnLwWn6g/0zxKVzDpjjbi3X3vUD34cBNzdmrlavdQvMwBKC
	 dGBYgZ/GWNlBKSOVXCtIAxFhsQBhq0b1w8wHU7UhlCtZcleDx+eUJyKfwrFbkXg4Z3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=78rGx4iNIsaZ9JYiEnrknxP+JUB2yIdgFpX5MXyrOMg=;
	b=leoHFw5VTsFT+FG5qlof9srjJ1JOBnlTmTxtvEwXXuMRC9PiOfwXdbWc7rT/DlRY29mG
	 XAmj/3geumAIwYURlgIKE6RHOOKj2c1llpXN/2BfrzKtrbHbV91Dsk6OsXugt7UbtgT4j
	 xWARUwIYPo6BKon1s0EK1z7yNxSS/JUrUsptbP69tdP01gctoKx6BGAM8h3DTDAhiyvn0
	 JFa427Xe4V+zbH2UAHe8BvkuMpzMd744TojA0mI1EKthrdl373j+hAoKLoQ7hpO2VlQFf
	 QThdU+I/wzcXG7yu19o4raDAAO/f4C0Dwd6HO6jT2IfwzGrT1ZMZ0cj85qb+1137kpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7yS0RnM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6Oz7c3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F67606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7yS0RnM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6Oz7c3+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pSEU4111263
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	78rGx4iNIsaZ9JYiEnrknxP+JUB2yIdgFpX5MXyrOMg=; b=c7yS0RnMweZyrQH9
	ePxxod3FaSzaTVnQ5rjUyE5bwaG2knvPrqFOTStjF2+PtVj3QOTPPsUrnqQCpsME
	lqsJfZh9RFLfRcTdPDvg3mxu4UgYcmf/bzKQFKmFETw9rd2aP+0OhJE83cI7T6x0
	gjt11/iKu9+SzD1RlF71srfZ/fcuEqp3w2DOZSeo30vk1V+/NSWfY4yNfszDphwW
	4ToT+GY7xkQ8zC4vZXumMccLnSyQqJVXEykMmJU3Rsyv+0SMzWc0wyEi/+Z7bVEI
	YkKCVBMqod/93SNNONxvlsutP4ObFWwptS4jjp+2342whROPrdBSY5DGRhZXFZUS
	F2uwvA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkq17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:00:28 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213659143bso175998676d6.0
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205627; x=1796810427; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=78rGx4iNIsaZ9JYiEnrknxP+JUB2yIdgFpX5MXyrOMg=;
        b=h6Oz7c3+bjqX7Ndg9nCesgzrd3hOhMv0AyFWx5qwohCpO/pZTj2ZaEmCLtlx3BeS9Q
         hWsCG3FI+0P3Yqix3Hk4zuFZYKE51z1jPFnjG/HXlP8tJ4Pr1gbHYFFgZgwwY6ZmwiJW
         2Iq/ZOi5jXvM5Im+xlwXtTQVke6uVs0TuIKlGOJqI8kvkbYq4LFjg2UDtc3mW2AWFuzS
         UQNbjCuAfh/CNuh/sjjSA+Aw30jfvasp7a9E59FiueSNmPcTXJFaHB74FFaisgY7E38F
         2xt1usIwRAgNxw0YvnmYg5//GH2n8J2rOOWY7eOHagi6k8ByIx8UJnbmX5JdtHmSSv4v
         gmjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205627; x=1796810427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=78rGx4iNIsaZ9JYiEnrknxP+JUB2yIdgFpX5MXyrOMg=;
        b=vESR5q/ZnZNaCV0H/8MEfxH75EdUZHvf8cCZQaHQCs+WQBl85zg/ZkRXO8Otkvq5D5
         WFm0CQLgYh/u9pcbYYdmb2PTG5PyWOzkidhDjo3SuTbY3Q9zAZ4sDy6nN+QD+/V8fxXJ
         bXNBf1pr9Ay9q7fUufkcAeiUlZosppe1jJ85emOcXNVgiEpWcN8wrE83giZ/3n9nLsSz
         wAjYVCanEIZwnaZ53P/bNxbhJWI3ayU88vbg1NQJtoSW3Zyq+Oqiy1Wi6LfiVGJVNdp2
         BE+ga29IMDQWVu5VtX7potbAfNJaxmgAEJw+4LRfAsNL0sUzntPgZ5CgJbx+ZgKKbony
         sDrQ==
X-Forwarded-Encrypted: i=1; AL+hErF6+mtMD3vZulu6pv8BOmHf26VrH5APHzgjwMVi5jnbfhm2SJLFgqI3lyiKAGBbYMTkIoxu4IcD5u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+xbrUFcY/A4O1QF9kTOX3r/lTcM7cK4t8QNLo6eq5jK0CFrZI
	Hm1N/vAFJufewEtaOztfNxg1oseV2+g0Q534g3sjUat/V4pB+hZi5PegSsqs9yezXHPAYKz6Z1M
	Nsc2Nd8nCs+GQ+mzdfjiKltGTue9Pi+Wad4VUb0OrTAqQzIOIC4+X6lEnfjocVHdonUGJ+sNGyg
	==
X-Gm-Gg: AZFdTZe7qCuEJGDHuGgbXeDmrLUZQb8n8sBbrv+w1wZj0YTxo3/bgFgg28/w6jshhkZ
	eAnxEP8OyY+EKX4Uli0xYEiGZoaDkKk6kEl4TeNFVtUP4pUqZbhwr2LUtQ3ZklJL61jpxyOsjP9
	uKNwfDK9S6aLCICspf8VYjLs1LOGiP4At2mKCqR2JQbur930LtTS5iynkGhbB/hny2rYPa2bCnr
	2Umsxr0b7XEzBIs/6cXsZFrTE/gyuFzIy553TtdM/YQaQoaLB6yByJ59KRD6Z0DVMpFedkf6CEE
	3plEsC5tJMCIoY291LndobaaIk9buiIKntc9/Cy0t8GYCQjikSCv37SOR86NfFkpshzGPgCVfd/
	OQU7kGc8Na4R0AqkvKFIJ82w1dBNBgfIV6fTy5OGYzw+JZCFM5YFJjdZX5R+rysb6iH0jOrtRT0
	RBjQUOzP15LaQRET8VjzJOjPSZi9QlHkgnePFaxWcaKA==
X-Received: by 2002:ad4:5d67:0:b0:921:2316:ec5d with SMTP id 6a1803df08f44-92134ac6e65mr756401126d6.50.1796205626984;
        Wed, 02 Dec 2026 02:00:26 -0800 (PST)
X-Received: by 2002:ad4:5d67:0:b0:921:2316:ec5d with SMTP id 6a1803df08f44-92134ac6e65mr756397446d6.50.1796205624403;
        Wed, 02 Dec 2026 02:00:24 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:23 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:35 +0800
Subject: [PATCH v8 03/23] dt-bindings: media: qcom,sm8750-camss: Add SM8750
 CAMSS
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-3-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=10936;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=QlCzLpQdHCfJwxqLXvwCBOIXZIbxE38m3YnSzLqXNzw=;
 b=1joE/XZIKSf6ko7ajedvJpX/qeB+NrL/uLa5rZhna5HPOgxDUVVjRuHmTz4qBriyWkSlNfghr
 gtpTpLjPeLhDK1jJ7ge3X8Wd8X4jVZKTbdV3d3h3Syr5vYtnrtV3sCW
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+0rlCZWnqSz+
 j28+0vORtq0TLZzrc8bFViGmxkxLeM9ACdIKHl7kiiPalSSxFPQ0pvbkoyHjTB6Fr8JNowmogis
 4LthymyZlPcZ2FHFIHZHQWq/z1Y5VTzuv5XSHKYz6pQwgPsDgXvS+mA9W9f2TfNhBnSW3qHY2ah
 mRbkz2i3KEaREA/DlA7VD8cGChQsFL9bcXpeG6wde3bG8uQ9IEPq8xZtN/K8lk/kd/1k59CDh2U
 d+GjHN7kFX96HOrJ0NBX/0Qq8WU8rDwv4uPQwVCYkSXhfuBwjM8X1Hd1FJNZLZ87D0CAdqJz4J1
 iBNJ7CbKUGRUKM2G2RwCc1dgWm2h3E85kA2VKmd4U5NL/SE3lh53RFgjwm3QxoRCxzcC1sSCH8r
 BY9A9SygR4rHJRESkx9PZdNPl6qpWG/AUmTF2GIr4XzFdW27XqvBmNaKxmfDPkZuUjb+vKPj5cB
 4sUTGiLiVv8w9R+bMGw==
X-Proofpoint-ORIG-GUID: SLGBsQLBMRNPgNmJ4wKKuZckHlbM7cbq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/3ubka3w9vtv
 OIJzfwPM2DgpM2eYoT6KkWv/E8aho6tnifi1/uUQy08pg5/b/CFrmFPoxIzGv0dElbjWpLf9AD7
 xXuvhZDRJWd9bjI2Gfe/MRVo6n/TGLk=
X-Proofpoint-GUID: SLGBsQLBMRNPgNmJ4wKKuZckHlbM7cbq
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec3c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=yzr0uxE_ijXmPgLYsrIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add bindings for Camera Subsystem (CAMSS) on the Qualcomm SM8750 platform.

The SM8750 platform provides:
- 6 x CSIPHY (CSI Physical Layer)
- 3 x TPG (Test Pattern Generator)
- 3 x CSID (CSI Decoder)
- 2 x CSID Lite
- 3 x VFE (Video Front End), 5 RDI per VFE
- 2 x VFE Lite, 4 RDI per VFE Lite

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 .../bindings/media/qcom,sm8750-camss.yaml          | 298 +++++++++++++++++++++
 1 file changed, 298 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8750-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8750-camss.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..76957a1831a0172c6203a3a114ab7ba5df633ad7
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,sm8750-camss.yaml
@@ -0,0 +1,298 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,sm8750-camss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM8750 Camera Subsystem (CAMSS)
+
+maintainers:
+  - Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
+
+description:
+  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms.
+
+properties:
+  compatible:
+    const: qcom,sm8750-camss
+
+  reg:
+    maxItems: 14
+
+  reg-names:
+    items:
+      - const: top
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: tpg0
+      - const: tpg1
+      - const: tpg2
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+
+  clocks:
+    maxItems: 21
+
+  clock-names:
+    items:
+      - const: camnoc_rt_axi
+      - const: cpas_ahb
+      - const: cpas_fast_ahb
+      - const: cpas_vfe0
+      - const: cpas_vfe1
+      - const: cpas_vfe2
+      - const: cpas_vfe_lite
+      - const: csid
+      - const: csiphy_rx
+      - const: gcc_axi_hf
+      - const: vfe0
+      - const: vfe0_fast_ahb
+      - const: vfe1
+      - const: vfe1_fast_ahb
+      - const: vfe2
+      - const: vfe2_fast_ahb
+      - const: vfe_lite
+      - const: vfe_lite_ahb
+      - const: vfe_lite_cphy_rx
+      - const: vfe_lite_csid
+      - const: qdss_debug_xo
+
+  interrupts:
+    maxItems: 10
+
+  interrupt-names:
+    items:
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: ahb
+      - const: hf_mnoc
+
+  iommus:
+    items:
+      - description: S1 HLOS IFE and IFE_LITE non-protected stream
+
+  power-domains:
+    items:
+      - description: IFE0 GDSC - Global Distributed Switch Controller for IFE0.
+      - description: IFE1 GDSC - Global Distributed Switch Controller for IFE1.
+      - description: IFE2 GDSC - Global Distributed Switch Controller for IFE2.
+      - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
+
+  power-domain-names:
+    items:
+      - const: ife0
+      - const: ife1
+      - const: ife2
+      - const: top
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    description:
+      CSI input ports. Each port receives the CSI data
+      decoded by the matching CSIPHY.
+
+    patternProperties:
+      "^port@[0-5]$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Input port for receiving CSI data from CSIPHY 0-5.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+
+              bus-type:
+                enum:
+                  - 1 # MEDIA_BUS_TYPE_CSI2_CPHY
+                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+            required:
+              - data-lanes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,sm8750-gcc.h>
+    #include <dt-bindings/clock/qcom,sm8750-camcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sm8750-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        isp@ac04000 {
+            compatible = "qcom,sm8750-camss";
+
+            reg = <0x0 0x0ac04000 0x0 0x1000>,
+                  <0x0 0x0ad27000 0x0 0x2b00>,
+                  <0x0 0x0ad2a000 0x0 0x2b00>,
+                  <0x0 0x0ad2d000 0x0 0x2b00>,
+                  <0x0 0x0ad6d000 0x0 0xa00>,
+                  <0x0 0x0ad72000 0x0 0xa00>,
+                  <0x0 0x0ad8b000 0x0 0x400>,
+                  <0x0 0x0ad8c000 0x0 0x400>,
+                  <0x0 0x0ad8d000 0x0 0x400>,
+                  <0x0 0x0ac86000 0x0 0x10000>,
+                  <0x0 0x0ac96000 0x0 0x10000>,
+                  <0x0 0x0aca6000 0x0 0x10000>,
+                  <0x0 0x0ad6e000 0x0 0x3000>,
+                  <0x0 0x0ad73000 0x0 0x3000>;
+            reg-names = "top",
+                        "csid0",
+                        "csid1",
+                        "csid2",
+                        "csid_lite0",
+                        "csid_lite1",
+                        "tpg0",
+                        "tpg1",
+                        "tpg2",
+                        "vfe0",
+                        "vfe1",
+                        "vfe2",
+                        "vfe_lite0",
+                        "vfe_lite1";
+
+            clocks = <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_CSID_CLK>,
+                     <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+                     <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CSID_CLK>,
+                     <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>;
+            clock-names = "camnoc_rt_axi",
+                          "cpas_ahb",
+                          "cpas_fast_ahb",
+                          "cpas_vfe0",
+                          "cpas_vfe1",
+                          "cpas_vfe2",
+                          "cpas_vfe_lite",
+                          "csid",
+                          "csiphy_rx",
+                          "gcc_axi_hf",
+                          "vfe0",
+                          "vfe0_fast_ahb",
+                          "vfe1",
+                          "vfe1_fast_ahb",
+                          "vfe2",
+                          "vfe2_fast_ahb",
+                          "vfe_lite",
+                          "vfe_lite_ahb",
+                          "vfe_lite_cphy_rx",
+                          "vfe_lite_csid",
+                          "qdss_debug_xo";
+
+            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "csid0",
+                              "csid1",
+                              "csid2",
+                              "csid_lite0",
+                              "csid_lite1",
+                              "vfe0",
+                              "vfe1",
+                              "vfe2",
+                              "vfe_lite0",
+                              "vfe_lite1";
+
+            interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                             &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                            <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                             &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+            interconnect-names = "ahb",
+                                 "hf_mnoc";
+
+            iommus = <&apps_smmu 0x1c00 0x00>;
+
+            power-domains = <&camcc CAM_CC_TFE_0_GDSC>,
+                            <&camcc CAM_CC_TFE_1_GDSC>,
+                            <&camcc CAM_CC_TFE_2_GDSC>,
+                            <&camcc CAM_CC_TITAN_TOP_GDSC>;
+            power-domain-names = "ife0",
+                                 "ife1",
+                                 "ife2",
+                                 "top";
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    camss_csiphy0_ep: endpoint {
+                        data-lanes = <1 2 3 4>;
+                        remote-endpoint = <&csiphy0_out>;
+                    };
+                };
+            };
+        };
+    };

-- 
2.34.1

