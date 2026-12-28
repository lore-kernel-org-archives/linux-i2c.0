Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450354;
	b=MDXNcNR2QEmKc0sn5zNhCqresAYK3M+t60TE/wQXge+RXZrjjWMtY1sKQJyIenNY9sEu
	 F5g5YBMdnNgL5VFP7PNYrgi40YIARmJ3K/2IVYpDXD7NVf1gjPuywXs23KY0OleDVBZH/
	 Et948r6scaOsOtu08muugUSgbbbqWl3iwAlzRd2QmNtqd2zoPlXt+C68DmWXJWcTHqdHn
	 +kWcFHFI3Y69pmV/Q3y+VDXasIZy/gFVlI15G8zPdE36L59XwxegRge+D3m/yBBc0ikMb
	 Q0g6fwWF/GOtAnFM9UjnmygfhzL3JPnq3tX7IfZmn3mR9Y2KnbabOUmVuS8lIAoaLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
	b=NO2eSaFLZB9lzTEPsB+OxBUtKbTiOGp7a0ZId6ZkdSZPMLRfALpTaXuBVQk9ZsK+OZGM
	 isczRQMe4HuBKKkVwW/iKAospCpb30gfJe1faHjh0TqZX0rd+LBwks5jaoDrexr1yuwgE
	 nv0NsdwnH6i6dZ7+AOWZPOpNrzrYA1Gh1itq6zfSkYuUP4tzQ2iNvoiPEpB7nI7dmoHfR
	 GtLDtRH5AWb6RrfXWKNgOI/yYeu2lyHvb+plMukO47Y6L2lM6TuSAVR+HnnLin3a2VLUp
	 rQgcdgHJRdwocSwWxLvgBcnEWPPRq/80wMVReu1KlH8kgGS2EaFgnawg9f6ZAeBsdRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCB8606A685
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCB8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxki3241533
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=; b=LK0pxDfPITLs7D85
	I3zPIpbnxmwxX+ipyNr2hOkQFlbc+xLf+9wEU13W4+oHjfZ1QNreCgJs/nWXZ3Nn
	dWf4lIY1WpizTn2xOkvcgCY81Tc/HKIKLlihOqYCmI/LWYU9A1Sp9waByfo5LTtW
	jKaxCo++UZg/PIDDQOszGWhhyutFIUHAcWv3JcbzpfTA6Sdx9t5XPgz+F+G4Gti1
	ngdbfY/Kv+diP63W4ax8wBSH8Z4yZ46wFcCSnQgVO19WKsNFaWchtL0I5DQNmibS
	U0JZw0W5NAja729v6rvN2HYL1wtfhUgy+gaAq2s8txVoWugIRrE6BR/CSvlOUTg4
	OEvIvQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmtp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso58079805ad.0
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 01:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450352; x=1799055152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=Ie7g6BAt1PtcXGdQhlK87Wabv+BA57nBsaFY+bUKZeYJAOEz3N8qfhLDc4nKdUNA+m
         q4TwHdxT7XA2vYjk9s70koS8+eNt9saaf+XaOb1owfvbDzwkRCBkxNi74FmFz3ULHAsR
         7Y+B0HggpgNrSXMSvqtxhzUs3VdGvHTB08YddPLkf7hpvcMm7s0DEce5gVPhVQwGqGoR
         8QkGJGoTJig5Zmxb/ABC6qXi3RvpxzFWQti4GY2+qhjhwyWn+10WJImNlj/sDwzrW5Qv
         M85fmnK16u/s6iCxrLM27JzdsxZzfMw2az8NFUpXogKIDa3hqHtPo9Ym3gmAe0HIV2oM
         jlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450352; x=1799055152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=FhclG6COXd9slkksb+RslFjHhR+pFEkyvVFE9oSVap8DOJdU7fR29sc/Rn693PSzWF
         ynUcPX9y0GNqAWDr6uaVgEvakYV5BjcATeL5TJlptUfLtdI6Dr24FGEDZlPuluJWZgyt
         H5rD8E3FN5FsXZwEsiNaTZYOHem+uDPkZRBMIPOtMFbj3xXzDPPxrUqKyjScVIo5soyL
         GfWFWv9acdegUUmzmkseWHg8eoIXf3CpFMWzjHhS/SVueKmmHrZhimwXhuC2Dp2rTCUo
         O5VrrP3CaaxOpfHocdUiPxVc5/qbOmYDW+k+BerGIvcuvu9iiVrNE7o2cOFJ0XTVotRC
         o4vw==
X-Forwarded-Encrypted: i=1; AL+hErHNKFOtSSXKEAwOAL679pW9XqazcY0UvxOdtrysM8QY5Q0HHRzWLZp0x5hqjVy9QgNr5Y2opL2FGSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeGIoj48etLE5CcXn03/V7blmtfhBVqQYNVchkhbUKMdJyav2d
	HVE1Id9ox1q+XWrNJpDfQ7j7aeGsD+9YEZPtxDnA88e4W7/OiE2zkhHghuHFSrtVRLskyxcd/F6
	qlDA6ZVwAK4RKcEE677XtCxx+lwFl16pehuAASmNXwrCy7uAW3YXP20wiDvYiBYNgDE95GMk=
