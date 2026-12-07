Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634760;
	b=uU1B5gFRUWxwC0RJTXc/ubihnJSx2pbPxE3u1jaWVM2cQf9dBffHspejuvPwC76jrvRx
	 jQPLS/WhQmYMv3ZxPItSrHPclXP1npE9hDUfWLaZTToJH5479uHqBgFnU8YWfRTeSq+Nq
	 Jgi4JRV73ZUsggoi+WHc6U8HkPQywzE/gDFbYUNKSbb0JipbWlbXpqTjrW0MNvK9v6Ksk
	 6cu/4XYggk4lVeI0FiVFfBCrGbZQdx38erxP4SN7MTOG6wRE4pPqswB7eRyf+JSECR8d3
	 vw9ikpm4vpg5cGyIOrzijgYEhvMBeRlJoaky9rT3lx3TvahPORY2OtVMHMA1uKOcPzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
	b=IEqvNcmzmGcME4j12zmbtaR9xksOfg95UTmjLF2CvpFs6DmIZJhXDWguzdvKaxLzGlmc
	 l2hxb7hIAc6Sb2y44eP4SxQoHrKWXGVTNyAxnnYhqRQT/pzUNdcrwLjkjDVK8/JM5fV61
	 ULWglpi4GZ2uyE/Lw4F2wxmMjwHNEMQHrnOi3JaI0vux6OVKINjrU1QaTzSVN/YfI7z7n
	 Zq0SCt/H7uXC+eVLapX8QwHADhSw0oX4HvuHpjWdjy8/savXm/PhD9qhrjSoOVJOCBoKm
	 84SM9PsSqNKj/aUJ/nrvkH9yxJX2pdPok4cPD/UN5q5KSH/UHV0b61udSx468nvrO6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B20606A321
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 09:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B20606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0ip2933144
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 09:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=; b=PP0CrEAS15bOW48c
	m5eoDE8o2UQvuRsu+amn4x5pzdttq7KGCC3mCk8IUjhzSH1HJB0lwBu4Z8bbNQjC
	9rNXxxtngwWEvF7b64mgsZfYX/D5UkDeqRA1zNdoPF8XgnkvkDsiq0NDvAew52N/
	WnUFPKwUxmIhtMNbj4a5CByOB2486fMlaKURFq9iCdINChwzEw7YY5iU9Vka3Ctq
	TjKTvnSVXonhXlfdgyWDDsDG2o5EkBiM937ur3B43MPq2oElMCTYJUpnvCOnhDTf
	yHdL0O22iQ8H1FrwmBPD3OIjhQtoY1zbMMdI1UmQJ/CC08Q2sbupA61KEpf67/fi
	ZiXv3Q==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6s1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:12:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so83260796d6.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 01:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634757; cv=none;
        d=google.com; s=arc-20260327;
        b=P2JnzViNMsi6JqXlzGe6Lk3ImrfQ9SfmUhU3TmanEcl74FPsv5q/xNd4Arq+S6au8C
         Xvv8uFn9YhtkMLX3cIwVimBhwPYqZW3toheod4sCMSq9QI252yuHaRw4o+Y7EIy+EAiG
         5ijukQF4w5Bj4Hq9jAQTnwPiZ+Dke6fSNOFb0mym1whHTxKJtYntPdkuUA0qZ9PQ0KgO
         uD7hLSdX2h0BgT1Pml1p/p6+ckGlnLd93gnfm6TUaJXzjdO47HV0WR6YJsT284jviE5y
         UXZcPFVGdyU9vWwJI5TJcs1axwtbqUvAAnFqXSGX+HbyUv8aEVhoyY7zx8QTxoHucuil
         VytQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        fh=rAufTxHQww74N4BzSIRfKggIX74cQf4Cd8g1JAyhecY=;
        b=GK727HgaA4FUwd2rmTMCWfcD8/JutTdfFXHCkBMlov9REanQP/GbgGLqI1ylksgHe/
         YxEjqAhfWgTDJiHDB2WVxoiO3XOW+0DiRlVYovTf3ayGoyKyDgKMi27EwILpFy2w0Cqd
         TUwBZZbeDxPW3Mdirt6Mj3ClLtWG45iOAru/tPYlVi04rpBFuXpFQb91PcAeSFjEot39
         Z0itJFIc6bKzkZsWC2ARZHslbZOHQGEi/As/aPFHduGw6FhUbdYVouiD1N7lwwpH++A+
         gEw2Pq2G4ZAwk+6rlunuwIfYpJv5hSO3U4A6QyFAXAvuyceG0aCDp+g5uyZUAdRulCz/
         vLZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634757; x=1797239557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=X3Is5L5q4fb+EIOMPoX81dzs8HZk/Vir81CIv51dl/PDkuJmbEkJMIVpjFy+9841Qt
         lDg/y/8M/Mk4sN1wcfQux44v+U09HxMWlgf/6HK6z1qFmWQUBim+btwzcXW+7qD8k9+C
         j1psigykaLCnWWsEdL2zYoM6YardBzbWH1jTUNczvfUvDg68p2BrkMWt+Byi70+ciAty
         CZZKmomEF0DOfQ84x/0JaR1esoPoG3yl/BU1KAfwtZ0WjrEApMTHTQ8aNmrD8XdSNTIA
         kf8uH4360DEMdsrTjj99UXAkh8dKU0KizJNfszlch9qlJL+0wXqtQcNgSDQVvMEytKyT
         wK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634757; x=1797239557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=eXeWlIHIfxJjMGw6y25dMXnIyA3jkMgY63Z6J2UxrKoidx1MgjJpixFAce9zmdBCjN
         6/209XVkHuU6VBd+fCpFxLl5pMG6OLyiJ+3RMPoN9FQu7Ca3KZpaBXRTaOE5zWswXfGB
         WQxuo5Xm0fSmODjAI/M+SBSke+LiU1foT+km4AFtMK3zW1xc2AEaCOrPsCP90OYYdGYG
         Ap3C7+PMScq+Bo3A2U0+DPA7H55mxSQsD3/uC1Oi5sSGycIqA0qNGorpjYwm16k6ym1T
         z42VodIZiPUgUHQxt4xJXwjbV/MRJVp4SJ7KL6ieB4CPvt2hdMm5gD6V3/TDB+fwgB55
         QeHw==
