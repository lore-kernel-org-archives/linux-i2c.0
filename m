Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843199;
	b=5Z93O3jukgZJAoF7us6Y2ZQoLtIrvipkg1xazakvgbDSr0c+nBM2ZA+jJRQ95Qxy3syZ
	 xUMVaA5FZgEMz2lnMGzlS7LmkK/kIFjPmXF14w8R+xVeqzeLy3R3vnnaXro8q83qKhpHP
	 6V2oLZ4vOmvcwpeQO97YPLtNmCxvT+L8Us4h6mz17PzLOIkZEIS1k/ci+EGpS2ah4Jiey
	 RGohfKbnFfaLmpa9Y4MtkET2ynCD0B85KrqVOyTyBhNsKVYsvam2rDBxGfuWT72VthUTE
	 8D7Ewot96uINxQfq5oCU6M9tInLfhuxK+u2/2r/e2kM9zB9zMHMd9frJ+jlYXSV2olA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
	b=lJohzF+TyTX1yTzK441wsNprnLiIbP7rFHgak/FcBXFRfqdqpVJMw6KYv48MeBR4TJ1J
	 WBkH+ATPkig6NKCvJpmul1QJHXlxdFjGppKWI9cM66DcQ5N5Q05rRzKvXn4t7Gh1pYPpn
	 H9qQAUTiNANU/l5q0RN5t3mOPVRh+TFfWry1nq9xQk/0XYIFr558TtlR4HdOTLbG0x9Wh
	 oSg4ios5KlcL8p7I7amf0KZRXxRabIrTeUiqHOvDgeELUQjU3p9BtD+yIWbI/FmFpy0pf
	 tIhhnx2IO14w8lc+9Hg1hJtlz6AauL/6Ra3NXbZZF8WiE76Ay+xdoZ7nFcMQz+5Ayjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UGG2B/Fn";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460DE606A32F
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 19:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGG2B/Fn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qnC2749072
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 19:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD
	5o/fobNY=; b=XTFKyPO9Q7a9zGwVmMLpePCzKabq5z1IVRvoPeN4sQOxKIddG/b
	aJtPuribKp7QFrL0OmIGOLPL/RLq8jUyYMLewbVEHnSCmZRUxrC5oQw1L9GaU6ig
	t1NyGwtdP3WgNB6jLU+93ERT71RNA5TvsGN7m7lIzrHei/DaAs00wTGh7KqFFZwS
	jZKh5hxSbMRtn3bEzw+7hi/BLooR2rsCHV0q6+N3dWZOvFLNXwCJORYWbphnznNI
	3CWc/xGfxofX1aR2kBFDRnkwXLIOCi7tPAJ9EHJNe/JrTINQ/cySq4+znJ4wWgqk
	PfpZUujiJMKpHgfeS1kUt17EQMtn8WGO/1w==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8p6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 19:06:38 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13c91257dso670652a12.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 11:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843198; x=1797447998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=UGG2B/Fn5NWe0AYbElpr3hEkvj1wboLqjea9aWRT86M88P4uJb+Ds74U5OK/ftIxV7
         NiYvlKhX7TSTOVBGVF57BPbqhlRIwvvvIns7TJRXQ16k2kR6OPropFVuqtVTjkQLCZdY
         vLPsa/uTQTkIxkopwUqkE1jed5iggxdGAWzEzrJwZF+9X5lJ9HI9Kg0A3kvS/7Z603lK
         F2bVhfOIsaetIfEodDIx3kXnjzHH9Vnmc1GAkeraGjmd3il0zLuCWZPOoLJRcFBP4eRq
         nRkPEEvO0e7VHm8wV/hUFat9/298c9sgBlCN3wd2ZfvRg9XaYw9kYHMntof+z/7I7png
         RYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843198; x=1797447998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=n5d4zZ2/WGblZ6MUi1sk4a6UJqEWRHMtemqvh4ukjCwh1OKfhWv35r2+rzCn3InOVV
         Dx/u9keMDbLnXqJNSWa2CQbRYo/KQ42m217fM7jpXsDuRv9dKfWz7iMCFOcchb48LBTk
         kRZOowiTz0r7cBSrCqXHYn2QH/xmDCY0pZ4mtE/gMELllM4RjAACZGki8WBF7Ty+SviV
         dEQQ3lZYPzAwTNCaBwT9aE7W0bNPPaQinHVkj6+4Cnl0WhwI2X8ydNCqw+VEQ/ClKCu3
         d2nGpUSPOTLwWqN1kDFzrB6MhIJ4qUH4LNfzpkfMEEWjQe1Oq8YaKfJqKYw7pJWyy4/O
         itHQ==
