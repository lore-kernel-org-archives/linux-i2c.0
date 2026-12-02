Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216507;
	b=V6sa3cDh/OrrrrQLQ0w5D1+q6UrmVKEJ1xGPDQ2j5ldX1kaZ1kQYv0kErPRxHKuwofyZ
	 c4JbDyOUBaH3WS/mVeD6fMo++N/sFv8es8WNL6P7Fj8mO/WmCNf6xNydYt35zp60D6ISn
	 LHYniNz66HELZimRgm86cAT/e2exSAiPlp/jQDdwOdMERVf6khgu5SSJDYECE/wT/WMup
	 R5iy7ZmyXckGxg8ElUDd5jKDJCwowWMBsmtUzu+q92g7KsR0iVsiiZErkhBArKzSCx+JR
	 VOr51ePwj8+bQH1GIjZZe7RLdEo4tgc93xkwtNe5+DZNqKV5qPmaXfkynLfqKzYPkgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
	b=a/A6Mk6JgvnpUaaWOkgUgzt+M7BEF4+esMR03OjqLRkSgm8vxYKqgKVq0TiVhKHba/Zb
	 i/ays7hXMKPqtVRkBlZwGMBMM2RtNvC8AmTGLShnSDigbth7jErJ17wIuQx2iNo4qBAmf
	 0SF+Iwwde2IxpeOWp/J3hiiv7wk1PLWJkGyIC/OpRDN7/MStUqzvzYcVWQC4FbSrYmaNv
	 7O301FjSU70xsVSwY6cIhf97XvO/75aEX1AGJJ1sFBHwtkz219MdSbjvEYNEkImxd3Hqn
	 hGqhxWOtLlaryFJIoNwSDwmBHb+fEmZ/rWqq6+KK+jmLtzvUAujdNyeXhk3+UeXTWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E28606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 13:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmlKw459639
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 13:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897
	jDMo5+lM=; b=oAYEe5y6lZTJ0v8go/JWxP2J71U1F8aSDcNtNNfL9D50DmoJn9x
	OxAtiioPP8oWEyE5eB3z5e6xHgfAl1F/A3oUeYjzio02ayHqQA1Nd1V5zk5aKJ67
	fHk/juWce4kRBjogLo9/BLVMVvIJ9EQZpJv3/ZrWfLATIl0c+1wvezQz6yqP0Ebd
	TGymO6jnGsLNqAExyAGqA81eWj+uYtk4pPOx4yOhta+UgMpxgWkCx5RbpAwRKmD0
	i7TOqrBWTVxZGxghC2VqIZlNOiVehS3XhZQGb0l0zjpN7YZPUMhcymPmHMoW2Ntn
	Fl5h+OCsUUuLHycUCSv3wL4ZDG+GPCQGYEQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrfmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 13:01:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdec55db650so3305195a12.0
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 05:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216506; x=1796821306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=eJuD9tVPXpAcxAUAIYxWLxqjZJC0mxLhMONXoxfr83UQpr+BQUl9aYW2QWy1trkHGl
         TpuOpjFJ6NVZXr6QKlA3D4pdHGCLXUuX8wNMxniXBTY53QtEUiss7AhHWhg066LHqIye
         kIMMHlUXrPDAY1bCqJeA8AfUK1M9v4/mQSuzF46RZsbQPG/A9p/TUbBQY65ZY6WaJOpA
         is3d+ooxjElZ5vCXaiaHyhRRlH4NjyazJWCJxHDAyVeQsJGKHvtGVbliS7eq7VR/NrBG
         MRn0CWfmzitbMbGtB/ZIkURJHITMHHkSLOkcHNWC/gV4sOa3bBSska3/aJ+ZpMnkQ5VV
         PzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216506; x=1796821306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=0sLJhW9t2C1pG81v6e7KCwagJMf2ljkTKkQJwXP9PwEXFYahpr4UccdLxxG3TTeCDI
         bPgjdy6hbTHKLkAWyWuRCgAiaA3x2pBh7x3/YT7ApQcSXrpGMSRKZRBes6UPc4/J3RKy
         4ruwfft2AxuugBE8AN24oBNmhdZwg2lNJwosm10G5dY6U1OSPR3tWBdW8Hhrs1DdMoPN
         lO6vR2Bg1HWeT8GdzRfJ9a22BUU6K+vCDiAUfT/7AxtdUe4evFWmel4m/3M+ec1V0yFe
         oy2xouBScYdpb/acWE7TVL7iuV+b+hJ1dUrIpOlA6AyohKgcMT+/iJgpvrStYOQoixwg
         GS3g==