X-Forwarded-Encrypted: i=1; AL+hErFGPq65OobLJEf/XCxEl1n0go4h7m7sFVdbXc821pE8MADTgytyH+lWvtRS+E5a2wTmpBQT4ZHY8B8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LbQwoXy06J6XXUp0QXoELHa0a/huepjRKjEdp+ka/hAoNAc00
	cmUgAmPuZISIXvAYWALDlyLzPpVwnkbJbChiY5xIjqKBsdGBnRm2a0KMQrzq9iiVWVNp8h090b9
	W1vuuHWeLDbIqRVB7DF3nwQICsUjysvCLM+qYs+YQA/CJpohsGxYQhgLqfxIqLMkgb6bzd6To9z
	BAct4lw2n39VN/5DMW0kcxSv9GrYpAZlNroyvyPw==
X-Gm-Gg: AZFdTZdWyHgnZWsuCWH/2konk6p4ECmj5urvikhZZXJTHReJWHUTbqC84ycmqh/NC/f
	Rd8y9MxpOWsiiu9QphRg5GfJTnqljH+ZIgaQaEU2d7cDQ++TOWj702v3RDJ5a9Za6212aVttXzV
	31qyzasArVF2gYEWn7QXhdcsJh9qJAyD3WPd68igESCTO6iBa+hRr/QcfBfWmvHoh7MjqxmPpYZ
	umkdxBf6x84Qgp4+q/UtrJ/5iRCbrX9rOvWFFDBHUM0Yyq8n2pQzUw/kT1RhOG1hJH15AznLmbK
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr1429859985a.79.1796634756972;
        Mon, 07 Dec 2026 01:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id
 af79cd13be357-94a82f410a2mr1429856485a.79.1796634756348; Mon, 07 Dec 2026
 01:12:36 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:12:25 +0100
X-Gm-Features: Aa3M54p3BeQshoejIkNPyquQ4sFpFKbWsmdvPVEV3U9qJ4LlJnDiudh5IfjZKZU
Message-ID: <CAFEp6-1z4Tk5vQKvVepEVMH0Cs=PR2Duq67fGXq=o_e8JDKFCw@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXyWz71PY3L8ye
 WlPQjtCxwhKQdqeHTxFqr+vPnXqRWAQ7u1rJGFN660xym0wwkjSKx1ZJ4jhCez11GHlPE5vAgs8
 g+dJZlcHE6mQi9xy7rAUCGjXwoc7ank=
X-Proofpoint-ORIG-GUID: mlTp4cGtBtF4CIPIwgC1zsOM1etGL4Ew
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX9bgXyK68nJrI
 WgXmmm5BJxB6u+KjgPaVJCkB5YE7Exp5/jRTtd+z6kDPbHpmmmTZRDBsiZbkD9vcwqL1/Laj+LF
 we4KcqdWZOg2gE7VS/ekmENn/CcwqC2hIJA83K7rMsnFYB/8jmSq4Ls1lbZG4M7vg+CZWR5jjBX
 0AJbuvUqIF3/OJ689qt+0DGsK+5YYHcFEX8yzAa+uXYpTLoTHcK4yK+ecrtLmGWfRif3d5AA5gC
 4EiK83g2nuVnnzbvdX+nB1ihXrFENa6QcwtvM6xilbdRBhJL++t5piBgZ6Nj4PV0MI2rkakJaRC
 DEgPcXJ+JeseIb9oYKJ+pDMF19SZatXc2ebC2BkR3dt2rmuieffKeJcvoCMUbdzmLg0JKM1NxKi
 sflt9GXdchb9hzvHJqoKNlKGQ4zdo7VE0a5zXBG3Sh9RxB32Jy+FY2A5FGSvnc6O/2D1Dc3H5jb
 AwmYR2c7kwjHo27eHpQ==
X-Proofpoint-GUID: mlTp4cGtBtF4CIPIwgC1zsOM1etGL4Ew
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b167885 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=CmquAPIWwwBKMWkGWwgA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..401b4db6a4d5 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;

No Pull for default state please, use bias-disable.

> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
