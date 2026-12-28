Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450360;
	b=dUl37GlJmKlLBrqg5nqI5KIbZG33UCtzbqWxjyOh7cThjxgcd1tYFjhJ0QKFYEUwQYUA
	 wiFv6OI46rvB28NU+fvLhJT4RybHsS/INASjuDPpHbqi4jlgVbLXRE/2FAgEtKwsMFbTs
	 SZbIwSvq9oRALJFd1Gi4LBowoDVUrDrKuTo//50IxQve9cXofFUqj3GI2HyX5RefMAsKP
	 YjuTREVX3sX1A4ufncNFjLol0Hor8w8VBhWULo/zLQ+rwDcGFdn+RZW4bqdFpcphrSnpW
	 jmo+pnku2MKAMJDfV9cpOaFUFkYtyl84+5kDqHcw4ekHaYxGcTuy/KBL5R1BtVVKETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
	b=LFguGoX40UCgs27QISJSPiMc8QfrPVb4Em30pO1pYg7jSryW7576Teq+xDdbIUepP2+t
	 eWpDvEC8PnGXqeKWBB9wDMs5DmFwM7YSjxdNv62WaS6FgD77ypV5XLbS0oXMpF8ucekyp
	 BPluHzDqXGKSONyihOyJstA6l1WRqTdw63sayxcntGEl8PYOY/DHPEkiqnk3hjPTyU7DC
	 +GlB1/qLXJoqG4XCYwKwkA2Q2yVYOFOqedMK36+VLJron4BDEXbKy7ALUgFgUzP7HwcWE
	 KRjjmV+X5N5sZNe+y+RqlVmQrbyD5Ivhw5MN24WmztM4DojpqysNIAHJg/UPW4NC/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="on/DMvvk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnpDAm1F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE60606A683
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE60606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=on/DMvvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnpDAm1F
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p3SV1376259
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=; b=on/DMvvkt2ULw2oW
	n++OdM5pFSLJS5iILWdgMsesaNBYieTVIXJ4uKd/ZiZp8Q/lc/3FROoOv+oZeRmM
	SYkl8rCe7S7kFi1YQotNgYcUdW7GmcjpSbvBP5Fzr679kAs7m6ruAZqI5Qs4XmqM
	QW/44gz7alsU3HKLAuxtaSWlBtJ/uZovsGUfdlEd58ttK3Lzb97qv4koQlcyi0fT
	hXjpaJMnwAwVjPd3ATETCIRuxRqFOustkryAtruVVqKG/BMMk0ypue5lwffWs+fq
	lAYPD1gslmBZA7UdewM2iukjcUaNpHIetpLaLOnP08fSsONdXmSeYULHE8olKF5U
	ileKIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfmn30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 09:32:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71d93650aso58079885ad.0
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450357; x=1799055157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
        b=RnpDAm1FQXPVeDnVIjOxCS+JjF/TqWeEB2tJXgBSy9pkXqwsfKheP+dM17IHHEJZta
         M49wzbvwlKYvLD66uiLCHHohbQLl7YDWWesH4BBDMJuLaZxGjPRnoAV0aI/NHprfi/ts
         9XLszC/5HXuq8c02qzYO5t2r/YujIPBELjjX5zaYeO9BZo+KPanfGgPowyp9ityIsHo5
         1UL0Vu1I3It7f2+I5KOlC6YQ5wt83rYFpLvfukvxXnoVFxAE6iPVME6SZ3ypl/Vn98mK
         xk4JrTp+Hb9kc9U7Jgti5GHgo5xvPkAP3K9JvqPm4uMwEMTCjjQu83CInG2k2tlOQerI
         hCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450357; x=1799055157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
        b=rI3MIg9F6NGYoCm7AiuoFKP+GMQoee7XdDGY7KmWEqLU0ZCersLoo1iaK7owg46Ley
         GtjiV9TdF9jKC5+oWZeET1xsYoIjGybGY5FhfKKp7rAWI/GGHpFioor1woZTis5MMHrM
         qrCHveRqIkDRgNYEV1+Q6kedKKbK+Fq72UVSVbQF9X9yzMkNUSXIKSvBaARErRw2rMsl
         uU4VZd7wmRBK4cFDHudLuRnNo9n8mHzLzeoGLBin00EzALKjV+m0oXuay1K74gM+M9s4
         clXkB/uV+c5PuUQQZDNCZJGcjznq9IQKAaow0dBskCFgF57LG0u9EogC9uCyoAcO9yjY
         Mufg==
X-Forwarded-Encrypted: i=1; AL+hErEwBjdU41OmMMuaKnTKmkbq4OYKMUGmexAk/4JxJAAZFkfvAUhD4+DIgpBZxuZRHAM/xgh5y9ApQvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl2P1S5q7n+s/P/3P2jsuqI+Cx5+oDlA0HLznMkk4tStgEX2nO
	aeFWvhz3lfFweJT4LlKy96p76uPGZCkPSTUtQREP0+Z2rbFeUpL46xUBLkaP9S+Hibummao9yQ/
	M6v/YmdkK2iwhwB2uDbOJy9FfeHTejxjEb87Q7ORQzANnExQzXDwwMZx6luZE03GjB0mXvVM=