X-Forwarded-Encrypted: i=1; AL+hErGg6lrHQe+RlMFBR/Pl2fB8N/AXZYCIdJKqC+7032ygCtCczpKkKrNGmEs3BKXbiM6o8rkUCTMg3wo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VpdQTmR1jMvT6bZLnJ0ynvASgdCnUbWRqd4zYSyY8p89y9euq
	g39IWfdMA+sPMnED4ubEIKFhTy2jdpywRdrN4045HDC5XUOgmV/zugiwkNUP+Ons+t2uo9Jkoxx
	Y25h3SSzuQZM0G7XmrYhG/eWVTrp6FPQDdqqe8AEYQEgBsISKX3lQcNEzkenmrhg=
X-Gm-Gg: AZFdTZcAOHqBIXC3ip9aFL43k62WJogi3qc7NjFMq5nVbXeA6RpIWmPRV8PPtRIGjcC
	XyXxACsdE7GywNQ7sx9sSIPNZkAgPRsev+T51dEJUZy6LcEmmYWOejKV20D8Y+lorBMR/mWF6hs
	i+WzqZ0cdz7myyDX3Xp1CBfs1hWY+O0drTfhe7SlZHsgovSSfCTNysrlGype7z3p3OWIhgIKLcC
	amJfdNoMlcNrdp0Jr4pGolL0HrSFCVWUaXk1wyJDlb+XJAvs979M551etychoPm+LAmj8dfObfy
	NIux/EFm4894AxzZyJHFZB0juoJUarWTWHxhv1YF/0t+Eygg8a+6LdkzzoKE9ufJp1aNCZoAC5d
	/WgrROY2Hf/pvRYSPxriHp3jYdtkXDdZWrk9nwJoYsTVMNideEO1B6uZVLoAene4n/H2cnioAh1
	93HIYSxiHyAzxioWoioTKYa9w73q5NGDrXKcCu2nK0+4X7o7hAz0cXd9w=
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983847637.53.1796843197478;
        Wed, 09 Dec 2026 11:06:37 -0800 (PST)
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983824637.53.1796843196862;
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2016017a12.13.2026.12.09.11.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:36:32 +0530
Message-ID: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX/jB8t00TqOUK
 e0m4nlVm98/VCPXQ16fCLpwsnbKkleLdHyBL98KCqu4uGD7iYEtOggPzkX6+jFcME2EN7ZT1X4A
 olEpFKGY1OnMJCuDt9DjPM6/7KFZ5WA=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19a6be cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: eLbt1jWzEp1PPupfZQPGeiSlhkkgU_xP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXz1m+/gUKFnvC
 d+VVf7V+6ucwdeWwLiNmJudUNr7OBK+dYNUce1b58dfn88dU86syFS7M7wVUk78q89+++7LxyYF
 7EaBXnTJ15iplnEYZMn2r7HfWhV8szoa2qLF3208d0aIondRi3xe7MbYw+rid4EBSx2xqMDdZ8u
 YaY/LxVwgQgM8Lne9WanmZpfK4K3fbtgVRhXY2yjog7KYkhkQjKLsgyAu4Ardw8ZcZU7FjOexQ2
 I0zqSzVVcsaQaNBKMqbQkqBd7ZTIpylETmHDy32AvF/Qw93RRyL7WQoDguUJlRMagtTM/6ZV9ZD
 /cKSWhoYnOwUX2wFXkIQTPNJdhuvCy5Y10mz9cwXNEq93QprLE0S/Ry1hPTr8sYI/MI8cd5hBCB
 yi++7L6DwnK4aKeBCp3mZfmMRoizgGPSeztOaWxLgZtlpXct0UiQ/pX0ydOrbdctWknK1KpQA/w
 KNUq/ltn7Sfhpxb4jPQ==
X-Proofpoint-ORIG-GUID: eLbt1jWzEp1PPupfZQPGeiSlhkkgU_xP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com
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
index 04caf622b3ba..4b2acddc23b1 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8787p-geni-i2c
+              - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

