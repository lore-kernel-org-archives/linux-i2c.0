Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972369;
	b=vg6k7yB6HFKrnMifwoaznEdNRXEcXkx6by3xeptwuMShSOgrnugLDywvbMOtZwLxLMw2
	 8sOIlql90Om8pAn75gO3UqMwABKO1q9JMZ/MhLi4U5rJX/hZbw3YlOn0hp52glsjXsyVp
	 mCH78zrqLJN+pUnVvR4O+s15r2PHVh1SGP4w8TTpmaZxqIW0EgNIKa2Ffy+wQRcdVkzU1
	 EwBQUr/VbpM3OsOS3HLTUm9iMI3DhBl5z4NynChW+mIYuJtuyQuywu3EEHoeIw7OhDg6h
	 VvEZ7OhsWcMqOlOmasoXaRQew6x9wCTjAcDvBdTU0T3b+D8/9469zq/aK/1psxsMd8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=Pcc/I4vPkhiXzif2ip5rhJTe1EEgmIUaegln5DvbdDa953VJJw/gQmRpo9snFw31Qbh2
	 ZuuGDGq6m8xyFTUCftB2HRN8jZL95ns4yl/+E6fdgLKS4+uMspzWA6rVeEQIX5adgCxPZ
	 5uakNlgP8vH56qOGaE7S9m2rp568Zx7gENGQ0AY5uXTEPzMuz8Lm4A3np+oQUA9ni1Gk0
	 wfOhpgJ9ToLPXKf/aDvT0opStyNDmseXAHZh4Rudn/6j7PV3AGg1+kMyQvtUw697qCsYe
	 zHXZwAI21XbfoW7zUX+nKuikviN5d7r/P/OU9DJfCbmZynMob/CQ/YtfGU5BioN84Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D65606A338
	for <linux-i2c@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D65606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZw7i607341
	for <linux-i2c@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac8r5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so205260685a.2
        for <linux-i2c@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=N2eUhHDUy5aBcS6CNof0LnJzLNTWAWSTWAsJnRs8lal8sX9wNsXVl3GVNvFRyvxuVj
         dAv0yDCMekWIRRgZgkwKVkRrK3OgtdEmyLvhIqpB/wJoXvDJJAD6+Cg7DNKwBdeOATFX
         BbDopKH55UZjaeljtFONXkEWtIdWZuXU8mDPWlQ8xjG+Yp+ajsyuwQTIwpgTgeV9gn7V
         tezvrQzXZvEh9ITYjGsfImvTgiOnYTO2w8yeexgV6zC4zpPid5Pev5ZUWbuuh6SpX0CX
         uMd1+rtgko3451LPvsh2doaoA4DZ1nlvzREqFEt/hUTulnAZaGDNvY1327FiVT+lvOgB
         sQrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=4/UW6Q3p7Zh2M9WkYOK/y93T8OWUrk3/eG6IRkb6hdY=;
        b=DKxUCyfx4XMGyXe9At38g4nD1P7cNtedxs1dLRmphBllzDwAul70sB/Lw8n96PRjoJ
         Q52E6fS3UzX1B6DmY2QOCE0GqvC6nDRMjXnRQFpMUQ9b7HwTwxaQyetSDczu+EaSfrjw
         jSCBsVd//pnPabI9kgd54fvXzGMsiFhtLZDqNi+uzdIOpDomJDNqqFxRagAVuBHd+Dap
         fBME7M4yCNkMb4Gdn2dhOElIKTNOGGFvhQzuWEBuKZqBNBWS1YOTNHPJO+xm5NIUTFHC
         49kLjfy2DERjTQrWtM9cEF97TB1WQmzgmfYb8/E/fm8qh1UwF8epR9LFGBBBIrnA/iPD
         XgyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=kQdcXfY4yt8DXN6sUExQAeRktAesfE8IZYmY8OBkIdUSG1Ge+bEWIsK05usLUliaUI
         y57obwGw3l7x5vuQ4Xhr+2zP32Bn5McI81jETRR6Sqzb4olj1Yb/sRpIbftSOgBk/sxN
         pdnEe9dFrx+7VPNZSkKtO8EDGDbeJ/W1YVMt8M7j7GgHxg/k53/PftL1JidFWcf5S/4Z
         X8TgV9CyKeg3ldXReS7QgxfrJo55zJMIpeUoxKc7hYm5X9SHSV8DJKa3AuO4Iz2ipMOn
         jO/ZcWz0nHvDZVmSmbkocN+dWP3oVrhb5Zn/BS6nvbeB0GgayFBikZ34GGSzpBdu+/zC
         R8BA==