X-Gm-Gg: AZFdTZdLNNWa9ZhKfSDi4AYXMd/sLLD3qe8v6px8o1Qr4qyzvWyEsIWkhLN3/xDQWyA
	dy1JwllLoc28YrvbLBZG5CYbZUEWFKtg1YNeTBOhNnd/BGYcGZcbJqXD5xo28sNJ1L/NoE0bNsz
	L09zYNyEkimdCr9/F6gPYDMVqRaUAU2YmHw4f//Y5R/R+RVJcapvc2sm0GxHd++oaPi2JgsEIuK
	uYCrlRcz2V4bf7YZVIaT2jceOO4tp7bCfF6Sp26KB+M0WQT861EWzaWnwWU3bL8/p0X47K3xV2L
	+3pA5z8D/HmPWhSqeVN07bWXhyzAOwHvm3+LpUJhfbCRxmPhqgZje+3y7WE1Nfozrt0T3x9dx25
	3x6PJCWohlaS0ubJYpUHJbXjtG/uViVMP9jN8c3tA4G7T5tjKTvtCzIPyfJepLMnqQ1VWGyVLMc
	+Y+MqSYApUP72ik+O/OgGN
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr144959925ad.19.1798450356356;
        Mon, 28 Dec 2026 01:32:36 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr144959795ad.19.1798450355717;
        Mon, 28 Dec 2026 01:32:35 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:34 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:02:17 +0530
Subject: [PATCH v7 2/2] i2c: qcom-target: Add driver for Qualcomm I2C
 target controller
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
Message-Id: <20261228-i2c-qcom-slave-v7-2-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
In-Reply-To: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=28790;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=pHJzF7gPoBX5og/R3ZH0wU4c2dQFeBVYIXRY7odz7pQ=;
 b=QIuJelGHHvauT3WoZGWy2xoePnLxCCSxOnLgrBFqBRvSomFWVhhx4xNTnU1tN+H7KRBbbWFlB
 jKB8rdx05QZDN9zS9mycj3d/z7adfKewufdOVFFqGAVYONMtPOYuFl/
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX06eGodD0q7Su
 JBmUMPahQQakVq+jkkib0SWP/N229FZtQJ9dWzaMdwHzV2lG+M8cnIRFcDK1BmVeQlVwSUhOPjF
 4J4Yg0uOxq17G4H8tUEGjJCii8q8T05FjAetl/ghYJxGAfqFX4ON/0WBm2jtXAMpZtRayKsJPvX
 6uzj6uFL8ddv1sKZvHI2lwds2y2hHMfg/0f8mHQFy3d3h5ef8eoSkZ459/9RvqVVPDFL2EV0chu
 5fXGUqv+nnN6wPULGQJqyGkLhoTDQSvejXn3+PhbPRUGYqvDOH4Y7yeH1tNLfeVFbR817XdO3z2
 0z1MxBOJOiYsqO1+zLjaBlLTRwbOY84OwyTPT4FYrpu2TQWbKaYBt9ljZ2JKjMj2i8GT2Fs8ZuM
 eRjHTH7jICOO1Uxucs7Hg7WrbuHJQDNKTJIYDGqYgQgA6IF8Rc0GD5ENWLZ6BRuNDjzpYWPweto
 Ts/kFoCjmMRtWsXO9sw==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b322cb5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PQM2bLR20XjaRQUJH38A:9
 a=ANvjpTWec9JeJY7J:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: OAO8iozP3UOThHefN3YdINHe6Ehu5CvX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX50ouI364xKUU
 QxtKDm/vdEAo+k4zCpxPq0o62/NdGyfOCp0y6nw2AaLCwgztqTwNtMMJkVTPILtBt2s1PHAjAWk
 P+fM+HVurFr+04nzRHj30VqTwG2EQls=
X-Proofpoint-ORIG-GUID: OAO8iozP3UOThHefN3YdINHe6Ehu5CvX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. The existing
Qualcomm I2C controller drivers, GENI and QUP, are master-only and
cannot serve systems where the SoC must respond as an I2C target on
the bus.

Register the controller with the Linux I2C slave framework through
i2c_algorithm.reg_slave and i2c_algorithm.unreg_slave. This allows
standard slave backends, such as slave-24c02, to be attached at
runtime through i2c_slave_register().

Handle IRQ events for RX FIFO service, clock stretching during read
and write phases, STOP and repeated-start conditions, and error
recovery through a software reset.

Enable the required AHB and XO clocks and vote for interconnect
bandwidth. Restore the hardware state across system suspend and
resume using regular system-sleep PM callbacks.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS                          |   9 +
 drivers/i2c/busses/Kconfig           |  15 +
 drivers/i2c/busses/Makefile          |   1 +
 drivers/i2c/busses/i2c-qcom-target.c | 782 +++++++++++++++++++++++++++++++++++
 4 files changed, 807 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..e688a1a38860 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23559,6 +23559,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/qcom,i2c-geni-qcom.yaml
 F:	drivers/i2c/busses/i2c-qcom-geni.c
 
+QUALCOMM I2C TARGET CONTROLLER DRIVER
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+M:	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+L:	linux-i2c@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
+F:	drivers/i2c/busses/i2c-qcom-target.c
+
 QUALCOMM I2C CCI DRIVER
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
 M:	Robert Foss <rfoss@kernel.org>
diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 8e54f24bb06d..8ff6b65e1ce8 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1094,6 +1094,21 @@ config I2C_QCOM_GENI
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-qcom-geni.
 