X-Forwarded-Encrypted: i=1; AL+hErGojzjBP/RkbkI9tM0F3KLBERHIySa3XE/rw1V+dK20UzgoG3HstbzWWMcH7KC+485goD2PQgK5Xgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BPPBr9oAAhq6JdbGiOScNpicNlmHbJCoh/1xdHQK9YB55iX1O
	HIbbfXzVHLqe/5U6KAYQIZzdoVFLFtYzrNaGc8b+08UxHDYKrKfZSbLhuAJS8y6nBZro6ksdDfn
	Buh+kTjVPVMcASHkVS9Z6yIL7z2/0gjJdEqiQT2N01lHsm5iJzmhnhp8dzmTPHTY=
X-Gm-Gg: AZFdTZe79Atr0WWDd6SUpb0S/NVaJcZAb0cFBnnXmN8f6AgZtL90g8XDDDSRbrLNjsf
	QjLYh6kzhq36rdzw4VYrdPKdwdMo0vcyM98Apw/VGW2E2m6Wu3w+2BPDTs/0xLWz1cEN6xABTtj
	n+lyh48GCXBGhB4tZsU2c5whaw7E4iTkNMkNpuLn3jgZtxncxQ9q03p2tnlXZqnvwzcOIb2hTFZ
	JDruKwZdBPLRV+ZPzNPBGkYjRCKFI8ohDImYnFKgVPTCzpR3/y3gSY8oV7x7F6OR6INbPhfC9UU
	mgCTlk5i6vZ6koi1Chp7k9oPiLikPSX00DZKqT6k8EF0XM+bikS+LKbwAJzYEkWFWaSqzqY58Y1
	5xKVk4NqG1BK4ugF6NHYv/Xkbd07CNfjZms5kxcznX2y9wjOKW9+xCwzjf48zcNA4h8l7FW0Jh7
	hWNi8qkAmOOUf4/iTbo+2FFwe3cKojDXLvseLMb+5u6fQU0O0HnmVnyUM=
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023367637.16.1796216505801;
        Wed, 02 Dec 2026 05:01:45 -0800 (PST)
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023247637.16.1796216504577;
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21976705a12.13.2026.12.02.05.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:31:39 +0530
Message-ID: <ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: XJw3psK_e2ZZ9g42lHNSN6A8wKuZ_Gdf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX60xaYXgUluly
 DFJurdgFA1Ei3IZci0y/MGXMR8tANT3d5EAe1CFo27dE3XCokGACfOa5ugPeY6ze3qGo0R+5Kwj
 kk1vMM/pZhuyiMbDXtW7zOPNttRGgAc=
X-Proofpoint-GUID: XJw3psK_e2ZZ9g42lHNSN6A8wKuZ_Gdf
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b1016ba cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX0WY5Ycl4RAuC
 IYZ7zLhLKpqF4nmJmqVrRyGqhmJb2DPgEQUgWYlODEzRKEf5bRgZmSVgHIbqD6jUvqeJXS3N6qB
 dSsLrGHYkPrMdZU98ZT5OZJKqrvAyCFzwF0MfNzkYDL+nJS90G9vsRHFTn0GFsZW5mKkxY1VjDo
 L8J8Cv414OHmu3SfEv9lRLQxb+DCKt7c9jdO7Xh1KQSUFizCgV3+7ShPOb6Xs1Y1K8O4935Q4xe
 P6mwVXmX7IAvfxGPrsUsKFu8b635xmhJT6saAvrOMh+5Jkr9zQKuOxunp927ucPfi8sPhulmAyV
 vOwyZZJcJ/Cy9LsfhR4E13McsftAQmqPoqpvCGvDxL4byF8DAwiS5KbFiJMVqrGvlcaOlTBVXV4
 +ZdSFt/dCGwG5c0tH8fVsXdGUzhh6Vc1Y/PPJuhEWj7lZNyHSWHVfjouzmBBr6TlDYzPt3NGFpl
 XNIlumYiBAKgJltBpLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020051

Document QUP GENI I2C controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 04caf622b3ba..ffa2e85be59d 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8797p-geni-i2c
+              - qcom,secaau-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

