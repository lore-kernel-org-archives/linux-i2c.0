Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594328;
	b=261Gz7qP9QDXiNbtpemJ7UYEROaOTqEB5uqRnJCbXak6UacQu3uwa19rIwXMeODfgzXx
	 ZV5o2Eh1+3Oi2Y8924PDoY/SR4N6WE3eUC9EqGzrOOwOP9l31aszkqzzlLmS0vZAF8Gpa
	 V6yNuHHLZuT4+7w13oukUmhFip0xDme+bSPCZ5lzq017aXh32+DIDYfw4R7Bhjp+o06GM
	 eCuJnYLxm89y59p0Kr31WzHT69QS6bFMDz2j0wh+e5vcBGxslHSCJitQrnqXvX2H9DQpI
	 b1FyCawjpiaAkG79XGObD+YDiS3SLM/Atysr9uOScHP4xeaMZogDn68XCo0yQcH6QjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
	b=kT426uNuPrgYybk1idkiR8dKGmYELK/O/AMBzqOAjwJkQsFRZsJcxKHOv42byvOZ8tfV
	 Vr2ehjolACLvYAVxl6mBB7PGmB172nDxuPOyM/kVuiUyl8BEfXZE3K+1x8aJl1DJNoyyb
	 QjGJ3YVboMnmQAPMkAZasBIiMq/BzroJ8XyUi0uymKjEf9wMmhS8yDfnzVw+x1rNAdMWz
	 wSNLPFC7fy/jFfCtF4JqX2LFE4Us/X46t8fnaV1PDfiSUGxjQlinbLFdxB9xIUNkPPmut
	 QVE3yWSc8q53YraU61HfdHRtRv0vDSUCd2QP+OhfGy3j6gQK/5h6pa0xKOAj3qsRG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CFD606A333
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfemf471343
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9rew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4301781cf.3
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594326; x=1798199126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=VsMwYKIeRc99ln5e5glgZav1djpdoqsNOSIb88kgGOXLzJfxGOTLrR8OHExOJgduDw
         tDj73QYdSInAXDpejM9iwLjsovVCXd7u23Lb9m6GIEawGKFkSTTvImLwNgO2tBMz8fux
         dKe4JKwZkOS2WLVdPWe5wutF4ly79ZnxDHdY3TiLh89wh3gNemSLroGQ9auVp54tTwTc
         mPHytqdNOVmNmvlbY6xtcjc6gQXfwBqhR9f4IWEJq3fteWykaV4Eky+/y/g935WB31Qf
         afRdry0W6M6kp1//g/IsEA5kT2qUmiQWRl0F7P21994hLKLQ4ihcIzYsRv93qQC23/BB
         /Hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594326; x=1798199126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=y2Q9AzXVRtkN0YgVsd6vJ5XgTakuSXb06uY0Ac2w89rLpQRrT187n/m8tcixe44o9K
         kPqwO1LisCoDsvjxDaBdS1xTgvLgchP0tPghU+6MtWyGGLvlHp/lb0Oq0bVBUqfGy9qd
         fcuudjTSMDoUugJJPegYBZnVIbfDyaHssxVbqksmYrTTtzPEQC2w1+r2/TDd6w0UI1Xn
         6PSS872v/KdAvbVMGvThY0DppV513msY2o9mV2v48oKBAu997OLAF4IpH/moJVgoakDv
         bKmxBpMT/cOXLzVkewcZahgIzQO/5sugyxkzaCXslvKO8H/efqUoMubVgxr0E9crQPkZ
         hpbw==
X-Forwarded-Encrypted: i=1; AL+hErEunT6Qnwe0KQXpzhm7UUiEIPGP2efqvexmO144+3i4JXL8fMYktgyh+r1aNpEH7aaJWfzqKeQeeWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1OKI6FSdvTFCAbXsaXl+kqJ/wCYcAJ3SJ8MZ62iPhCMcQfrdK
	lW4GkZ4ZRImhhe/ZkoaSU2NIYY2QJKGUA7FoSfNMDwmkdwCL/BYZKXPVKdDyO9UDvb4s3BVqg8g
	73GpO2S7RTYy7eSQq/T29DkZNuwLYVnMtEmhUjooX0vuCxj0yWdicNN3n0+OrA0A=
X-Gm-Gg: AZFdTZeJsUxg89lKy+VRpFAvTf1bL1e2sMiHCo7NFk9TGByhu8I8oQZzpL5NmH4Dl3c
	tFuW2l8CzcVFs5s8BXTt8893IrMZvL5XaJ9IBu40LeR3puCXBfJ+vNUMEo+1CmDwmaRUXsl3rkH
	oLmYlJ8U5fQaX2gelqtd+djrap6BS5UsUIXh55bFsp3JVboiXkaiSHN6rFuJNkUnsZ9pze9R4yc
	rNk3MUpsm6ut8SDHTQrowJUjOIkXg962Gcas9e1Djwk7flmL0KVqcFx0Ttba8EtG0qw/IOZAXyu
	/R1UxFAGD3hJivmla5Ga2ZL9VCq/NWqkmBcrIWmALOiSkd8l+tm7b9WI6LXvQcG/ep0//KPXSOs
	IrB3g0lTD9jtE2yLw9/gPeO2ZMMdTIRA6FHhE4E3wMulcQ+Mk1pKG3+jTdlsdWjMiKjyTcZkPgF
	zj3aeKEg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390471cf.3.1797594326026;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX7vF+HXhS8Ugt
 3uUf6w0czgGZjhGEnNAC350E3tGk1rS1QHThrxHOIjkfnCZF/KY3cWVKqVdZHfpVLV/NyNMnTit
 es4xhCqxDrVGzhk0FHV7R86EV/4RePc=
X-Proofpoint-GUID: HHeoALq7H_sAPOYMaWyhXxJ8VEDyEx9W
X-Proofpoint-ORIG-GUID: HHeoALq7H_sAPOYMaWyhXxJ8VEDyEx9W
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8ernJLvZe7sc
 NHtUL09g7sTIeR1yZHsTJki2CWqxEyYY3Ha6QSKx+yrhnnjKF1Ed6XjNGBEVi0dfU9kXlcovVKk
 dEvgIeUZgdJcz9pAVVvUJLkd/WH7qtc640oOiu7TzJkix3JQ8h1IeHWekpZDjelZWMWled8IuwG
 lUFjp5j3zzdD5Q7llxnMQUPEpW+LJXkbadTyrZdYbuJNa2UwHf42Hn8gA1zdZ0ADrocWQfCscdG
 QT+lWW9Ikf1+WXBxO67+wblcOkCc0iZXi4uN5uajTBgJBx88o7q1n5gmx7ls0JzNCtshaEBIq5i
 UsDAmLf/tLsGNd5E3tBByuhH3V7mWH9AnpTMk5NT8p2gPXfq797M5RWgyxEFkb+9+yh5Yw62AWN
 f1zW000VBjTKGY5Ih4IB9FN+FhaH7PqiTOKmSddRWan0AXg4Vi+cPcwrNnRG5s+YHDlH4wShg+o
 rhv2dwtbCyjkBnYN2QQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