+config I2C_QCOM_TARGET
+	tristate "Qualcomm I2C target controller"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on COMMON_CLK
+	depends on INTERCONNECT
+	select I2C_SLAVE
+	help
+	  This driver supports I2C target mode on Qualcomm Technologies
+	  SoCs. If you say yes to this option, support will be included
+	  for the built-in I2C target controller on QDU1000 and other
+	  compatible Qualcomm SoCs.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called i2c-qcom-target.
+
 config I2C_QUP
 	tristate "Qualcomm QUP based I2C controller"
 	depends on ARCH_QCOM || COMPILE_TEST
diff --git a/drivers/i2c/busses/Makefile b/drivers/i2c/busses/Makefile
index f19df25eb9e2..8811a96c7900 100644
--- a/drivers/i2c/busses/Makefile
+++ b/drivers/i2c/busses/Makefile
@@ -103,6 +103,7 @@ obj-$(CONFIG_I2C_PXA)		+= i2c-pxa.o
 obj-$(CONFIG_I2C_PXA_PCI)	+= i2c-pxa-pci.o
 obj-$(CONFIG_I2C_QCOM_CCI)	+= i2c-qcom-cci.o
 obj-$(CONFIG_I2C_QCOM_GENI)	+= i2c-qcom-geni.o
+obj-$(CONFIG_I2C_QCOM_TARGET)	+= i2c-qcom-target.o
 obj-$(CONFIG_I2C_QUP)		+= i2c-qup.o
 obj-$(CONFIG_I2C_RIIC)		+= i2c-riic.o
 obj-$(CONFIG_I2C_RK3X)		+= i2c-rk3x.o
