Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208409;
	b=gk7rFr/z8wdVd3Xd+xY2fsbLGjf1gDi+zPfVCP0yIozM7BiztdM2i2lGmOmgKES7MeYP
	 E0kYSSoRahnxQPBtdHmKrrtfPZoMVckhZIN5DC/6JsoBw8B5bj71GYisRgzxD3BmCOe4i
	 0ASGmvNJPIUITsbXLXXXXuKmyXcOtWekX0lAZd/PPcUFE6if4WOW2FDQCj4sN5vO7ZAlj
	 Xd6E5yZT2aclAybc08XcNjpOKJCe5hOrUgEW+Orws9ukzAmR0P8z7Y0GoqPRmeQxhw0dd
	 qFTvc/wOE6bnXnlbAhDE/0ChLUfX31svQYut/hlY/JELXUwWVTsFLxg0be/fQqNqriw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
	b=yBBhEiBfeQ0Q9yeuk6a/pVZ/AewV3vOskg6z2cB3DBGFeQikRBpyE6J7MRku7anITysm
	 VBdBUO+JzXH4l5rC4QvtNB09MiecgVXOL2TVc2vacCGViVBk+6weLIfbsHf1kk5YmLlEh
	 WVgCRCwVfDCKwzwM+CdhJ9ZYD4CtzocZgoI0dhdP49mfzl+T9SiLHfi85pgspxkDbzj6J
	 8jqlp6PLzDs4grpWAdNDAwz6ljivu5jprNYOy8xKiBR9A75ybl3YQDl/Js5l4tDu3m+eA
	 VPUTcp6PZofW8gkY6jqENHXHdT1Tf1mI0c3kk6CUZgugkS4gT/YncfTFdIolPelzS2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BN/rUIZr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07BF606A684
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07BF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BN/rUIZr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABGdJ3654415
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:46:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=; b=OsgQ4lkgu3JqderD
	hvsmiT4u9e7OLNkZHrv24HsgFhFrt+mXDO5fRD3wN0tyA+0qkFjjyUo3tL7bGds2
	5nPb4fUbaMZOF+B0jbbDwizyL9V7PJM8bMGyg3yz2QIs7Pxz9KJPbBghPMUNKq4k
	JKAK/M5Z7mCtsdsPDgrPyqRIi9ISn4JEWGQHMF8ZvCUTiGgWRLdWdd+sd/3cscjs
	6rsU9q6cVHRbdsT0tRBF5jkN/+RNkpRaseqgy35/XfQ1yQZrlVezqjCjETwXCnh5
	bPO+za2HvVMdBByAxbOtwE8QrTv/uY5+Vmfeql1eC5ctY3RLqq5IZ1dZGAAMqw/v
	k5SH6g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx04p5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:46:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1772209785a.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208407; cv=none;
        d=google.com; s=arc-20260327;
        b=dmM5wMGnwuc2O4ODmQdH1175xgeEQJu+O8TKKbnEOilIemgVZi8G9IJqpM80kS6cLg
         BEWvPrvEEONVoRlKgRKV4YfOzd8DEAJMkPvbSJNWQxEYGKqMoI5NkKSRwGYc1fE2WqgC
         hMaw2N3fxCwhrAON8iVbMeWFJPWBSm9HT1B+ytvOhZsL55CudmLffZnHGKfLlHJZpwSD
         LytG74ayjlZtuENq8cZCOVVi7dvOYtVQXemjQVewPX2jKREx6QOh/VrpWuC2DxIqZRtT
         +6TWOYOareWV/8QLoqq5H60MvfYqBpO5LwFWCurwEangymweJ5NkE/ChKzu7ww8t+FXy
         32DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        fh=BldHfrjgRuIWe0PVrLtpBVlzpsV2ECW3QZfOlFxEQfE=;
        b=MFgfLzjkmQhfvm0GQdDmetVWGWrKogo1EKh9mRS/8Q9RJa9UwFG2Kgr3U31Htym1Vy
         Xt1dLDpY9x2NL5+nvcE5iGMCP38+MModr7hQbsXveKczIGMeZWT2xGkwYIqYr2KtcsKv
         hs+BLRdLDCk7zEoSTHrx+SyfFf+MNrHkeIvVZN1YRq4IcbKAqxDEwib2f93rojUtJIo3
         c7bYkPHGCW9LABFIiEsNUW+QFgQonD23WoWilAjOmvEM7zu3OMAin2aysspe9IeiHFRh
         3Ve31Y/2tyxt6luv4U0s3qS9ZWo6aS+J3Nm3tXbFeydpKYmuDXsMzSzEMCYGoswmYgfE
         33KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208407; x=1796813207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=BN/rUIZrbCTX6qmYLS9UfrnPtacyL3NprRL6QYLEYwoXQwlOor1HaM4YQMfEq+3Wdr
         IJ1LeCY/RqdfS7pIXK1pPLSFSd7j5LRxtuTdZ+dOpOg+/v6dIhQ1j9yrg5RGsJjlsdxb
         v8TBNN8LelBGzM2YKNkJ35fKPdcZ7Q84I21kiKqNlcTVBBDE2rkAj0JyT8m1EcIZwnlE
         RWWiRX/wvIF/zAxQSn+6lt1SYefhq7OMDjt/2sQHKACWyuCuSNBSVpCV39V0OayfsqOn
         DfIL4btqLE24aYfVl8aG84PW1PnCCZN9nYzCI3T9NJL+kpECrCQeBaIoX5hxR+Yz+3Z9
         sncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208407; x=1796813207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=ZfhLOO0LuxlJTcNvaoQF26mt8fW6VrH/1MDqPQc0VDndnB5isbOBJ3xXxYFx39qEiO
         aw5BKjjgTdTk9IigBnNA/JNqN2PfqVZFYgw77eFgZ3bY8oyuyLc3kgtQC7wUAKU+x9IX
         CPBBMuN5xMMBwy/gtrhqKHXnZLGBu9yIFrD5epBcy1YHRNFyt//Jrghrx9P+7lxFLsaB
         zQNlnEstgnNUaW+3QgcWVZ+V6oTFw7BOjO7uTSBt1EgLPjTI/K8YwbbTKsYzIhCrLDE7
         ZIf1+2hMQQ1eTIR/dZvMa4+qjQ5UEJXONzh+yaGLfNTuSN/9c6soU5A60fNbzcjyLxng
         tsxA==
