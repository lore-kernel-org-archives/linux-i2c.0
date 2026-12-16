Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407316;
	b=i18OWRNcTl2X4eHDh/uGBmoOhhxetWK8DDQr119Eqpw4e1Oxut4e5BXSsPv289XVfDcu
	 g2avgmrPwRyV/de5WEjA5Q9D0AUVOlSP/AHMDJZRooErMJxzcSNK5W4J/k27Lq6z8ix9g
	 DPxySrEPnOGPM5L7gELx/XtlJU7PVzRDJq7A3RTiTFRnIZhi92zalJORIYPlj5zUQiJR9
	 Hgz7MpANgQyli1F1quD6lcXc3wLcpqIlrkBQuz+FOe6L3TGV8tJv2Eo3ssA87W7xCJKdH
	 ml2BOghSu2ohW3+UsZzq+EK5oCtFNA+M7Qhb5Ra072zk3NPSs02wSi8EL1Et2IsORLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
	b=O8y8QmEvG/cvDZksioW8CQi9T0XksB17fiTSd9tnw2wZPnJXhWcWvSLxmyvtiv+KygoG
	 Pa7r/PTClrcAXeUvhf1s/kCJL35kMn/AZqYrUcLHcYGXhj4TxoMyjGie8fkGN8KkkPLYv
	 sd8HqDw4Yox73N5x2kaaKy2CH1bxgbQSQRZ6OZofmQ9EDzkS95rTGJy7MgwRR0w8LoZHG
	 NBwqPVfyaamXGFAHSyi1w7zilVimVXLxJjj8+bRltsboUgOAym8U5h5PhmyblEqjzu20g
	 v44TE8OwRF5dKNFd0od6eSF4viDbiZAstqkeBxib1Awd2U65V2Wd9UwqaMtxRXjavbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478B2606A31D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 07:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bWxM2027392
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 07:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZ
	RjjIfMDE=; b=SDqzN0M6C59hwEXlo53ORzj37bf8y3XM9OhhbGzMsjrryRyAEE1
	od+9SaDed/7YkaNHsT4IdRJ50zdLIQKaN1DR+7UX5BAwyNPQM++Guztywf2D0QOG
	DPGE/Q/YWt9nq/5Do7Au7mYt7GdHfrTiT5en8fpI9qgulecchKNtlf/sIqj8rSZv
	zw4gdkvUN1f9d+pyc5sLO5lpQvPGlGTxwQAlXg/MRA4SPimdPM4dpWJwzrSE6OgF
	/VHg+ipgQ7EhABGslDGgx+OzMluOSEoJ4lubjaLiH5BpdkXa7iwhzHm4IqbkD3+b
	GzyCl2rHGTrPJvvGMWuefwjYWzaG93OlGzA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4b8x3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 07:48:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b46af583b5so290565a91.3
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 23:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407315; x=1798012115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=ZKdeI048n9HG9jNNlrDH0uK31C4wTki5DVom0sOhnueRwI7gYCv0tGWtaO0EiyZxAd
         /+zBcmUmOwnOVEnvRcQai5FfC67ADsJFP68pjJqaMWpbxp/Yctkn1IgCo/Qvkv6a/TIx
         xo7R8aekax1OL4PYGOk/XUFUOg9pCkQlcdOioyfjpRlkgsEEnkbFA59HIhcfl2kJDAiF
         0vkYbT/xPaWhzHlEyMGuhb0c+jFzBh6jxupiBe+4QD839L1sSZ/O3hNrKZBZOV+v1gzD
         QJFuWPTk+8ZKconvM6AF40g5U/NFovFxAjr41WAvkL+szt4SdfOc1t80wVNKuX1hJXlL
         Woog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407315; x=1798012115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=V8+aA7L46YDwvD4EWV32wESW/TsA3cM/8upBshFBmK4ZwWxZ2gH75NdUDoWTKMBh9J
         req5WzMXobOkpSGzj25LuZAGCalRumX51S4e927SG7bmkkVAPIkrBAVyjb9y5CGPm31L
         /KhmTRyBPigkDpGyQD0EDvo7l5O4ZNlYAz9oIBXHuDJI5pZbey4OEpKIGJUpyB3EESJM
         O/1Xx8teinduwrvcPfQTUsd0UEYLZDLWGDSXPkJzq/x4m+W4A+WtposAr3quVC8ntKym
         bFhzmGkPWeuDGOPPvLEjG3/jIPuxy2bsQd0NVpxBf1eSQXulRGhdhDFnk6IA3bWFtGCm
         JE7w==
