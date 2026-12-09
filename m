Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836448;
	b=TNknFDIC1ndNmrplji7Pp9J6/pyhW+YQ+CPv+7SpRWB9OnP6K/TQ0jU3XHv1okhfBdAe
	 8l9BhWB2MYQinWJg3NeDefG41L5aJkPtz25pJSmmrXWysdIlyfSgCdvO4KT8necBRBBU1
	 nKKQlKt2Rd5Xy+8/5SHZJYcD5YB4limMa9dPUJyXBKFkf2cLwj6H2jecWmKVrAdL3KuUu
	 U00primr2XOjJ6N7PB4sHa1AKKbx9fbo4Dy0/GOcAXHjYmMYpnYsWT+sHMSccNI9nKwGH
	 KhhOzsAS0GQ/EcDW8Yo8wgGnc04D6MkHVjyJQA0yv+XNnTOZ/JcXzfPT+1bsDPzkEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
	b=B9bWlTqBatrTMOB4SymPkF6+co+S/fHxHXnrpw9Kk3R8W1rK9kqs8AOLLc7D9MVAzdqK
	 ae2ls2lOtvDIi6PS76ftig2m9qGkBOVgpXgiPtEdn0MHnEiKYQms9fSiH042voQEEHwj3
	 8AijV87JaGAE1X9eZCIc6HvJvVkWUS8GK7FbpNzmrEq6XaXzFqG6uhYai1UQiaMI66IO9
	 n4/URb8ZRJ4XMxBLSYe81N4zhRtHwc+TKKsHFyZxJd9SIxFWq+uQoKQrHoET/Dj+9Q5wR
	 bkdxwLWKOxX1lRKxzighVS1kQM4bHerdTYFkJbwdftd7w+HNHmFN5txnvo4fPNhrl3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuIFsVzi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOb3ol8B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EA6606A33C
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 17:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EA6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuIFsVzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOb3ol8B
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ft38r237085
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 17:14:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=; b=UuIFsVziOAzUyTvy
	GVHAAcRCtgFPyWJl4L3U/miVzUefb9H1Mrvu5jFFFL1PHHA0Yv56QBR9Xfi7x3Jm
	vl7XqrTUxQSnOEhl5jC1PhN0m+hJcvrManJlozvNzTzpcLpddGCi0MiFS4nkTUtq
	+5qpevTc+sjfOKBwEey4bY/19tJloS4zz3daqZP6GMVc0+CU17OrhfhTfRe01qBW
	D0vHrZNn4w12XqTcUgE9Cp16YjgeDfbRjUVa6krDfmB2hxbuA4thRlV9RzrTWPUK
	bKEsA8VAghjaoNtXdX9U7aVCpcS/wecx+vfZbmOG136j/jObwsuoZo14Y/g9RgHd
	UxUo6A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqgnj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 17:14:06 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso947180b3a.0
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 09:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796836446; x=1797441246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
        b=aOb3ol8BSfxixWLhPHIKagRm2ME7iGL0D90IpDCMfRb8UYWYQfONbny3iUi7KYdaN8
         1HqYd5dnSlniTM8cLtLXTNiCdc6RI0DXSbb+zTtwFo7RrFIPKhW0BzI8yCoeyz6/NgdP
         mP0L/KWyTbm8K06UQTLUbq0pNeaDImzFk5bvbWH9h3LrhLFmKYyq4tVdwkVBH3BOtSMt
         M8yjLx2LCBGUUiNvTo+Dqnu5qvh9GbyHzPcSfsgFhNp1qpEArrwv+BIf33SaL1B/NuTZ
         kENJjRPhxWmL9ZlTwtpAM7VU2yKjjo090SjKroE1tqS3hwFdegs2rv33blCOAFFPO6vl
         XXhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836446; x=1797441246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
        b=bmiExkX4gN/rLXj7I3rosOyh8ntKqsKBiYCSTJaCZt3x2P4DxZKDNj9dkziNgBNznh
         m6xLjfv+2kkN3aqXibAeOgZr+6A0H5Cs9G3MM0PCSZq0t8IehCyjGBpBivvJhAdLNr/y
         NUSV/3lsOIUtPWmlh/+wNgteUQQH80zFqajxCKGB0eRZltDNkfICR8KKO22TRLYZVXhC
         6YnmXU51p6rAH6bO0kDUhj9aJYVQL3Ukn6h4CwU6ovmEu9+aXLF2Lcp6ium8fmfsTaiF
         0bPWEWL3cVFnKYD4JYJyqmtr2Rz7X8StbqsYEku/+LUAhniefpdK8/IsHb3uRRPJRL5X
         y7uA==
