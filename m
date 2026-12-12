Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650751;
	b=sgaJqeLGx8CzO9yuag+bzHdcKox7APMuBJcZFET4+fhUvoaLYXF4wqpLnl3gWfATxb+k
	 UqyiL14NXChW2ZhO137O8p7VesfZ5Fp9PMPP13/CYAl171Kerd4tUsua/aG+wx8L2/vOA
	 Bq/BSaRCPaxBS/yTCFVwuW31cvlImAqgkKPsE6bhxlQ7wsh7D3oNG6OVHKWAjlNLZ7sGE
	 jLUaZOPOyH27cVYnrR6PiXIvrUZs/pHt52wRS2uMwELDq5yGlpo3tQmTLy1hUDGJr6b8N
	 86mTW/38VZpBzs8XckftkAraxmrgRIEmYf08Bnc/tp7LXCXabiyJnRfCoqTXygWQbAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
	b=Jtwd0J4QwtyOX8ui8oqB43Zz9LsoAgQzpS0Uty7H+bjvG0kEsuyvOFDC/3UX2hzRN7Yd
	 qjRFzpmklabUZEpmjGA/KOZ8wAtR0375PnryCcZEPQi0Z/HoclbQnT0680WUlqLcS+4A8
	 iGKzS8sLQozS0fACX0+inah3kXaJUifd8f+xGj8f2gcY4PUC+NTvP6PjvKnsbmktXaOHD
	 OVt02Kof031GTKnMVOync8oAaNxVcuWOXsACIMU/p0gQUTkrMRYKKFm1QOXWdobEbVolj
	 zKhpTQgzYZnHEC0UW1v901GDb89BTcHOhg9HcWLTwlt228+nQmOmYXSe3HgvIHyQjvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76274606A334
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 13:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76274606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR9sg840505
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 13:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=; b=Sr0dCbInDOn9NBS2
	VL7wxghg6nr37T5vTYPwocTuSxzFsyRhF1Mu0WmaHMK53gGC/m15iNUpgcfVj6vN
	hCgEQeuuRpkTMXLUd/C2o/r7UqXn7HGn6klRmLOpIxPbQcq+4zQP+9tHpfUQnbtP
	l+aZsI2nzpEYO0xCpJyDQiM8kWrU0IZKGfQ4Q0tBp/oinAsEtrUgZa4BDhlDB0zi
	yVEYwuopLwLouIXxjsf2Bl3AvuadFe9msP14r4OYjnwAL0D0PXV9dAEcN0+69p9w
	0AL7IlB8OwqFS2ArtaEsF7DrT21BAcCAzp4EREZptVIDTzUAzqJt49HAU/CPoFNf
	Ha5bDQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9ht6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 13:39:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so953355485a.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 05:39:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650711; cv=none;
        d=google.com; s=arc-20260327;
        b=B1kgyHScTmldyfWFlkTqYRaLtgLgeQIJrV3Dp0alWHh+TTWUJxKIcNWOHxuDqlZ06w
         Q+wFA9LFQ2anv1LKRyhXiogZMxR76hn4JtUuf3g3An9qCyo48dJWDGpi8zKfB9eaBWSi
         NQuD5REbHHQnzGniQtZxmYZXf4KsJCfF1HyGeP4+GtkrqxGg6DGGudTJhQpI0bPS9Bt0
         hj73kcs4vd0COqmtEeaZrlqLCr2Xpm3yL/S8cG0CXqWmh/vhOxR+YUwGk2sh4hIcJgxG
         SRSY3FQZZkG5HVsaHlOckEMFiaAuW371IirZxaxzpMzw1BZBQACuNd07MRQ/VrFpwk6m
         smWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        fh=qGdljORRCPqpdUOORs8Lpazz+1TXBLk9sbq9kJ4TWUs=;
        b=Dpit7fvGkEn96QGvL04R2cVWgNObh0l6OcE27nRSpArPyPZHreCpuL4BYhtpBsAC7E
         FaW2UT0AzGrz7VhE9P7daedOe4f3R/DaagWpNVl3qjEePT9OsgfdGdeDHcGvr7y+ri81
         zHP/e4fT3r9C3DnXkoV5agnECE4wsUMYTwtRis83ykEf4PrCYMipl5EgzUl9PvG+YnM0
         VCUTdCCbQGSxQY9kkxj7U/H0dacFZ4X7YgO08E/LZSd3FBMkLz5hRA5mrs+yY5NU0z+5
         QC3fNiAxKdXoQl06Cqb7XzfCyt4lo9F9QrZqfWfe1OS5dQgw/88iqVjrfE6LjbfFizLJ
         PWzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650711; x=1797255511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=he0epKpTl257Faj3Fjny8T5+/zx2vAGavSqpPddtKrCjiCsp8uMvDBGKShCUPDUWQp
         M4V5OVbIYOpxueU8r5UV8xdBkzDZJpcI+Epij0zaRoI+/fbdkhftC7L5FT5E+H0Au6bY
         G7DpSnbalGF1sEs5hr+JafEYx3Rwz+638qEnhB2Z+I98+hCqsGMclwKOuf03Osv20Bgr
         +GZXOoAzHNi3uxP/Y8yY6EKKAHoI9Ka2997kSTmAduAp5RKAExtUAfyTTZI+O5OSU23+
         dg+Ia/Tz1vJVrjTfTcd9ktn4OJ6ECHFGWrxXoyxtdlmNEDeDh91SKlsB29zj3H6tPlUg
         gXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650711; x=1797255511;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=r98Pml5DY5PZnLve2EinXWAarXqzKl0DtBxxuFSpiyMlM05IUDn73HBDbyE3Codzbn
         A8IJyOwA8DTAFPn6n7e+ERTix04cYgUo6XJONbyfObo597umCb/RcsZ2IJYD8VFUV7qO
         V0Gu82bTGvfg/YUo1cDsHcdXjaDVtc3sICzjap6sgTAxd3oU3ZMfoiX9Pou1gsN3Au1I
         umQqlZgoBlg02RzN/PbAUOCMNgy3RCKJ9bpFcWWIy8B5mPALghEXYE6pMDkRfxDS86x2
         GXC4GPzIZaaDJ5CeELDTonqdeToH/4Dm44NLRZvB0Qrn5qT9YYFEIzls4cQnDfiIa3Nz
         0XnQ==
