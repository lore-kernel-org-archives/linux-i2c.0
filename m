Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205644;
	b=zORS94wY+1nVRorGA0aH4cm0arU/W4NtNYcEfGbfibU/QUNjTTFfCHof6uC/iD7QuQBq
	 Fqs3iwMRuXb3dd1xG8k9ns8lJOegt0J016i8AQ/OBUJQMG08/SOsCzZBqJnilhPqcaVk4
	 9Qe9zj5huK5XuD8r+u/mu7zNuknlplaw6KbUCwQPQr8YiSnahCjU3lyAFE5MGQj8t1nov
	 qw7N+lujsCbe+8lnZfgOZ+FTU655FBsaVstQoMvroZLvcK/F8knXQCRNtUOcDWeB//KIC
	 2ozZZofeUM7NylMJg/DDBVMEl3mQH74a3RwjFtA5SOhDXHeD7j4ctpde6ZAChVGWk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
	b=S20nWtxFLiC1m6/HgLvsQZGsjbP93MC6LLMpR6KMvZpYOmAqPyFsfub8J2MLWL6hewbx
	 t2TNSIZktknzsbyQh4JYW+WUEi+dvi7CH0JDp/nCnzdujT7qOfIIJHD0NO2gLDTpHPr+K
	 D0O71QBLSE+XLq+OPSIUzb6+U0QfXl/oS3uHImKEk3A4iWHJatxxXGFMl5prceWyu+F1k
	 f157bp2fIhqWDFMVSSsplvj/Ni0QONY5P68gHQ8WuKqDIXDMn83HzZWmDsGb5Pky+7cI8
	 3wm/5KqLXqG5M0wNi0HxUawvjIDxHTSRyFQoKqZNr8Oo/Pp9kCPUuqPpeeyeBCMQ/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRTVx7Fn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A131606A323
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A131606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRTVx7Fn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBsG3684840
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=mHeHR7js54H38UR6
	VjaraH5WOlIraeiths3MO5EgnUNyc5Pp7g7n35dwRDRBTnBbUC9Zct9u9DBMBm+h
	isi4MIWp182650kAi27ylJUQ+b9Q8lrR76dCdDOnsw6XGL9vsLN+dX3HBdlMwYLf
	GaQNl9pVnvTQmKniYw9brVOJcdeM9RP2agDb5LbTijF+x5V2bqb6DmyGav/8IOt4
	u4pUb/sIQgvpiYrM3wiAC3evoW5Sx3hlWrSSVSeK/2a2BgX5fOeqox0uHac9hTOR
	fOGgBTQ/dtZP/xPIYPkqLbEhnDbLDkQwpUWrzs2fQT2OBX0YQ800tWicvaHO+Kdp
	C8vdUw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b07d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:00:43 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91b937ecbb4so46758896d6.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205642; x=1796810442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=fRTVx7FnzXJhBiNJMQcmvKSzRCeqQCVy5cFCi5YM1O8QYdBPUNQOLudz0x4MaotG5l
         guiD8lHs6I3DWyYIhWiClvqo1ihDudipcimm49RKFMtkNTJvm4DGEsCHPjtCZlixIYGk
         4XFq72/5VQYs7cqOnO/K5TUfqsLRwzq1e/cXS9r5JctR2Xudl5yefND34E/nJf5uP8sR
         +jXl0KnUI7G0mwMHEFiVcVf3l+ukTNoi0HIr5YnLMd+TH8DfSbr8/joK0oFt2VD9FiGP
         41s9kEosvheBEH40A3/R6k5/4klIVTGLojyncPuHV2XkSgWojXp/LVTRbjbZ0dQ9tKpZ
         W2Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205642; x=1796810442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=xQz6Lp0hauDNi7HxKfD/QnyATnR7H7aaINT2pLpA3ra0vEn3J6KssRT1512PnMuMR9
         AShkV+p8bFczXjXI2ZOMbk2epUOFl0xFLHCgx1SUKvzBTiWH2Afv/CsEIE5T+e18nc5A
         3PAJgZC1H0QtbXwreKivUIIGUVHd2okDMI/1SIDikkuRGATjIZSIrwAok3TUC5ADcV20
         mpU6PgkeVSbnsBqvtEXRTo0XEKUZDkjQiPHcC3fRRxwXJXeLX84gSJ5CN4jnHpllhRpn
         Lzh3YQKuN4xn1ql/wa/nA2J946ZTt6EcH4gklNEp52QkRxDn2PKcc5yPjBNPMn6DNqVK
         jfwg==
