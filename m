Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992600;
	b=g8XvkEQrl7RXARH244jqrsv3mVKsMH7zKWTSnqMtiZMCZkDodTrFdANgdKvVR591dZC0
	 NLfJ3mHAYRH1EFT/2aCs3pmSK9I7KAVTpIsCjzDmLCpb0TfdeuY8506NTGrQuowx1uXa5
	 LcGCoNhauU+4f30ZDMIZNssrN68Sh+qTxbLgJ7VMkNft3RTyiPYQDczMCQeltKKWgnn48
	 EMfrzpFkpSdSYV4Y7ZctLRWzvr9kudX61TrhiuLdCoiOLncM+BJHO0tvH9vA9IoTbbH+z
	 2xXmi8b6QinL3w0B/zzaQ2YQJFkiyyhCpOI1c5g6IKEIrnq8KaA2GILYiHlBIXJF9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
	b=JQ2rSRRjM9k8Ybz5UF0iJBfP/IPdUNs1TVI4djXk9kN5LLZyHWAG5FAf9CLXGFlEfuXp
	 GEOR42mEJGSvdC/7892N4SNMFwMdTcnc9KPnA5Th9kzTfAwf3+zoNvuxfMuJLZZXShmqr
	 33jBnWIVuFyZWbmYtZTG4t9KnJfIdMEsqr5X1TdlQ1rTR/Kv//+ayFc4gwnXqVcDlQjZ2
	 Pe8pHBFGZlijbnOln2bfslfovu+5wF1O6nMmMlPCBQ73eKAeFFUvTO1gb7dlpSb5NkCOo
	 VWhphbFezeSgxr24dp14HxGs70Z5BfvFGNjoLnJDAlV0IZGmu3/C38p2zAlmBYDAbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2SHZlfM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT7ABGCB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A82A60A3812
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A82A60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2SHZlfM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT7ABGCB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRRL3882603
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=; b=m2SHZlfM9aFwIL1v
	9qUaTXfDu1VhY7wWLps3NCZDk3DlFPoZ6aXnWQa0HPMe+pb499Dl5nGJdZ9o63f0
	o2aCZHkjxiuQSWDc8Q7uGb0TJsUzaxa91uueoy1C4c2P6tAV8o4vtYsF2pEppsPz
	HQLdXU2Ubwf2XHbqOQLmP+oNqTfVs3b2s+kLmuZWFZIz5qv1H1z+byxXdpB/Txk8
	Izo375AWsTmI1nfgdWAhmIXPOenwuCHHKaJUxLo26kcSXmuuKAno37iPChnW/TFC
	inKerKQ4CE6/N3jm2T7Ib+R9j1Tm7P0LVPk5zsa1T68vKrVw/wDZDDQm7bQmJjN8
	R8WJCw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1a39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so5584695ad.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 04:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992599; x=1797597399; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=bT7ABGCBaDblznuzwObG4FRqSHbkkHc+72EUV86wvO5SA6q2U8QM1RmRt+UpZ79qI9
         rj7Zs2HcwejQUCRrZyun+aJJQx7BXT4zT4U0Nbi4Q9aXm3FpP6vzt0pMFcUlvIDXmZ13
         TdoT2Q0sYET6ZZCw6y0ti0MGE1hgGWnD/n1n6CpO3Oe7QOv56e/ftH+7R8TwhA120BNM
         lZdvN9YmMBqJXkTPDXlq+f62lY+4KRnaREUdxysIMq+dBKzPkTsr9r3+OPtsRV7ErwiO
         mqVJKQk6I1R1hhk57Ey+ZaXYWBQ9Aa2y5z+v8l5xA4/3kdONFl/k6Lljyaw/nNadhVZQ
         VGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992599; x=1797597399;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=HDD9KCG8RbgFKx0suLTi1kJbnc+xEamYsb+MQjudJURae12emzCOau/VGc8oUdnRlq
         BwLJyDIgDkxbOy3GzOq0616BF/bNp5hd7Nbg8onBwzMQV5jfKPi3Et+/2mkUSaXD5Vfi
         5XTqWo7LOHYbrMSU/L3sjagQRcnp93suEjjaXuxFeDjvnJ/ChhZ/QkmZxC4Cna/N9N2G
         bBC14wwfbKdkolOmO1rxg9Wf+p/arSCvqo7zYb9LtXwBojKakbejZO2n+V5BoXUKiiV3
         5jwxmRop/kf3yp18p2+GkoQ6LAxzluwZY3qFfBlhdf622gm3C8/zzcf9BrGZWI9Ajo+4
         GavA==