X-Forwarded-Encrypted: i=1; AL+hErH73XhbLpgdAAHlJo9lHFub+NAW8FCNTIQYyXajGBDst9lrws2HCWcr+5qGNcfRRCVsqwtGcJ9oZLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLua8rWdMcBYRIH5EOH4bPDCIbHf+N6Qx1mqJhxLYFbXip7Paa
	Da0ttXMQvg3XuO/edYZZGljT4sbS/gUPUBed9wtaPp+8ZW8e8YOPLuCCfHMSxVWEBA4Sx/jipLU
	v9KXxnnVQHBJ4O7fitvoZTNNWDY+IOWoLaKtPj6JzZIQYpwP0TW0W0AQZNg90SYg=
X-Gm-Gg: AZFdTZdbirLap8sbQUYMpsWztuy5Wl8otdWaVekcMf3sJDaGZ266TPG6p/PMxBT+lpP
	eZHodOFi3eAb3PVQw7IuJH5hkEKvRT5YSpI7FBKOdGyfs80DGIO2kri2dPYpPqvbfOWx4yMu9Mc
	sMw7d6moiO1MPo8LJvEAB2qo/ve4DHnEN9ITZrzKZFu1MZBlrf9LgTUIH8NBNsou/hmhvxoL/Yp
	dzUUwquTp6iUtjdgAweS745DczL0gv4TAhzQ5jSoYIZne+JQ3eZh+jUVVj/6/D2vVZ4pycD81MC
	A1Tsq5LknGaxZlJnGDLg1VOInHmlT789EHEllIY3Vq0IfR7u/TLrDtd3bwUBOJvk322JBA83wf0
	EjLNXcj+usSxgZhscOeTwHcymXPoX8IFhAZ4GJICxLhm8NmwEZbVF/GQUGp6nV5COUmF/sCWpKE
	VVzMile+VCzo7GUfOYNzoDlBiJQHrs9sG6sr4ptxXYrWrJux6hK75zDFVXNONC6w27A83K6ljM6
	Oik3A==
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750833a91.2.1797407314748;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750809a91.2.1797407314186;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm1905314a91.10.2026.12.15.23.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:33 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:24 +0530
Message-Id: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0cZXP+kWVCBI
 egSHeJs2vugH+60tbH/lLnhiNxjuMF2dA2oKKafJTxeWC7ilRABqdygNaRRyzKfgZiJLsOFVwZM
 ax7iF0IupU37LziQl0wF24JK8mRbh+0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXzA6XFHmJUR7s
 3UJIh+0Q3i9uGc1BJKtFR8GdK8NxhGosPgZMwF2iR52BtFRpZGq40mIDQAalKkPX/u9xySyYipg
 Bib7xN0JZUj8r6M9x5BDYIngX1Txc5khDni1pA0PsPuMJoPCl8teWDSPsqA4QjKizbUoYxOP7/w
 U7SNo/AY+0iOOmnBOLsFPAJOTtRGKRp/TlBqZiGvFGDpmhQ8yc4TEHGkJvCKi93lPQLfLgIw/Gk
 i2Lp3raHJF4fPeI7WTMfQJactcq/D7MkvyV0xb3XEbkEM5vPMvGc301muddL3g9WsshZxQrnR5E
 KfdBx5YisjoBoeOGIFvCRmVE8CJp+VSJvrHUmOaDxLCKFpsCHHhVgr0D7T2noF4GoPgjAK1pchi
 XVQQnJrjg2jstSYTCioRGxIWC8hYoXGwvxbQkLRVkitwjd7ib9EcXPehwtPMqHYW16hwaXFy0uN
 9f6F5OQsba8DlVsfSrA==
X-Proofpoint-ORIG-GUID: X3t39YU6Iot-VgMQgSz3BcMl_bq9Gy2p
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224253 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: X3t39YU6Iot-VgMQgSz3BcMl_bq9Gy2p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add compatible for SA7255P QUP GENI I2C controller, which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 4b2acddc23b1..b0ddbc2b2ac4 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-i2c
       - items:
           - enum:
+              - qcom,sa7255p-geni-i2c
               - qcom,sa8787p-geni-i2c
               - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