X-Forwarded-Encrypted: i=1; AL+hErFMC0DyzHakUWymOZm2aQoQUqI9tHy1I44R0ZWbFeq53US7QoTTHfsmuAqkB/N2n34jQdiplikq47I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mzqoFjBVz+mhBXkDMLAJj4jJlOxHY78kPLsi0vzWbR3+tZF/m
	gGr/we0TJpThHRroZtipdwgNxMRy0f8YwX2XFzj58+J4f7LVY0QJN7yciAXJtJk7vQiscqJiIy/
	/SfwzvjiF4SNtc0KjFddl0R5L5PgRUnqsFA12rtl2WTXVjP6RtvoTOV5unS9YEqFoG9zkrLN7ER
	PgybaHkr8ScZ7fz5makoF702o3MICh62VTARbWnQ==
X-Gm-Gg: AZFdTZdMgGUE76eSn5sTl05ob9nbHhsJLVrsQ4/KsgFbLBqn1tcKECG5LIW9peVfKX4
	3VB0QCf9PiTTX+eVtLDWWwOP5eLSr5v6eUUcpMHXZ29S5KS9WUGNc2arsHvTsh4qUBmxlbVGv7o
	ysKxWqKRNufKQs0EFuqd4ZQKSiivHjkuIMDX6Oz4JGC1LYvm5fHY3ikztzl9FDq/8Is4GfP81i1
	RuLgZeTz1TfBNw68q4pXCUFhqVJY00MgnR2sTcoDAl9jPCfq3c0Ti6+w200q97n/cs2zJaxZXI6
	PA6X8WWbUDCHRNXnktCRThCugc3V
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id af79cd13be357-94a826b6f25mr1538679985a.4.1796650711148;
        Mon, 07 Dec 2026 05:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id
 af79cd13be357-94a826b6f25mr1538675285a.4.1796650710372; Mon, 07 Dec 2026
 05:38:30 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com> <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:14:22 +0100
X-Gm-Features: Aa3M54qrOR_accVIeeVABygC93AGtsOH815XdWXWlkTZiLrYl3xv2pQNww1Npvk
Message-ID: <CAFEp6-3mJ3ROKdg+oTzu3sdhdH4MGJqTDs2kJUufV7sQgVXcZA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX+beK31loQzZi
 Z6Wx8T7KqwamJGLQGKxhG+AagBJfeRf/4feK4Z8XBBNaGAFUMDWWCFh8zgaD5QWBfRMQrGoPUCY
 3hBCQITui4YpeUATpsbHumEEEo7TUcfiZ4BUJy+z9OMf2mUU4/V2WPk5svXbidqd8ZaaEBXA/Tc
 83NfjhjgE+0QMKJFiLBQyFlDC1IIxayK8kHqSkI+OafG7SAkL3vumU9tKAirN27ZeUaaJCQ62xj
 YBcIFkUBecy01+7H3RYOq6hHfqgdjmblYO1uVGrFvN1icHy480jAZZuhdzzFlLKNArsiqwVpSIp
 77PZcvJOGA//DX1/R8TwprGVbNrzDPMhoVC4QbjUL9WG9NuKmQ/VA+LKPHUMOx35Id2aXeeLoU6
 5Y3afSfY9PmOWo+glku3+KyxVANx9XBxxvRY3cGLeqZQkBHGrrQXZj5FUgBq/rs8VfP7EPelA+Y
 3g1i7hZt0/BYpN45/tw==
X-Proofpoint-ORIG-GUID: aZ06rla0hh6fvIT7IsQed1wjPj1vUglg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXxcvBv31qsaOb
 y96UwXM6JwJ6Cjjxcj5siediHkOdLaOdngKpkYkFzUBIBa9r+6fOicAfH6oACm7oSXmNONiG+4/
 N+9P93gUmjPw0/jb6aO9BnYhRTNX6qA=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16b6fa cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=zOaafFyWSaVUKtswz9wA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: aZ06rla0hh6fvIT7IsQed1wjPj1vUglg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044

On Mon, Dec 7, 2026 at 2:18=E2=80=AFPM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..56011c3429d6 100644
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
> +                               bias-disable;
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
> +                               bias-disable;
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
> +                               bias-disable;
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
> +                               bias-disable;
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