X-Forwarded-Encrypted: i=1; AL+hErG7qRF2hbW/JViqgDPvV4a9OHF0JL6lE4nn5C8BkVvyF9+0WjeVKDl4ckqkrInWeNkj+Hmr1wqNCI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOc2GKhT2vNuktn59+LFJRszYYS1xd6UdTSblechDCUtujmWVG
	751PQPJSJprF9xpB+p1jVPDI5fzzXgGc7tZUFlslgX6EfBOF/amyVbvYmlQ+t3+Vvd3EFEdhWj0
	4++FCGX6nIGb1YohIG6nQ/wmsqsoX3CQHXvyZXBLCmGOlKNEY8InWykUiiEY8C4M=
X-Gm-Gg: AZFdTZcFz6n39VSFD5G/ZzEcebM7ts7h3TzESlluUUocka/UIKThDKTmu+CpcuJTPoI
	hXl/vq2jl2KyiRFgcjUy68urAaijyR84Bv/Y0xFjTAY897UXTe/N+6mlFnExW/15A62kJ9ZVZ9j
	LORb3VVlI+JZ2SuYeNrVG9MKRn+v7BHNnueXMAfN7ysfCK65Gj7j5G3Ub8ElSYXD+WFDvCT2NnT
	yLceZPg46ULvl5HnuadqqI09thFPRFMaOjn5E/0wacZTAIVMLgxeKmLuDnbfbw+3jHlapzsiVDN
	7jEL8Ls3OyyH3fi/qn71WmV3dGY1HB16kdwjea/PmWbKlN6OUpVyEnI07/iGVpR+zMiAX9jzUHN
	YLbz5+GPPXlkZByrFnUPprR9LYBhxG8b0AG5bIXoLvDRcnBl7oRa+bQB5B3lrmHmKySG/Xd0S1d
	1gAco6F5eW
X-Received: by 2002:a05:6a00:18a1:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8e4f94a933amr3612413b3a.16.1796836446075;
        Wed, 09 Dec 2026 09:14:06 -0800 (PST)
X-Received: by 2002:a05:6a00:18a1:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8e4f94a933amr3612383b3a.16.1796836445618;
        Wed, 09 Dec 2026 09:14:05 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm835896b3a.24.2026.12.09.09.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:14:05 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:43:46 +0530
Subject: [PATCH v6 1/2] dt-bindings: i2c: Add Qualcomm I2C target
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
Message-Id: <20261209-i2c-qcom-slave-v6-1-95a3a3b5d8bd@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
In-Reply-To: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836437; l=2790;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=vuxpQQHSHpogoXgcj1g6nYIyqWnif7Aqe4zqMtU2VSg=;
 b=BYTKnyfBU5XW6dMxbHAYib1VTVZdLyJPLSFEG+j6tOYtsiWJvxJzUUxCsb8KRRZY9HYPSNj1x
 lk3hcoUc3V7CFRa126NTxgZ4hTgH+UK98LeRKDmLkfH3ptQXtdbRv0n
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b198c5e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=64-jBHeFNbSwsrqMnDgA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: m6OQuFrkgf5NWp6_p70Hh6eWV3wrZIhb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfXzxodd5jbA9q+
 9OnzxRuASdH930ZpiMohL8hL9bhzQWCug9kRZzwbUKui5AdHT22Z53AnhALhSBx0xla9vpIy3Mi
 REmKEWnl50xofgK6gzeBuGREfJuFuOc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfXxkVg2ie1FCBx
 Qzx73TSRTG+SqAgQW6Gn7q3rFNRDh/Dw6W6PQ7qzoGyb/zv6YVgwFrWXLjKZKL3tcy62R79pLG0
 ceMleqbYnuubOY3iRZyj/VSVQHOYO1VIyCVaTuxUYTCcRWEIWStJNJ6tV2XHV7pumK34QT8gZ/w
 cqMKAX2vCQrTuQ0azhSQ3VU5h+ef6Mk12ITdA24x3w9utFdTxFG0KlRLaen62LWdeWDNu10ccv/
 KQZ7w+2OKhLErslclToYb27as3zO30xoQJX1+0pjPThJ/54yeIQhinxnMhDF2tiWBb4Y+chfRbj
 JvR0hpp3JcCnjqpvu7wcPJwwBcaZLYpoyTaJLdzO5NrMXP4jTwbRLHzD+stRHBtLbL+TNSYaEsb
 Ijh0XFoQW1RP8bYRCP1lrKMl8V/bVEikEotI+l4cQfac2OJucWchEhxDHtWbRPBx2+eLuo2e9+y
 y0kkTmE5W7Ph4094Iyw==
X-Proofpoint-ORIG-GUID: m6OQuFrkgf5NWp6_p70Hh6eWV3wrZIhb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090064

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
index 000000000000..9a6b08f0ab0e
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
+  interrupts:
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
+  - interrupts
+  - clocks
+  - clock-names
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
+        interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAVE_SMBUS_CFG 0>;
+    };
+...

-- 
2.34.1