X-Forwarded-Encrypted: i=1; AL+hErHXXYm0td6/VV3Mos3aTWzi4zrmgoM0NkFStjqTc0hOeSjYetTpc5c6KWNCHCV0+ua9O8m1GvEBwhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7+hq00ouhamFvdE48ilhCil3JjzIzjtdn3bbEB3jMUI9fbiyZ
	7GSHfzKo40GytMwKj75OpkrqecyNUln2aoXuGiN3khnuiH2yXrD8OYg6X0P1vjxo72mIUo6Xpld
	eaSxa+HUPKM/pKrLrT8b+2I0H1iWgXHWOJ8C4F+GMs59Vu4axvvjzJlHVI1R4PXQ=
X-Gm-Gg: AZFdTZdjviBUDyZ3K0Q/8vI2Uvy2/XZ6c0raDoWP9ppWS/eBbaFUNfwV/ebKXFb2Cte
	/6Zavr9TbFTpxWP5mGKy6NthTTv768Rs3vFuxW5QI2dZdTrZ8Ug3mr2DNZV+CfYqIa8A3Ojj0j8
	cEMtNZpfg2y8sgKsTMO0xXogrnoiLs3RTz3X6mNx2NDjtFiCYQ08Uni64gJVSUXv6xBLhscziwl
	xYqK0GtIGYxgADECeguQyJ93A1K28RnikYO3eUsZaG7vN26YepOJ4iyCctP+HlJD5OO1Snw+AEO
	KNQzLaODRIpXQsMEgc+0CzYN1aUKuKBBXrxn8ajjtqM2Kub48zAFhxBFh80LnSZwsvF/psXSZIY
	yIzVjGQmVSZvNBN16nVjDxRGZeS09rjbyPDF4FUABFAjRpbxXm6Qtwz8JSNM80Ch++DA24vSG2b
	POiHRo
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26664275ad.9.1796992599078;
        Fri, 11 Dec 2026 04:36:39 -0800 (PST)
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26663855ad.9.1796992598516;
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:21 +0530
Subject: [PATCH v7 1/3] dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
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
Message-Id: <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1476;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zAbaGTgyayg8/ket9Mdu4R9UyQu+YJ4Esm0QwWxMFm0=;
 b=KsFQUnAms7+qib8Oiwly2hgnTxTmpehHY6+S1RAD6T+llr6GBT8dtToVoZZuAXqTg1whEaiyX
 v0RlYs2tXr+DlixReZya5RlbjaqhMoT4N4191+TKjwXO1zHGWzlpkHR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: 2NnpgdI-GZZuThgEpONg-Tc0m_F8WIyA
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bee57 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=LDBv8-xUAAAA:8 a=AartCDbB9JJyHY4DVtoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX+y8nc7ZpHC/T
 JY98l02ZDcYMhIyTFOEfRgdwZvvAXZ3W3OsJOq0/RU6cAdraUL6Yx0xC1BtmYc5qV/mIeivjK5d
 7uwPlTqVmhdAlWbYnYiaME0RTJG5ywUlGGwr6D13U7qKekecBkAJqVxVrb5lt5Ro5Y1BqpcE7cl
 4w+4o5Ht20ovc67Ybkq/TqK1LLCYnFCw+9HsNbCt3yR32pRncgc/rUga5oc8+AHpF62dJoZ3An7
 McYIRU259l0ckR6eLxohMbNeKDeg/bJq2lhjHuzaXLJxcn8F8rk1z82ZijXpgIEzme6FH4wGoGK
 he9lL7kPaTzYFCWI/QxMq7tqSLXaneN4Jn8uTA0cJQO6kRGpxTlM3pKumUoO6rHlKruHRHQLLZi
 XM42MkH6/0A7YYBEHPiIv/7A8FE5sFm9cbVuY9+6A3CRNPqjSvh21WtrRNVJRNw8wYjq/015gGu
 VCtB2b1fB0z7gCbBoyA==
X-Proofpoint-ORIG-GUID: 2NnpgdI-GZZuThgEpONg-Tc0m_F8WIyA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5yA5bSTuZMNE
 K6gmRPIuiQRZX7XbZSE8lIAe25aC+/8aqUxH/JM2c9/Rj78x5mAZwPQyAcIkzpG+SjALyXcg9tM
 Elk9dw2YoXtsjHm07nXEVswZDzQV28M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Document the Camera Control Interface (CCI) compatible for the Qualcomm
Hawi platform. Like other recent platforms it requires two clocks, so
add it to the corresponding clocks constraint as well.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index f43623895dfa420a0ada0622e3011c4a60770962..41ae3829b569d5d253e20839df80967c16e60e72 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -27,6 +27,7 @@ properties:
       - items:
           - enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
               - qcom,qcm2290-cci
@@ -138,6 +139,7 @@ allOf:
           contains:
             enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci
               - qcom,qcs8300-cci

-- 
2.34.1