X-Forwarded-Encrypted: i=1; AL+hErED8yKgTeseD02m7LeCjnkZXSMbJRVAwSnxFSV8ZgOIhRg+ZeEzV4wuMY9kWC9c4V+Z+Bop3GcQT14=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EpDcIgtF7qI7YHZYzjGlZ8M4m/zX3ykFvT/mJqpaSuVrliPeG
	fxrvCF9tdllB4F0Zl5ZjVZv/RTB2aE/f8SqcF1mM+YeHoY84k53sLJoDl3p9WEIJBSVz6MtVVOR
	IqTBlvHWwdJRXF7fRQfY0MbFDG5zGYwdf3cB2ITDWazbFX38FjVV3jA9gUGhu0m+FoH7Nb+LcOM
	hCIdFpleSeWKnDIoJZx0KR/sy+7mNvUBXcoERouQ==
X-Gm-Gg: AZFdTZfQNQ+EgBqum+rpgoO/IIvwlA8jjqZ3KR59+dlqTHN+ecbzk68tMMFziwXscAg
	fc/oDPil+FDOjZBV4z4XR2z3X5b/bkJ02DPZdPdgHmBHPQ/bnR0+W6eUlxaVForA0pxutdm1oRo
	TTgJxwEQ8vLNPHLGp2y5+ejSjj9DYK6ebQIY05illDRDkTYAWcR4DAQ1NvWlttrdZGc74O+mWj0
	0Ak4gFxRZVG/WDKHmZKiq27tNpXIL4YfGfynCy9RPlof3XEERaA3JAMEkisGTQNyFRO274Kxu4=
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id af79cd13be357-949ba823485mr6501269685a.8.1796208406940;
        Wed, 02 Dec 2026 02:46:46 -0800 (PST)
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id
 af79cd13be357-949ba823485mr6501265285a.8.1796208406459; Wed, 02 Dec 2026
 02:46:46 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:46:35 +0100