X-Forwarded-Encrypted: i=1; AL+hErGa1psobV55IunUfPtomHLXihhI4U4ZtVDVR9T/eJIfSHVKRQVFmXKSUHTwseNm/EZcwz7UyWFjAYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z81QwcXtbTlRvbvpTSQCuh+6z2lGoTqEAGlGepZ10/P7vSysLrI
	tkZsjnAZZFqjKoDyXPS3ZoqYrjn1XPyWEQNM2p2LO30mlj0vkC4F5+7lnw9N6+GCKzOrLy+HGnO
	RYJwPAkq3KXvDtKpSSpqtXSYpDgoqO8EWIWNpezgDqPPTejvpOgSgW/GL7sa6tLZ2hPoJr2of6Q
	==
X-Gm-Gg: AZFdTZd2tIB89U/BF/2CFV6LGmXchZVRIEd92PJn0e8ALDtTrSqQn0+LSgvPxI4Kwf0
	vu2MH+DXsDiWLarPBSVX53NpkoQ3v7EhCdV34hhkbf6qtE1fk2dob2nSLUuKLFo3ABYkv/UW4qs
	l395WCEvposbFgA3Byo4HZKoHeKB6BKoIfWfxC6fDOhi9CzVIhZt4bI7Iar8A7p7Q6ZCElxpAhz
	yDpPlPmfWSHDmeaXRxaIWtbfnpFH3bcmGVd4/XE+xF0GLM7eXw0R26DOqrOSKJU7IhacySazDon
	HUV4pn/sYlpDxfbM6AEqpsSCJdJmdWbjVBz4SM0+mCMPtmKT3Xd/XgAjFIbNZav49z1Gl4bUDd8
	+i9Dn83uRoulS9EXwmDrrOpjHlwycFDi+SSwleTZbpOBOU31pfK9eo/SPVZfK6eMgxWzzymIKUp
	XtO2w0TOC0Ib6pQau9GREkxMBNGDU=
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743186626d6.0.1796205642319;
        Wed, 02 Dec 2026 02:00:42 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743185876d6.0.1796205641814;
        Wed, 02 Dec 2026 02:00:41 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:37 +0800
Subject: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1142;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9ZRxqhSXodt/kYFnZ7WCBluoxn8Krq0lCrdQ8xANof0=;
 b=fUSanZAYmlaQEKYhhQZpGeA3F6mnDhCXJv0IVMOiTJarZPsWPQCqhk1Mqr5CLAtEFs1TxCnm6
 prKWm/lKNZMCd+xf8n2zzDj0Z899Fyn87reAiIyOdaEhHiiDkRHthL6
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: 9uiXEbGdKW2WNHJKUNYWixVTBxVwY6aQ
X-Proofpoint-ORIG-GUID: 9uiXEbGdKW2WNHJKUNYWixVTBxVwY6aQ
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec4b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=phzA4CzYhpZqrDFsW3YA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX85MkNipOuU7h
 r4rjX+g05O8uz5CRu1CiLPM2IKJrug7IXOfdJZu5yI1k9LjsWAWtyOP+JOsqX5ZL14yXkkeVwqe
 6xDwZd5B2nb4eWu/ZUh3totmG9BC5/5jCXgr9ANFa18MF9caoJaKhDbe83h4alRWJS8DwmGqUml
 xKknw92W7a8KADXMlSmlXuc7EChPDnKo9nCPO+AKqtH28vdMocoH7pfICDLAOvEDRqtPqjO75wz
 MKLGBuAKahdJJE216+M5QicyNaxj3byjTbuDB90rmQlAMEunCoUXecWLzj6mrquflfc9KylGZhw
 URY46pLhi52Uc/frjjQ/ZRP9IotJctra6bt4xnz1zkV/Ffp17SAyV1nmMOPYcyzg/VgcCsr5ti1
 eO8DSP6yFhbEyWlM+j+WXSxZqB/a/5AfQEDaT9FHXuWjmDa5YY+wuk9qrtEmfa10HiSghya3hSh
 OB9ooVJWO+VspqoskHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwkMAXSEpv1ty
 n9lbz67doud9zjBahbYBOW7E1mPmLJt35to3Agm47tcKcUf+xmZ6KlZIS74tMX4upam5Srp8nk4
 2c+gHh03O/jl/HdtTeoBJDfI2dsx154=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
to "qcom,msm8996-cci".

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0ec1ef6b34859709d10a2a36fe36f5..f16298d94177f906790c18831bfbcc5557a5accf 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -26,6 +26,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
@@ -136,6 +137,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci

-- 
2.34.1

