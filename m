Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205619;
	b=RSqp7sNFeLFypAPRlDMg/jSz62hGkOqXYf9ieps399+ZqBtm9l7P/YzAu55TJaH1EdPQ
	 5E3hXrQc4dnTRrpntvT2CojWIywh1ml8Yw7GjK2HvBIMq65rmIWpRh2OPyRdi2YZ6lA4d
	 oZI3hGKz1dmjj7AUe35/yy/a4bP70AX6HyUUfBL5kZ4vws+wIF2eY6BqRpmPWe4pM85IA
	 nyVZc0qmLU7FkSqRU2zM6LXntncu/xaMeFHKX6cpY9jSEcqT57inF4aEptGbUX6c4aHMk
	 UF+F6FT1e+v3J9A34Qyk7oPQcyJrO1MirwQ6vGeaeOonaN1SK+gtodhiV+l+AqQIvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
	b=wLl1GjCREnnokP5LQk1/OKmxfQkZSHvhLeFE5kLv4JPmnND9QeS2zMq1n3vW4D6lxBWO
	 3KY3MxsWar7i8FDwjrfHuubP5ml4EHySLSbk/OJBBXRIjPtvjoT1ucRWuRs++7e1TANB8
	 mG7Bz2ivBVeI+5iEzG2pdiuyK1zGrbXq7pN6z6ZK/VxHEulPp+FmS9ELd0ieEmJT4aRrq
	 WVVoXbpLAsKYbHMM7gMOQ371zjKMlQesRitWwhbcLVIfKRE4ODzqbDHA9kvg/JSSRDNeb
	 kXKuvSaK+uykHuytE9Cng2DYhXuWqUW5bR6/nBepAAqAxM1G1eGgF9pDX2ZaQBY2c9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MJ6yqI/l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0661606A325
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0661606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ6yqI/l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3ej3576175
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=; b=jrGCyn7gva0KmTEu
	TmSe18jsP4GrdvVBwrOV5c8NwvIuHVv0q4UgvARg/i6mNNgsKOcJ7vO2mP1nsYGy
	MEwKkZD0tukQOizD70WOIKC5Dz+mAPhZwhAD9ePOe1+eiidQsp9rZTqwq4UyWCQp
	mbWBcKoaNF8V52EccPGW3qCzNUc2cM7VT6ANodj3sE2YXpt0ex4pDQIPIIbl8cXo
	OE5QEPV1TZScGDQMsqr5Y9KxRyfwYJ4iOz+XJX/B79FEyJjDSPK9wwXAiNHtTXyZ
	HlS7tDsLnGdH98U7ljHvh37ei/2hYc/da2p6mfgGmMZ+ceWAo+gF5/3cPYG2dFJv
	NXnGeg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3axy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:00:17 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-920fb8b9859so196829816d6.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205617; x=1796810417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=MJ6yqI/lcq1VfatfiGNqlKhVKZSloW+m5cmeeS2uQTvwseEt/MtUr+SgUfXVU7BdCf
         AL8sF+/ET+zi7Go8t+95/UUqKXEdQyhKsF+CMS+/AzKDA1kE0TZ7rYysEgGNRvtzWCMx
         8Nj1dhfItG69wwyQsDPcYwV4PFj524JOzlqtaTBuVS/RYl+BbRpQPy2UXQa2CcJXq3St
         OffKKcx2AUZia53e6Q5l8pXzMlbemGZKIEMWcqNxH5iH/3odT7gJOLFIrCZMxu8ol+AI
         1SIIuM24J7ANQpkkxYdMxNf7lH1Uy0XGlp9djUCN+WiNBilIAJRRG1/m4aK4gkfQ3s2E
         ONiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=CckBgsfjgtKBrq+hqbuK6aMffOWDaJWxXKZSsHUVcLfm+MRsW/ZQ7ps67nBACGR0MA
         8rU4UQti6rnTzHQ5e0KRqWnBfVOlbK05Zg8VnQaHhZdBAAgtMCdPuBvcPJoVwTjVHTt6
         HmDnw7Ye/ToEEQeFFbyNMByHpw6AbaNgsZmQtTpsTLxTBW+0AUEfaiOev7Xz3kcIwk2U
         M5b+vdiGxi+rYjxGrP+jMmmga9tXSF/vCloGyB5UCY2m+od4+0O3szCv/gd9aFIkVMKl
         +lWOYndIZjTr1No2CjSsXwpqcEKa6rOihf6PTzOK8VT6t2BeiIChfPiBDzet12AWGgPX
         GOjA==
X-Forwarded-Encrypted: i=1; AL+hErGwvJDSsCcpBJffUSXi4upTDqUKOhb8/Vd0ZugjfLqVAFcgFpOxZul62OaVYpBDszg1dFzNJlZGFEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z0BQe6z8zpvF5CMovhAAcj945J2yFapQRorTDTv1AOnA0vfLv
	FyELZpI+Zj2q3MsFGsoAhUcq/9KYLBxHZR8UM7R+ptowiJiETVRkoqlQvDTgxSoYiiQIuvtMnI4
	vI18zzTWZKDgVZgptukRT8QxAO3niMgFCTmoxOszxpt4endjDB3nWOQKyH/mXtKYmT5Rs6wC5Kg
	==