X-Gm-Gg: AZFdTZeShQU5XSg6HlGPO3PuaSe0pEvb6+orCTEqjbWrY3YU5LtOcL9Cl8Y8ptRTbTj
	B6j/x3sXm3rN1ZDgL5fuWomaBzWVQzVGsCi3rjBX8lYN1HA/0rr9C91ZC2+RMseSySrLK41MXge
	AuNpArLkx+z0x8Z3OxFBkKInneNakDZ+RUxVjKuLQ3/XZ9ym3z0MyyOo0C4/SKKr6lmS7Ln/CoU
	JQcZgf5ed89wxlgjbZTkFcAZk5inXXGBr9ecZxHoZ7Ne4006pvBJ1thpkmJe+G8TSn/pOYDUqqz
	7UtICV6khsfgkx8YVDg3clKfKTx1TyfvdMFtppdlYKvbmWxdK+rEUDyVmX1lQ3NSFZYpNCbpFVP
	iQHY9v78TxTP75fvrgTd3KU59UmTxi0VU5Gc97ZAoFkkvIx350Ueur0qsowalsNnY29y3N7pp2S
	DUKD7uk09hA2BTmU1tryFk
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714495ad.48.1798450352069;
        Mon, 28 Dec 2026 01:32:32 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714335ad.48.1798450351600;
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:02:16 +0530
Subject: [PATCH v7 1/2] dt-bindings: i2c: Add Qualcomm I2C target
 controller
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
Message-Id: <20261228-i2c-qcom-slave-v7-1-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
In-Reply-To: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=2789;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=8JHc4W7QmxPFGZrlsDwUbNUCeJLmW/xlb5TsVdnkxAQ=;
 b=0OiYwyM83GIirUH6jSz8tFbA1L1pY9ufipRw4fkYzvPkRkYkFmnXUhpaTnTtIjxaYs78DyD0s
 SL7bkohZcWpCWJ4uevDplK7XLdEk4/Mc8k9VAbuaZBGToz9lMBl/Dmw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b322cb0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=64-jBHeFNbSwsrqMnDgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: BVcKx0bJs7Khp3vLQJboQ0xiu92eW2WO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfXy9PQZySa25/B
 n4B1ua9FetriLf957PhNFfgeVtcRhIIv9q6caxn1AyFW9h3YMYn1kJMp1QhlPnPjZc4kLNzkvbx
 pjY4US5M0PF+TCvgDSoQDXT50IB01sA=
X-Proofpoint-ORIG-GUID: BVcKx0bJs7Khp3vLQJboQ0xiu92eW2WO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfXxRFDMFsELpgB
 Qs3UIEH7TAxdLINxVXKg0VB0dvxclgT5jSraUMPCcARs+MMQSMRddr8RXKNZqjngUHbIhmAN7io
 g3S06f6RA0CAAV0AcHgOcS72+stWjssBpYkQQ155yElj1au4vby1lIomZJcjbNGFSlnkVmG9DGc
 JDdd4P2zjC055nBP+FYVIyIgfNkPAxwF8iDo2eI+Oe4SFL7nuzx8ekrIqb4KDm2oQP1nggBJtj+
 insi77HHnwbK0a0x5dhrdl8Z4qOcQg3ocht7zwcQ4rmGv9hxgmnIV2BR1LPbQzM87PN+itBJVpq
 pLNkxX9iVAKTtS6TwBtit5V0zCnQdol2w+G0PYUBIJCu61S5GHESBiFVHRBfkOQ6m5XJeg9MGTx
 Dp7nxUdHnMGJqQ9eOD5BXlh05UZ1thR9EKv8ThNy9pm1knSuJlWh5eQsAIoyKB4XwTngqvcHBS3
 yjPONdfqwcT7xEhWN5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. It is a distinct
IP from the Qualcomm I2C master controllers (GENI, QUP) with a
different register interface, so it requires its own binding.

Document the MMIO region, interrupt, XO and AHB clocks, interconnect
path, and optional pinctrl states for the controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
new file mode 100644
index 000000000000..42a360d90543
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/qcom,qdu1000-i2c-target.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm I2C Target Controller
+
+maintainers:
+  - Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Dedicated hardware IP found on Qualcomm SoCs that operates exclusively
+  as an I2C target (slave) device on the bus. Supports FIFO (PIO) mode
+  for data transfer.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qdu1000-i2c-target
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: XO reference clock
+      - description: AHB bus clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: ahb
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 1
+
+  pinctrl-0: true
+  pinctrl-1: true
+
+  pinctrl-names:
+    minItems: 1
+    items:
+      - const: default
+      - const: sleep
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interconnect/qcom,qdu1000-rpmh.h>
+
+    i2c@88ca000 {
+        compatible = "qcom,qdu1000-i2c-target";
+        reg = <0x88ca000 0x64>;
+        clocks = <&gcc GCC_SM_BUS_XO_CLK>, <&gcc GCC_SM_BUS_AHB_CLK>;
+        clock-names = "xo", "ahb";
+        interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &system_noc SLAVE_SMBUS_CFG 0>;
+    };
+...

-- 
2.34.1