X-Forwarded-Encrypted: i=1; AL+hErFVshnhs7+hgVYyIXl9I5/5WMDQZhNKUdOAJJxOxmztkWYc6HCID7gVuBsix5+nauB2zEvAMs60n7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTwDACu+Je1P707/1TU+K9lcxDvwNVMwUEQKp50qQz5z8L4FK/
	2YqYz3rrnnWyPB+WWjclC+qTh/Ss66hXwv5zCKx4L5BTna5iVPNE7NgNVhLE9YH8LxGBb3pPh7Q
	9nvwyo/5Iv6dz6EwNx1otQFJzlh3ePOFRv47rL+aIYg+Gd77AhoNwNZZUE34TJwz/k9PfyEX+Tp
	8pLSEFb6TMI7OQLxMGGKsHzs/I3mag/whnUW1ykQ==
X-Gm-Gg: AZFdTZcoNjfdYa0TP0OPAUEcDwZqMNWH4jcrCmNvpvCRAx1P5HOYJbcV98L88N2z/R6
	BTWx2L0UbmOYSyUSAlsbF0TamEE6AMKd431hvQpgmYWUxLET1KKQl4SHw5VMQpCBe1+RtTsatMz
	CcCNo4iQbvYwuQ/zoqZ84C1u58IsqGZF2KnCbRt/d4lHtXihN70ZfC1ebQhlpP761jWeWsuBqh9
	j+855guuOe7sBImFqmYW3Kvy4JkyO7x7OCVzAA0j+gt35sGhyJUBW7JgqdyPS8JsUMeOuP7aP5o
	73stbYpNvftIJuzBlnaQL0TQAv+k3NXqx6ZGMpE=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617200685a.38.1797972367329;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: qm5Hky753h6ahWK_wv9Cc5Ml5e7o7nH8
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX1huKlbLktdVd
 fuVf14dIEDcNUirQvoMo8yqGe6NBfaGH8vWFR9CuVhTJHojwCbj4fMCPcmIDLQYAoNAi1iu4dBP
 53mpuhwufQQ7jISky2YgwLnkhYXHoxJ5x91uuzICBTDpLXTRsrYDU0MF/1yyN0BdLm0h5Lg40/4
 hUeBdKudUMeFi8frrXXpLa6B8gh7P6li0tNyYDfWxr60kW0p4EDjiNfYCQirLpnzfBO4wXCA/15
 Q2jB9HfT9bYvfo/FytJ4bVW41K0CyRzaBv0DJtOibwXs9b2dIOEyBpYFF/iU6PBZ6vaXUSEUJFc
 kCbONlPUEP+miivYbKv1YwE2HjKXcycHwSJD5Uq04cMi42SANoLv9MTi+x7pBstqs0tk0jN+o00
 aokMyNnk9jcn1FbZUOlnyf2roRhKjyCdxt2vit2U7RM3qxMt75VEzO91dLsHdz3hczO8H/Y5GGT
 A6wgNtEH+zZJLUvckOQ==
X-Proofpoint-ORIG-GUID: qm5Hky753h6ahWK_wv9Cc5Ml5e7o7nH8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX/dTjmVqTISLQ
 ArLdQLg901p+/OQhizlcfLInAW291ZzjY0GyjRYruc09PVrAWAtr+kEFngxrjcT63CD3NpA6CrA
 6+axyiAhgHQblAM/w/nUM4vpUKCePek=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