X-Gm-Gg: AZFdTZdLaXLFREEfn5rtRskd0NfyHRLssrWwp8J95tQ1IAAE3Mo/FwmnI4KO2cEsflf
	Utf6kGpK22maQvCdEmOHHdkNaH1WjpfTtpzOOPTl1gjoZfkxVJ+kgBNYvdiP5G42489YAoe2aGH
	bOVlEG2FGgjKsM+BPDNb9dZbJ3ObFSOuycZAoELrw41xk6+u5R708TgnXOgBS3I6f1HPr9Hu8m4
	HxhrRegxBMKJLjs2hdiauhQH88pjOYVZWlyaW57657WI52LmKou+hz6f+IZaQjoCf+BF6+NydcM
	zYPEo1znYZ+ls40EOYMNd7a/DSL4YnkAQNgTSZP132sIZWqh1D97JqRdyrmX2MXh+W7HKlCA/XJ
	VGePFGwn7p1eFdrhyHxr2XVq7/a1HMMvGyxZ739HUHwQsxYzaQ5MIwwPdudftUx860nkddKIsxN
	B8K1gio0e1/pHek3lo9xLJp52zoBx7NyG7rwa6pmxgvw==
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750027956d6.50.1796205616745;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750026816d6.50.1796205616132;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:15 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:34 +0800
Subject: [PATCH v8 02/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 Eliza CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-2-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1652;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=SpyN4bB/niwBFGAqhdOlRIa1Ze6fqvGRKP0ZRLx2ZUo=;
 b=qOK/ouMXIaZXKoCg1pOYdihG2//Xz+FsbJoa1oVM9lE4GbYg3vjUeANaOEG9N89WCaAkqZ8WZ
 Rd+cWcrYBFRBoUIut3h8mrFBAjClessMxMay217Xu8pTqDc/G2exs3E
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fec31 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EkbDzaazYXS0S9PKDw0A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: E_lpBER3E8eY_yRXHFjspgPlk4mj9MpO
X-Proofpoint-ORIG-GUID: E_lpBER3E8eY_yRXHFjspgPlk4mj9MpO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+YyjcDEmXuQQ
 cbI2zP+8pZYLl0wOb0NHmwoyFFNgNDTqxwCVvARga1B2rRrrHmFqNOt8E8ifgqylpehK63yWGos
 67n462NcZk9v4hSK6eUC6VNAfchqt64=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzio0OizTjpKb
 OC4urtfCm971wFVzhdmPvtBXAHpINhYioNaaJOkJUR3Z7XOuqFRaDxTo865rxHl2I9os+COo4x4
 2YIgYQlC8hwfQqGiTSQpMmx85DzH1MdUchGj8JXo4fLB/7iopdvtURtywj9bU9RQB1ueRfXRVr0
 PrVyOG8FKOV6Za1c2idjldo4J7wYmVaamo44f6bmo9ZkHRke3WKYew+X7clzc3NkflCuKZ8U79Q
 YsUozG3C+L3PHKtOI2SpxBxv7FaoX2eTjf3bukV+jQEICzVEiWJLzY4ZPOmN0Eh6F0ftKtSy+bQ
 Jxbg/D0+q3jhpOEJ91yixNe0h9pgRiAS56+ii5D9YIUFh7HSMc6Cc4SPeHqk5nlX9baKlX3MwR1
 RGItsQquGygEb0f0TvLpv1RajqvvUbMcIT7Yi7Er8iB2D6jeULVUOdjwhY3+csO1BSHADY6lpqz
 HgTq92vj3UN7XHNJkdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add "qcom,eliza-csi2-phy" falling back to "qcom,x1e80100-csi2-phy", as
Eliza integrates the same CSI2 PHY IP.

Eliza has no MMCX and MXC rails: CX feeds the existing "mmcx" input and
MX the "mx" input, so only the power-domain descriptions need updating.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index d410b8fb9a13ca26ddb99ffd22ffe08e0288140b..42718bdc58baf9558a327d2cd72aa16adec56e5a 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -26,6 +26,7 @@ properties:
           - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
+              - qcom,eliza-csi2-phy
               - qcom,glymur-csi2-phy
               - qcom,sm8450-csi2-phy
           - const: qcom,x1e80100-csi2-phy
@@ -53,8 +54,8 @@ properties:
   power-domains:
     items:
       - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
-      - description: MMCX voltage rail
-      - description: MXC or MXA voltage rail
+      - description: MMCX or CX voltage rail
+      - description: MXC, MXA or MX voltage rail
 
   power-domain-names:
     items:

-- 
2.34.1

