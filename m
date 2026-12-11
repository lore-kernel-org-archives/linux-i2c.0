Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992607;
	b=Ni+hfKs8x/jJF6QOyqMhxF/67Gw/faYLdB4+6RgByImmC6uoscKBVPY0cLnXJHz4XljE
	 EmF+7SUAuIkX/F74dCoub41XnZk12b556G21mSDJ3470wZNoViHNsKtuYTbJ55IXEGCsN
	 b85rYjxV+VORG154M+FCwoLVt34YkE0SPjy4STMlVferIRB0WkecPpa46j6rRW7NpsGlP
	 KcMdcrpbKMrhkEDJ7kLj6JbBD45aQJMd4gOWjdtYk+ZFm23i00XXx9ek52o2kkno2VfAB
	 THAEQmvP6AFBoBVBpPyl1KzkZj+iPgJlOzj1TD2RLvzgki5k6ciqNUEP7nCp0TLTu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
	b=tnmNeEcY4EIcAgFsyG9g80EGnlDHd6Kko//3vtzJXSxaU7eXxEXpZgx0AyI1I8G8KlqG
	 z2FhDOkwlWAc10GMNi3u8wt/A/Bpymt6GRuUlJRHjLEgbyBJbsu1jcFbQ5eET+sBURaaq
	 wVA8vjyF4p/xrDGtm6SUtInLzm+iqbqH5/JNwuBtwTzz2kV643cHBxMWNnHerXbnDmFnU
	 B0Qf2+T4r/ocLuhDWq+ua0yeOEgIHiq9z1oUDT20pKgnMrHBYlMjdvNVl40jh5GlfQeac
	 vT9gZ4q8e87yS4bA39oMrXrWlICX5wEqv4fnui0w7IIe33iTZPWgAWaGNP60sOOcPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AEF60A3803
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AEF60A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRbG3405957
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbagj8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so13377765ad.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=gqwJsU4rXv3Mz5CqCeWUSGPxT4QdKmAySLw50d0oKet4fj7iqeOsXzoUJJLZ655xvM
         ULQ7qYRl7baTRjVnEKFMUnJNZEE2hCMgGUr1dZ+cC6YyOgn/WoU7S/3gJ3qwtnCUqdb1
         r9LuLDeLxIjwWjvUSbCGffGW5ll/TqLk2y8FvpG32okJb2h9yR7v9ylZKj9ONMmcoO7X
         dXVb1tFR4iCFzfc83dIsphHwZ5JOFtA18tg64HJl/2a4ZiZtn+0pyiLFLy5eP6GFJVk8
         TUS4zYbpyPlzOxZckH2bcpd7g1MIvoOzEnV7LITB8Zd8L4m6xvfI5hzWXSVC5bIT4PTl
         2U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=aoykXoTVcA+IMd1/mC4dCecNKskB1ECHmyY3uHDfmPlTgN6Ds9wO3KmU0DeFbQbnok
         ZGQJsjq7rLfl0xnWUTGT61VX9aFx6tYWQeQvXw+57v3XfKaaEc2lIK1nwpN+ryQcdQuz
         nMGD6Q1r8RddNJBX8zFQ1H2DfBYxFYgSLLJcbnfABL1j7R324HmJrnsGxq553Zzd2rly
         ZS2M0gWEwtv+6IThr0z1AdAPnRpbHCUlWUfwg6uHvLpCwjvkiXI9P2Txjv5xEvxLyfml
         Ms+e+ob3wLbF5GfJIbuMlGb6Ut4/bHzzEpYk7CzdLEwjedPIA38pv6UkfibP0gD093eJ
         b7NQ==
X-Forwarded-Encrypted: i=1; AL+hErEVkN5J4MjZYZOiV+T4bPtnxtAkuZ9kDLnggtIYb6ZmnIcwEm4CSJTbVBJbbNWWxE+1I1x0xfsPSw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxKn85wOZHXD0NLCAqDCi1AxJRB0T3pAMJF1nhRVPpOS6b2dS0
	MBJ8cJx2l3w5RNyV2svzTXcpJuEZXA772h2UeDRNWGDE5YkskMmWIDk0INKV8uHZY1pcJk1ybmN
	c0UcsKuNIFhRWMAZD33oFc05LXAzIyyhoEW2ctcXfT85lKV0QixHF3XSQJjg8jn8=
X-Gm-Gg: AZFdTZeSIPFz3pl07C80McZnlBSso2iznRKPhWOgmSWR109ku87dcbjJJWw0AeVuEqm
	oaFWWcbX/zrZ3TtRhmc5LryzcmxZjHxK8FE3u3iLyzzPZz/x2QaQbhsuNIRI+n8dRKaQ4wGLpbV
	WQBG6u/xjouX5b2VkMpaY9+xnzWnZKQBbyWLfgKy8TJJC7lfGjfNHSl4dscWL58EHk6Gw7KjoNN
	qcXBOoqj7OC0nfag2KEQ77QK5o3Mkp1vwYYmvZDFmf5s1nIaHw3a0lBvb0kn3mDk1Uy0oZ36ULJ
	40wi623VWmpZWljTX76PpnGZJAIx/BnxbLYZ9eT3j2Fb8V1U50E1+XKfpjNMdvIio0y5nW1g/dQ
	3NRPEAJI5H6VNenIRa2FWViB2DalTVawSePXuGij2+cD7Gs5Mq1M4AGSqq4LYqV1s9tO6OKkfNQ
	4r79E9
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959735ad.7.1796992605174;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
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
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: s256iy2q7aKHGjtW4_E6J-s0F8RT74ha
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXx+De0wzh8FD1
 SL9vxpeuAaCIjlGObKcyTN7e/SfB0DdHQErQ3X19yFHA9/Y/Sv8GVNhOlAnCVTXs1cED+VEIwnt
 vsKG3hsw4f7oxTPi03eYCvopvZ1t2VjK4MJEASpTYoDPGCm+uXAi1o+ypidSJWHzFxcr6rAewf3
 hbYh5r78sdL4bX06qjGR8c6rm2cw2czfQ8sFp9vpr6/atwf3RmgZ/UPIJqnsWHMMK58oHJ7JhD2
 IC3IRYUv9Jf46QocvH3nNA+lGRBwyUpbrQP7V0YQnYe37COtdjMyH1CEeggc0yXntnKkUxrMFBF
 mrQMSZC38HBdlay+jFq0hn6Vs4GH6wDtYyl3x2ah8fC9wNdyiAfdQrs9CXObHcXS/gjXHavaZ3K
 c2miywhQj5Ql/FbJCUV8cE7jKngKZaPv/Q0MCtq49RdfgigrL8mRZn+u+M60+/THLSpcvfJNIKZ
 h0Ko7fyw3n5nQXmSt1A==
X-Proofpoint-GUID: s256iy2q7aKHGjtW4_E6J-s0F8RT74ha
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5NMEHZ02mG2r
 DxCiDh6jLMDtkPOxTvNIVeFSaemG+u7qLXmEMGMo/nfDafVODbOQvpZqEl2E562fIwV05EQNM8A
 ZXAJDQn5NBetoYl+91fUF2UL3hwHfnE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1