diff --git a/drivers/i2c/busses/i2c-qcom-target.c b/drivers/i2c/busses/i2c-qcom-target.c
new file mode 100644
index 000000000000..f9c3b7351bfe
--- /dev/null
+++ b/drivers/i2c/busses/i2c-qcom-target.c
@@ -0,0 +1,782 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
+#include <linux/interconnect.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pinctrl/consumer.h>
+#include <linux/platform_device.h>
+
+/* Register offsets */
+#define I2C_S_DEVICE_ADDR			0x00
+#define I2C_S_IRQ_STATUS			0x08
+#define I2C_S_IRQ_CLR				0x0C
+#define I2C_S_IRQ_EN				0x10
+#define I2C_S_CONFIG				0x18
+#define I2C_S_CONTROL				0x1C
+#define I2C_S_FIFOS_STATUS			0x20
+#define I2C_S_TX_FIFO				0x24
+#define I2C_S_RX_FIFO				0x28
+#define I2C_S_DEBUG_REG1			0x3C
+#define I2C_S_DEBUG_REG2			0x40
+#define I2C_S_SW_RESET_REG			0x4C
+#define I2C_S_CLK_LOW_TIMEOUT			0x50
+#define I2C_S_CLK_RELEASE_DELAY_CNT_VAL	0x54
+#define I2C_S_SDA_HOLD_CNT_VAL			0x58
+
+/* I2C_S_CONFIG register fields */
+#define I2C_S_CORE_EN				BIT(0)
+
+/* I2C_S_CONTROL register fields */
+#define CLEAR_RX_FIFO				BIT(0)
+#define CLEAR_TX_FIFO				BIT(1)
+#define NACK					BIT(2)
+#define ACK_RESUME				BIT(3)
+
+/* I2C_S_SW_RESET_REG register fields */
+#define SW_RESET				BIT(0)
+
+/* I2C_S_FIFOS_STATUS register fields */
+#define RX_FIFO_COUNT_MASK			GENMASK(31, 16)
+
+/* Interconnect bandwidth vote in kilobytes per second */
+#define APPS_PROC_TO_I2C_TARGET_VOTE		Bps_to_icc(1190000)
+
+/**
+ * enum qcom_i2c_target_irq - IRQ bit positions in I2C_S_IRQ_STATUS
+ * @STOP_DETECTED:	I2C stop condition detected on the bus
+ * @RX_FIFO_FULL:	receive FIFO has reached capacity
+ * @TX_FIFO_EMPTY:	transmit FIFO is empty
+ * @RX_DATA_AVAIL:	receive data is available in the RX FIFO
+ * @CLOCK_LOW_TIMEOUT:	SCL held low longer than the configured timeout
+ * @STRCH_WR:		clock stretching during a write (Rx) phase
+ * @STRCH_RD:		clock stretching during a read (Tx) phase
+ * @GCA_DETECTED:	general call address detected (not used)
+ * @ERR_CONDITION:	unexpected start or stop bit detected (error)
+ * @RESTART_DETECTED:	repeated start condition detected
+ */
+enum qcom_i2c_target_irq {
+	STOP_DETECTED,
+	RX_FIFO_FULL,
+	TX_FIFO_EMPTY,
+	RX_DATA_AVAIL,
+	CLOCK_LOW_TIMEOUT,
+	STRCH_WR,
+	STRCH_RD,
+	GCA_DETECTED,
+	ERR_CONDITION,
+	RESTART_DETECTED,
+};
+
+/*
+ * TX_FIFO_EMPTY is excluded: this driver fills the TX FIFO one byte at a
+ * time in response to STRCH_RD (clock-stretch during read phase), so
+ * TX_FIFO_EMPTY adds no value and would double the interrupt rate.
+ * GCA (general call address) is unsupported.
+ */
+#define QCOM_I2C_TARGET_IRQ_MASK	GENMASK(RESTART_DETECTED, STOP_DETECTED)
+#define QCOM_I2C_TARGET_ALL_IRQ	(QCOM_I2C_TARGET_IRQ_MASK \
+				 & ~(BIT(GCA_DETECTED) | BIT(TX_FIFO_EMPTY)))
+
+/* Bit indices for the status bitmask, used with set_bit/test_bit/clear_bit */
+enum qcom_i2c_target_status {
+	READ_IN_PROGRESS,
+	WRITE_IN_PROGRESS,
+	WRITE_NACK,
+};
+
+/**
+ * struct qcom_i2c_target - Qualcomm I2C target controller private data
+ * @dev:		driver model device node
+ * @base:		base address of HW registers
+ * @adapter:		I2C adapter (target mode)
+ * @ahb_clk:		AHB bus clock
+ * @xo_clk:		XO reference clock
+ * @icc_path:		interconnect bandwidth path
+ * @lock:		serializes PM, target registration, and removal state
+ * @suspended:		controller resources are unavailable
+ * @target:		currently registered target backend client; written only
+ *			under @lock with the IRQ disabled so the ISR sees a stable
+ *			pointer for its entire execution
+ * @status:		bitmask of enum qcom_i2c_target_status flags; must be
+ *			unsigned long for set_bit/test_bit/clear_bit; accessed
+ *			only from the ISR and from reg_target()/unreg_target()
+ *			under disable_irq(), so no additional lock is needed
+ * @irq:		interrupt line number
+ */
+struct qcom_i2c_target {
+	struct device		*dev;
+	void __iomem		*base;
+	struct i2c_adapter	adapter;
+	struct clk		*ahb_clk;
+	struct clk		*xo_clk;
+	struct icc_path		*icc_path;
+	struct mutex		lock;
+	bool			suspended;
+	struct i2c_client	*target;
+	unsigned long		status;
+	int			irq;
+};
+
+static void qcom_i2c_target_dump_regs(struct qcom_i2c_target *target)
+{
+	dev_dbg(target->dev, "I2C_S_DEVICE_ADDR:               0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEVICE_ADDR));
+	dev_dbg(target->dev, "I2C_S_IRQ_STATUS:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_IRQ_STATUS));
+	dev_dbg(target->dev, "I2C_S_CONFIG:                    0x%x\n",
+		readl_relaxed(target->base + I2C_S_CONFIG));
+	dev_dbg(target->dev, "I2C_S_IRQ_EN:                    0x%x\n",
+		readl_relaxed(target->base + I2C_S_IRQ_EN));
+	dev_dbg(target->dev, "I2C_S_FIFOS_STATUS:              0x%x\n",
+		readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+	dev_dbg(target->dev, "I2C_S_DEBUG_REG1:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEBUG_REG1));
+	dev_dbg(target->dev, "I2C_S_DEBUG_REG2:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEBUG_REG2));
+	dev_dbg(target->dev, "I2C_S_CLK_LOW_TIMEOUT:           0x%x\n",
+		readl_relaxed(target->base + I2C_S_CLK_LOW_TIMEOUT));
+	dev_dbg(target->dev, "I2C_S_CLK_RELEASE_DELAY_CNT_VAL: 0x%x\n",
+		readl_relaxed(target->base + I2C_S_CLK_RELEASE_DELAY_CNT_VAL));
+	dev_dbg(target->dev, "I2C_S_SDA_HOLD_CNT_VAL:          0x%x\n",
+		readl_relaxed(target->base + I2C_S_SDA_HOLD_CNT_VAL));
+}
+
+static void qcom_i2c_target_hw_init(struct qcom_i2c_target *target)
+{
+	dev_dbg(target->dev, "HW init: resetting FIFOs, enabling IRQs\n");
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	writel(QCOM_I2C_TARGET_IRQ_MASK, target->base + I2C_S_IRQ_CLR);
+	writel(QCOM_I2C_TARGET_ALL_IRQ, target->base + I2C_S_IRQ_EN);
+}
+
+static void qcom_i2c_target_hw_disable(struct qcom_i2c_target *target)
+{
+	writel(0, target->base + I2C_S_IRQ_EN);
+	writel(0, target->base + I2C_S_CONFIG);
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	writel(QCOM_I2C_TARGET_IRQ_MASK, target->base + I2C_S_IRQ_CLR);
+}
+
+static int qcom_i2c_target_write_requested(struct qcom_i2c_target *target)
+{
+	u8 val = 0;
+	int ret = 0;
+
+	if (!test_and_set_bit(WRITE_IN_PROGRESS, &target->status)) {
+		dev_dbg(target->dev, "Write phase started\n");
+		ret = i2c_slave_event(target->target, I2C_SLAVE_WRITE_REQUESTED, &val);
+		if (ret)
+			set_bit(WRITE_NACK, &target->status);
+	}
+
+	return ret;
+}
+
+static int qcom_i2c_target_drain_rx_fifo(struct qcom_i2c_target *target)
+{
+	unsigned int rx_count;
+	int ret = 0;
+	u8 val;
+
+	while (!ret) {
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (!rx_count)
+			break;
+
+		while (rx_count--) {
+			val = (u8)readl_relaxed(target->base + I2C_S_RX_FIFO);
+			dev_dbg(target->dev, "Data from RX FIFO: 0x%x\n", val);
+			ret = i2c_slave_event(target->target, I2C_SLAVE_WRITE_RECEIVED, &val);
+			if (ret)
+				break;
+		}
+	}
+
+	return ret;
+}
+
+static void qcom_i2c_target_hw_reset(struct qcom_i2c_target *target)
+{
+	/* Clear error bits before SW_RESET; the reset may not be instantaneous */
+	writel(BIT(ERR_CONDITION) | BIT(CLOCK_LOW_TIMEOUT),
+	       target->base + I2C_S_IRQ_CLR);
+	writel(SW_RESET, target->base + I2C_S_SW_RESET_REG);
+	/* Flush the posted reset write before starting its delay. */
+	readl(target->base + I2C_S_IRQ_STATUS);
+
+	/*
+	 * I2C_S_SW_RESET_REG is write-only so completion cannot be polled.
+	 * This helper is called from the hard IRQ handler, so the reset delay
+	 * must not sleep. Use a short busy wait before reconfiguring the
+	 * controller.
+	 */
+	udelay(20);
+	qcom_i2c_target_hw_init(target);
+	writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+	writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+}
+
+static irqreturn_t qcom_i2c_target_handle_error(struct qcom_i2c_target *target,
+						u32 irq_stat)
+{
+	u8 val = 0;
+
+	if (irq_stat & BIT(ERR_CONDITION))
+		dev_err_ratelimited(target->dev,
+				    "Error condition: unexpected Start/Stop bits\n");
+	else
+		dev_err_ratelimited(target->dev, "Clock low timeout\n");
+	qcom_i2c_target_dump_regs(target);
+	qcom_i2c_target_hw_reset(target);
+	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
+	target->status = 0;
+
+	return IRQ_HANDLED;
+}
+
+static irqreturn_t qcom_i2c_target_handle_stop(struct qcom_i2c_target *target,
+					       u32 irq_stat)
+{
+	u8 val = 0;
+
+	dev_dbg(target->dev, "Stop bit detected\n");
+	/*
+	 * Short-write corner case: WRITE_IN_PROGRESS was never set because
+	 * no RX_DATA_AVAIL or STRCH_WR fired before STOP. Notify the backend
+	 * before delivering the STOP event if data is still in the RX FIFO.
+	 */
+	if (!test_bit(WRITE_IN_PROGRESS, &target->status)) {
+		unsigned int rx_count;
+
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (rx_count)
+			qcom_i2c_target_write_requested(target);
+	}
+
+	if (!test_bit(WRITE_NACK, &target->status))
+		qcom_i2c_target_drain_rx_fifo(target);
+	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
+	target->status = 0;
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	/*
+	 * STOP terminates the transaction, so any other Rx or clock
+	 * stretch bits latched in this same status read have already
+	 * been serviced by the drain above or are now stale. Ack the
+	 * whole word rather than just STOP_DETECTED; clearing only STOP
+	 * would leave those bits set and immediately re-enter the
+	 * handler, which for a co-asserted STRCH_RD would push a stale
+	 * byte into the TX FIFO.
+	 */
+	writel(irq_stat, target->base + I2C_S_IRQ_CLR);
+
+	return IRQ_HANDLED;
+}
+
+static void qcom_i2c_target_handle_rx_data(struct qcom_i2c_target *target,
+					   u32 rx_irq_bits)
+{
+	int ret;
+
+	dev_dbg(target->dev, "Rx data event (rx_irq_bits=0x%x)\n", rx_irq_bits);
+	ret = qcom_i2c_target_write_requested(target);
+	if (ret || test_bit(WRITE_NACK, &target->status)) {
+		dev_dbg(target->dev, "Backend requested NACK\n");
+		writel(NACK | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+		writel(rx_irq_bits, target->base + I2C_S_IRQ_CLR);
+		return;
+	}
+
+	ret = qcom_i2c_target_drain_rx_fifo(target);
+	if (ret) {
+		dev_dbg(target->dev, "Backend requested NACK\n");
+		set_bit(WRITE_NACK, &target->status);
+	}
+
+	writel(ret ? NACK | CLEAR_RX_FIFO : ACK_RESUME,
+	       target->base + I2C_S_CONTROL);
+	writel(rx_irq_bits, target->base + I2C_S_IRQ_CLR);
+}
+
+static void qcom_i2c_target_handle_strch_rd(struct qcom_i2c_target *target)
+{
+	enum i2c_slave_event event = I2C_SLAVE_READ_PROCESSED;
+	u8 val = 0;
+
+	dev_dbg(target->dev, "Clock stretching during read (Tx) phase\n");
+	if (!test_and_set_bit(READ_IN_PROGRESS, &target->status)) {
+		/* Repeated-start: controller switched direction from write to read */
+		clear_bit(WRITE_IN_PROGRESS, &target->status);
+		event = I2C_SLAVE_READ_REQUESTED;
+	}
+
+	i2c_slave_event(target->target, event, &val);
+	dev_dbg(target->dev, "Data to TX FIFO: 0x%x\n", val);
+	writel(val, target->base + I2C_S_TX_FIFO);
+	writel(ACK_RESUME, target->base + I2C_S_CONTROL);
+	writel(BIT(STRCH_RD), target->base + I2C_S_IRQ_CLR);
+}
+
+static irqreturn_t qcom_i2c_target_irq(int irq, void *dev)
+{
+	struct qcom_i2c_target *target = dev;
+	u32 irq_stat, rx_bits;
+
+	/*
+	 * Dispatch priority (highest first):
+	 *   ERR_CONDITION / CLOCK_LOW_TIMEOUT  — hardware error, triggers SW reset
+	 *   STOP_DETECTED                      — end of transaction, clears all state
+	 *   RESTART_DETECTED                   — repeated start, completes any pending
+	 *                                        write data before resetting state
+	 *   RX_FIFO_FULL / RX_DATA_AVAIL /
+	 *   STRCH_WR                           — write-phase Rx, coalesced into one drain
+	 *   STRCH_RD                           — read-phase data supply
+	 */
+	irq_stat = readl_relaxed(target->base + I2C_S_IRQ_STATUS);
+	if (!irq_stat)
+		return IRQ_NONE;
+
+	dev_dbg(target->dev, "IRQ status: 0x%x\n", irq_stat);
+
+	/*
+	 * Load target->target once. Both reg_target() and unreg_target() disable
+	 * the IRQ before writing the pointer, so it cannot change while this
+	 * handler runs. Sub-handlers may dereference target->target directly.
+	 *
+	 * The core is enabled only in reg_target() and disabled in unreg_target(),
+	 * so no bus activity is expected here. Clear and discard any stale IRQ.
+	 */
+	if (!READ_ONCE(target->target)) {
+		writel(irq_stat, target->base + I2C_S_IRQ_CLR);
+		return IRQ_HANDLED;
+	}
+
+	if (irq_stat & (BIT(ERR_CONDITION) | BIT(CLOCK_LOW_TIMEOUT)))
+		return qcom_i2c_target_handle_error(target, irq_stat);
+
+	if (irq_stat & BIT(STOP_DETECTED))
+		return qcom_i2c_target_handle_stop(target, irq_stat);
+
+	rx_bits = irq_stat & (BIT(RX_FIFO_FULL) | BIT(RX_DATA_AVAIL) |
+			      BIT(STRCH_WR));
+
+	if (irq_stat & BIT(RESTART_DETECTED)) {
+		bool old_read = test_bit(READ_IN_PROGRESS, &target->status);
+		bool old_write = test_bit(WRITE_IN_PROGRESS, &target->status);
+		unsigned int rx_count;
+		int ret;
+
+		dev_dbg(target->dev, "Repeated start bit detected\n");
+		/*
+		 * A repeated start can leave the last byte of the old write in the
+		 * FIFO. The controller can also omit the Rx interrupt for a short
+		 * write, so inspect the FIFO before retiring the old transaction.
+		 * Do not consume Rx data after a read: it belongs to the new write
+		 * phase and must be processed after the old state is cleared.
+		 */
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (!old_read && (old_write || rx_count)) {
+			ret = qcom_i2c_target_write_requested(target);
+			if (!ret && !test_bit(WRITE_NACK, &target->status)) {
+				ret = qcom_i2c_target_drain_rx_fifo(target);
+				if (ret)
+					set_bit(WRITE_NACK, &target->status);
+			}
+			if (ret || test_bit(WRITE_NACK, &target->status))
+				writel(CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+			if (rx_bits)
+				writel(rx_bits, target->base + I2C_S_IRQ_CLR);
+			rx_bits = 0;
+		}
+		if (old_read)
+			writel(CLEAR_TX_FIFO, target->base + I2C_S_CONTROL);
+		target->status = 0;
+		/*
+		 * Keep clock stretch asserted when STRCH_RD is co-asserted so
+		 * qcom_i2c_target_handle_strch_rd() can fill TX FIFO first.
+		 */
+		if (!(irq_stat & BIT(STRCH_RD)))
+			writel(ACK_RESUME, target->base + I2C_S_CONTROL);
+		writel(BIT(RESTART_DETECTED), target->base + I2C_S_IRQ_CLR);
+	}
+
+	/*
+	 * Coalesce all write-phase Rx bits into a single drain+ACK. When the
+	 * RX FIFO fills at threshold, RX_FIFO_FULL, RX_DATA_AVAIL and STRCH_WR
+	 * can all assert in the same irq_stat snapshot. Pass the combined mask
+	 * so ACK_RESUME is written exactly once and all bits are cleared together.
+	 */
+	if (rx_bits)
+		qcom_i2c_target_handle_rx_data(target, rx_bits);
+
+	if (irq_stat & BIT(STRCH_RD))
+		qcom_i2c_target_handle_strch_rd(target);
+
+	return IRQ_HANDLED;
+}
+
+static int qcom_i2c_target_reg_target(struct i2c_client *client)
+{
+	struct qcom_i2c_target *target = i2c_get_adapdata(client->adapter);
+	int ret = 0;
+
+	if (client->flags & I2C_CLIENT_TEN)
+		return -EAFNOSUPPORT;
+
+	mutex_lock(&target->lock);
+	if (target->suspended) {
+		ret = -EHOSTDOWN;
+		goto unlock;
+	}
+
+	if (target->target) {
+		ret = -EBUSY;
+	} else {
+		disable_irq(target->irq);
+		WRITE_ONCE(target->target, client);
+		qcom_i2c_target_hw_init(target);
+		writel(client->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+		enable_irq(target->irq);
+	}
+
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int qcom_i2c_target_unreg_target(struct i2c_client *client)
+{
+	struct qcom_i2c_target *target = i2c_get_adapdata(client->adapter);
+	int ret = 0;
+
+	mutex_lock(&target->lock);
+	if (target->target != client) {
+		ret = -EINVAL;
+	} else if (target->suspended) {
+		WRITE_ONCE(target->target, NULL);
+		target->status = 0;
+	} else {
+		disable_irq(target->irq);
+		qcom_i2c_target_hw_disable(target);
+		WRITE_ONCE(target->target, NULL);
+		target->status = 0;
+		writel(0, target->base + I2C_S_DEVICE_ADDR);
+		enable_irq(target->irq);
+	}
+
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int qcom_i2c_target_icc_init(struct qcom_i2c_target *target)
+{
+	int ret;
+
+	target->icc_path = devm_of_icc_get(target->dev, NULL);
+	if (IS_ERR(target->icc_path))
+		return dev_err_probe(target->dev, PTR_ERR(target->icc_path),
+				     "failed to get ICC path\n");
+	if (!target->icc_path)
+		return dev_err_probe(target->dev, -EINVAL,
+				     "missing ICC path\n");
+
+	/*
+	 * The controller only needs interconnect bandwidth while it is
+	 * powered. The vote is placed here and across resume with
+	 * icc_set_bw(), and dropped with icc_set_bw(path, 0, 0) on suspend
+	 * and remove, so the vote and unvote are always symmetric.
+	 */
+	ret = icc_set_bw(target->icc_path, APPS_PROC_TO_I2C_TARGET_VOTE,
+			 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (ret)
+		return dev_err_probe(target->dev, ret, "icc_set_bw failed\n");
+
+	return 0;
+}
+
+static u32 qcom_i2c_target_func(struct i2c_adapter *adapter)
+{
+	return I2C_FUNC_SLAVE;
+}
+
+static const struct i2c_algorithm qcom_i2c_target_algo = {
+	.reg_target	= qcom_i2c_target_reg_target,
+	.unreg_target	= qcom_i2c_target_unreg_target,
+	.functionality	= qcom_i2c_target_func,
+};
+
+static int qcom_i2c_target_adapter_init(struct qcom_i2c_target *target)
+{
+	target->adapter.owner = THIS_MODULE;
+	target->adapter.algo = &qcom_i2c_target_algo;
+	target->adapter.dev.parent = target->dev;
+	target->adapter.dev.of_node = target->dev->of_node;
+	strscpy(target->adapter.name, "qcom-i2c-target",
+		sizeof(target->adapter.name));
+	i2c_set_adapdata(&target->adapter, target);
+
+	return i2c_add_adapter(&target->adapter);
+}
+
+static int qcom_i2c_target_probe(struct platform_device *pdev)
+{
+	struct qcom_i2c_target *target;
+	struct device *dev = &pdev->dev;
+	int cleanup_ret;
+	int ret;
+
+	target = devm_kzalloc(dev, sizeof(*target), GFP_KERNEL);
+	if (!target)
+		return -ENOMEM;
+
+	target->dev = dev;
+	mutex_init(&target->lock);
+
+	target->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(target->base))
+		return dev_err_probe(dev, PTR_ERR(target->base),
+				     "failed to map registers\n");
+
+	target->xo_clk = devm_clk_get(dev, "xo");
+	if (IS_ERR(target->xo_clk))
+		return dev_err_probe(dev, PTR_ERR(target->xo_clk),
+				     "failed to get XO clock\n");
+
+	target->ahb_clk = devm_clk_get(dev, "ahb");
+	if (IS_ERR(target->ahb_clk))
+		return dev_err_probe(dev, PTR_ERR(target->ahb_clk),
+				     "failed to get AHB clock\n");
+
+	ret = clk_prepare_enable(target->xo_clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable XO clock\n");
+
+	ret = clk_prepare_enable(target->ahb_clk);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to enable AHB clock\n");
+		goto err_disable_xo;
+	}
+
+	target->irq = platform_get_irq(pdev, 0);
+	if (target->irq < 0) {
+		ret = target->irq;
+		goto err_disable_ahb;
+	}
+
+	ret = qcom_i2c_target_icc_init(target);
+	if (ret)
+		goto err_disable_ahb;
+
+	qcom_i2c_target_hw_disable(target);
+	writel(0, target->base + I2C_S_DEVICE_ADDR);
+
+	ret = devm_request_irq(dev, target->irq, qcom_i2c_target_irq, 0,
+			       dev_name(dev), target);
+	if (ret) {
+		dev_err_probe(dev, ret, "request_irq failed for IRQ %d\n",
+			      target->irq);
+		goto err_disable_icc;
+	}
+
+	platform_set_drvdata(pdev, target);
+
+	ret = qcom_i2c_target_adapter_init(target);
+	if (ret) {
+		dev_err_probe(dev, ret, "i2c_add_adapter failed\n");
+		goto err_free_irq;
+	}
+
+	return 0;
+
+err_free_irq:
+	qcom_i2c_target_hw_disable(target);
+	devm_free_irq(dev, target->irq, target);
+err_disable_icc:
+	cleanup_ret = icc_set_bw(target->icc_path, 0, 0);
+	if (cleanup_ret)
+		dev_warn(dev, "failed to remove ICC vote: %d\n", cleanup_ret);
+err_disable_ahb:
+	clk_disable_unprepare(target->ahb_clk);
+err_disable_xo:
+	clk_disable_unprepare(target->xo_clk);
+
+	return ret;
+}
+
+static void qcom_i2c_target_remove(struct platform_device *pdev)
+{
+	struct qcom_i2c_target *target = platform_get_drvdata(pdev);
+	int ret;
+
+	i2c_del_adapter(&target->adapter);
+
+	mutex_lock(&target->lock);
+	if (!target->suspended)
+		qcom_i2c_target_hw_disable(target);
+	devm_free_irq(&pdev->dev, target->irq, target);
+	ret = icc_set_bw(target->icc_path, 0, 0);
+	if (ret)
+		dev_warn(&pdev->dev, "failed to remove ICC vote: %d\n", ret);
+	if (!target->suspended) {
+		clk_disable_unprepare(target->ahb_clk);
+		clk_disable_unprepare(target->xo_clk);
+	}
+	mutex_unlock(&target->lock);
+}
+
+static int __maybe_unused qcom_i2c_target_suspend(struct device *dev)
+{
+	struct qcom_i2c_target *target = dev_get_drvdata(dev);
+	int restore_ret;
+	int ret = 0;
+
+	mutex_lock(&target->lock);
+	if (target->suspended)
+		goto unlock;
+
+	disable_irq(target->irq);
+	qcom_i2c_target_hw_disable(target);
+
+	ret = pinctrl_pm_select_sleep_state(dev);
+	if (ret)
+		goto err_restore_active;
+
+	ret = icc_set_bw(target->icc_path, 0, 0);
+	if (ret) {
+		dev_err(dev, "icc_set_bw failed on suspend: %d\n", ret);
+		goto err_restore_icc;
+	}
+
+	clk_disable_unprepare(target->ahb_clk);
+	clk_disable_unprepare(target->xo_clk);
+	target->suspended = true;
+	goto unlock;
+
+err_restore_icc:
+	restore_ret = icc_set_bw(target->icc_path,
+				 APPS_PROC_TO_I2C_TARGET_VOTE,
+				 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (restore_ret)
+		dev_err(dev, "failed to restore ICC vote: %d\n", restore_ret);
+
+err_restore_active:
+	restore_ret = pinctrl_pm_select_default_state(dev);
+	if (restore_ret)
+		dev_err(dev, "failed to restore default pinctrl state: %d\n",
+			restore_ret);
+	target->status = 0;
+	if (target->target) {
+		qcom_i2c_target_hw_init(target);
+		writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+	}
+	enable_irq(target->irq);
+
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int __maybe_unused qcom_i2c_target_resume(struct device *dev)
+{
+	struct qcom_i2c_target *target = dev_get_drvdata(dev);
+	int restore_ret;
+	int ret;
+
+	mutex_lock(&target->lock);
+	if (!target->suspended) {
+		ret = 0;
+		goto unlock;
+	}
+
+	ret = pinctrl_pm_select_default_state(dev);
+	if (ret)
+		goto unlock;
+
+	ret = clk_prepare_enable(target->xo_clk);
+	if (ret) {
+		dev_err(dev, "failed to enable XO clock\n");
+		goto err_restore_sleep;
+	}
+
+	ret = clk_prepare_enable(target->ahb_clk);
+	if (ret) {
+		dev_err(dev, "failed to enable AHB clock\n");
+		goto err_disable_xo;
+	}
+
+	ret = icc_set_bw(target->icc_path, APPS_PROC_TO_I2C_TARGET_VOTE,
+			 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (ret) {
+		dev_err(dev, "icc_set_bw failed\n");
+		goto err_disable_ahb;
+	}
+
+	target->status = 0;
+	if (target->target) {
+		qcom_i2c_target_hw_init(target);
+		writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+	}
+
+	target->suspended = false;
+	enable_irq(target->irq);
+
+	ret = 0;
+	goto unlock;
+
+err_disable_ahb:
+	clk_disable_unprepare(target->ahb_clk);
+err_disable_xo:
+	clk_disable_unprepare(target->xo_clk);
+err_restore_sleep:
+	restore_ret = pinctrl_pm_select_sleep_state(dev);
+	if (restore_ret)
+		dev_warn(dev, "failed to restore sleep pinctrl state: %d\n",
+			 restore_ret);
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static const struct dev_pm_ops qcom_i2c_target_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(qcom_i2c_target_suspend,
+				qcom_i2c_target_resume)
+};
+
+static const struct of_device_id qcom_i2c_target_dt_match[] = {
+	{ .compatible = "qcom,qdu1000-i2c-target" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, qcom_i2c_target_dt_match);
+
+static struct platform_driver qcom_i2c_target_driver = {
+	.driver = {
+		.name		= "qcom-i2c-target",
+		.pm		= &qcom_i2c_target_pm_ops,
+		.of_match_table	= qcom_i2c_target_dt_match,
+	},
+	.probe	= qcom_i2c_target_probe,
+	.remove	= qcom_i2c_target_remove,
+};
+module_platform_driver(qcom_i2c_target_driver);
+
+MODULE_DESCRIPTION("Qualcomm I2C target controller driver");
+MODULE_AUTHOR("Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>");
+MODULE_LICENSE("GPL");

-- 
2.34.1