X-Gm-Features: Aa3M54oBSTQQHlSecIDnOh3kMOEPDG_91iKWtSYX6TPPIm3rG_pKzQcfCoXTfvk
Message-ID: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b0ff718 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=uNJOEc8VL5cz-77KbgoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 4NQ3LktA-XJFeJfrVl4ggFll5O9MMjVx
X-Proofpoint-ORIG-GUID: 4NQ3LktA-XJFeJfrVl4ggFll5O9MMjVx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX3GWIBtPLxW4w
 D0WJDch5+FIcKjF0x4ZF/nXgGw8tx4E0aCHFUpvrJXaYbaX2PloH0sUR7piDxFo3naufZ0w5BbA
 uEa99NXSb4bhGTP8zyJou0HUsZVl3eU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX+9g0B2iEm6Ll
 bNaTigUyZeCu3xIXAc0lloQIeOYdVZi6PakUEshZPtAtVvaUpaygaIMySL5aUybSaTNh8cLmhWc
 pTjGJWHh43uNl8AiOASzuqI0GugPWOlsJ7dO46h/rA8m+ugrT4Nhjdu/taZpAQEq/mhHsouWyn6
 diZJUd9Nmkz+k8Z8D244J6Loi1wt+MEkS7ZygHRKqyEbWCOpqWereSajGZCoD4lI0omhSn9qnPd
 vc3nF5gL0rho+TG6u0Ofzv5ORu2gRWgWIJEG1Gx5vrMLutgEAnQk86sdN+vbJhZy9NNiMMDXWtZ
 NbkwfJdfaH285XThwH63ULk0h5ayPc7xQX9EMN9ERPvRnExsiuPJyBf/VaTEnK7fD3wSro9TWzP
 iDa1CmFLpmcm+dH3UFFX8IeKlvfJ4uEb3yRZb0eEU4m4KkVH98xzUYhsgXUZDQ6+2iHTYExlORp
 qcSo6ayIetdHPxbV7YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

Hi Wenmeng,

On Wed, Dec 2, 2026 at 11:00=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>
> Add support for SM8750 in the camss driver. Add high level resource
> information along with the bus bandwidth votes. Module level detailed
> resource information will be enumerated in the following patches of the
> series.

Why not fully describe the device here? It looks like this patch
introduces a non-working device.


>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
>  drivers/media/platform/qcom/camss/camss.h |  1 +
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af4478556=
33e5dd46a39de9c 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[=
] =3D {
>         },
>  };
>
> +static const struct resources_icc icc_res_sm8750[] =3D {
> +       {
> +               .name =3D "ahb",
> +               .icc_bw_tbl.avg =3D 150000,
> +               .icc_bw_tbl.peak =3D 300000,
> +       },
> +       /* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
> +       {
> +               .name =3D "hf_mnoc",
> +               .icc_bw_tbl.avg =3D 471860,
> +               .icc_bw_tbl.peak =3D 925857,
> +       },
> +};
> +
>  static const struct camss_subdev_resources csiphy_res_x1e80100[] =3D {
>         /* CSIPHY0 */
>         {
> @@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resourc=
es =3D {
>         .vfe_num =3D ARRAY_SIZE(vfe_res_sm8650),
>  };
>
> +static const struct camss_resources sm8750_resources =3D {
> +       .version =3D CAMSS_8750,
> +       .pd_name =3D "top",
> +       .icc_res =3D icc_res_sm8750,
> +       .icc_path_num =3D ARRAY_SIZE(icc_res_sm8750),
> +       .csiphy_num =3D 6,
> +};
> +
>  static const struct camss_resources x1e80100_resources =3D {
>         .version =3D CAMSS_X1E80100,
>         .pd_name =3D "top",
> @@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] =
=3D {
>         { .compatible =3D "qcom,sm8250-camss", .data =3D &sm8250_resource=
s },
>         { .compatible =3D "qcom,sm8550-camss", .data =3D &sm8550_resource=
s },
>         { .compatible =3D "qcom,sm8650-camss", .data =3D &sm8650_resource=
s },
> +       { .compatible =3D "qcom,sm8750-camss", .data =3D &sm8750_resource=
s },
>         { .compatible =3D "qcom,x1e80100-camss", .data =3D &x1e80100_reso=
urces },
>         { .compatible =3D "qcom,x1p42100-camss", .data =3D &x1p42100_reso=
urces },
>         { .compatible =3D "qcom,glymur-camss", .data =3D &x1e80100_resour=
ces },
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aa=
a16ae154ae99e94 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -96,6 +96,7 @@ enum camss_version {
>         CAMSS_845,
>         CAMSS_8550,
>         CAMSS_8650,
> +       CAMSS_8750,
>         CAMSS_8775P,
>         CAMSS_KAANAPALI,
>         CAMSS_X1E80100,
>
> --
> 2.34.1
>
