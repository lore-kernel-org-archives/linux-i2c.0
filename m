Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001716;
	b=D+qeYNC/0E1UTsoFHgFIKV8MCMEmgPIhtz1DHdM8LjKhBnpFwHE0od54QFPlhQrpZQeC
	 KLFo+/jsMImNEaqapCHqqN6pK2345LgsHDhkcusUUyyfesEHL5vkmKF8m/9RTWVB1TRnJ
	 woIA4WcdEinQaMyv1QSTVrDd9ze6hGz2a6H1rxN3S0MWdz0YwW/hdDWIg9fxLMyuXJ6S8
	 cokyDmsr7HdHDRvwkCIoJFUKeFjH8g+eF5XjWT3Bu6nCX3SWvWizC77cYfKRIaKHXfIF7
	 dal/bP4hj3FcwtfX/8CNLbGdnRRqDfkSYSYaWEQX5z9FGh8DXgQC5USBcEPnmAfmd3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
	b=q5LLJwfSR6MMFIkCO4k7wPd4b9AKzCdPtRkrbfqIyvySIgBaDOHOXt5AixCMIzZ6gFgB
	 i/QAAa3KgRQYHamPaVS3Yf6GKHW86/xxv58iO6VUykSMXCjVerCEfHrF7YNUGRjivwOn/
	 M2NaB+WzrYJuAkb6+YjURyndFADeHzELTTV+RR0FXv/Y4w3I+6xmu4Q8Kl+l9TmlbgrEi
	 OCCphXxBzo0LHQ/imejx+GnD7F31WS7sJF3eEZKF3GdmV4F1pW+kw5V0H/kC4EepQljUv
	 0A6NQaU99bbTBVkr7XV2jx1FAKi3CM6mMPlKPHcfPtvEgfcGMEPKiZEGU2GgaQxsNww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A43606A330
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A43606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvW5p511407
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=; b=mZujek9o+s5dyZuP
	7VeOpbNod64W6TdqLLd9hOZbe2l9TQpVeJzJRQfReAQ3i3T7BBuK7hZsfZoc/f+r
	NsnkG4SiO33+cvgbnMpy3mapRIGVOXlfUGUZwJEW8GNleiVSQLb7ZMGLAm0bBFzZ
	dR7EMVjeMbuHOKRXdEbPjsJaLZo8zn3Btuv51cU2mWvm6kN2gdJyO5psUvmRf/eS
	cp+Z0XT82T6gV7ocjJ9jsa+gFFsHgGdlwGfgudmcJi+UBQJuVRho2PhOdMnqBxUa
	wGyMI8/kOKWE5SOUoB06Ke7QONURMzmDUxy2i1Jvup0f7cdlH2XyAizhAg1tB3EF
	d0lccA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1u1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so144072185a.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 07:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001714; cv=none;
        d=google.com; s=arc-20260327;
        b=eeSwP9JNiSuwdbsCcseWXWVnhOZc4YFKtkAZ2ewAoWfPBze2J3592CqjnnrUy0ZRxD
         21f3Q0eSc6uJwutPpjDPvv/TVJTx4FNMg0vm5TDnl3i7bj9GbXIbbYRZhWy6Ngm8ps+M
         ETCWMBGIRk+Jsi6XXoqVBgsxGACagRYGN09AzTurAueNs+JxgopzE2sdC7Xxu6kQNIb1
         UjZckqwe/t0EA8seChnsrLpVwyg89Uj2128MqASwIQDxfQ8AEx0qPPG7GARwxUlg6rHt
         tGV8Ea01iBVe834mOgYsCcMMRdzeP8SW8aaFKdtbbel7rU9gyp2ghJGG7ZN7FHKsBn3M
         m2mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        fh=1WqyDIJvr8gQZVa09skRHMM4QzWqr5ONFW1uZvkn9Qs=;
        b=Kb6khPqAxT50goDD32kPfaYnPU3v3zvv7PBw/iqswu6nFxstS0henmmqJaklyllqm0
         ENJPRCCh8fgZgUlf7pUI6m282xlXug46f3r9hulaAUag2aYljglc/suY2QOktc2OZY65
         0W+2BMKyjcyoKhIYwNS2gHCKEAzPOi/6197mVyOanrNgifvMqL4XJTOQ/jghZFcBNTt7
         FF5j9xdlX6G/+3trLzk2DaTdIIWD/Bw5wX8ijUtLEwUOBc5wcOU9zRTl/mireTWY1pgv
         OK9ivOasMZ9DAG/AukgK989iPglomEKGPEzislW20woNgwmeuJTTUu1OKvznPJ4QVzq3
         0V9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001714; x=1797606514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=E7xnnBbyKC4UXBLUFH0kLkmIsGBnHVEFuQjAWHMtLlpV6YYbiScxebz9K1LM40+Wiz
         dEXMHDDzhTMOyQ4DYunIsCxW78XvFzC0eE/ccDplAOFhvhgM/x1jJ2Zh+7PfQLr9s4c+
         l5+Hpv8u2Hfzaytq2kVu96n5wsotBxjsPC6HZsfp2ZlG6/ZISyqq0RJX74wGEo4LRGOa
         i0Wub2CGcdUbSxdn3byjxBhxZLH16uRNwAqjmIfkkf408bzwfIM5lOt83u1Jsra/PxZu
         v4X8ZA0/1fGSzPhedwkkX3DFDwgGIgKcrHxMmb7EXHa2lxwaFaYI1QqXNTpE3HIWEQmO
         wD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001714; x=1797606514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=mfQ010aiqPViiIM1FRI2jQEh6E73bxoxV+EZDApUwUWXB1DkGusTtKRWqo0w6kuvi3
         0Q1DadtMPsuzxCCuPRxANPSZZrATozDuorib3bPPk9T7065GBGO8QeYVFkMWOUdLwlbL
         epWqO64lCOcCjuV6mVovMf3w5bAr476I8g/xtRaNmLSPdwSDndjUAydRq6zl9idaHM6w
         yK4Xk2N1DJlC0qy5q1oo7lvpRszDqTJekrLnDQubApIBiXrhIB8bdJA4CZ+OU1UbZCPv
         ++3gsJuzhMrpQkcJFFBEVxDap1a1EAy22Kf619eSo45DHRgm7BNjyMzuaKRnGKUm6AN6
         Iu1w==
X-Forwarded-Encrypted: i=1; AL+hErFeKRe+AruCKtvOq6RVnlqZnJPXlgf9xYbDB39P4SJBxQe8QgutOQQdZ6YBCF3szWyptcq6Zv6PXtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xhb6qxwWwQLE5ui7KZc+cYwqqVm1auLXBZXcJU4NcXcjXksPX
	hd4QWSDrTKhmFD4yeSKZOVu29e3xDx2syMVrGOYfZ10eGRECXGwc3uSkhefIsDrBEJ13VXiP2OU
	GPs4LDrbC3+RKGZKrZrlQqDwwhHRsawxiqXGYt8nQClArVaMJHaDczymjrqnrJfZzo47eES0qni
	U4DdlZlGeTqd7CP7oggiAdoFLoKn7bIpNQijpSUA==
X-Gm-Gg: AZFdTZccCFDBaJnqekn0BYptbNYiMSwHB3B6ckdqZIYvhg2Xzvk+V2Uju0oC/iCm8cY
	ArAnbliMeqvKfB7dXXBBba+dB1BB4LKbGgsEM6tB2lhG4Jf65drv9bl307zkjrBJ/mPA0f99ECw
	ZpBwLLu/YEJR4A43GHB744T5nlg3nXTEqe6u2SFLoYuRMropmIiFWKPunwg6I2aD9FUbxp4grCo
	TvE5Ep/TnWPqezsF+pa4Ykk3R+vRS1JmR2tbhiqbHEF45DhHwA+LBRoq5wn7jK0NJ0wnuYiDvuj
	wzguhE8djQ==
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id af79cd13be357-94ae6db2673mr385946185a.54.1797001714080;
        Fri, 11 Dec 2026 07:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id
 af79cd13be357-94ae6db2673mr385939385a.54.1797001713617; Fri, 11 Dec 2026
 07:08:33 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com> <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
In-Reply-To: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:22 +0100
X-Gm-Features: Aa3M54pWGmVnqPG-2RwRo57zvGF2S2bzesy6olmHYkfJSfwSqJ70a5t7K7K0OuQ
Message-ID: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 9UaavklhFwZGZ8JUH0LXVAePb7ClRsXN
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c11f3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=OMsEkRIW3ffy7jh4DesA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXzQcLqhehozMI
 Jcf2fU9oo3iCzU0lGQcOvoxzgqMBLisQfmAPXwgWz51CUuP5iXxMsz7VnFtubOeJAHqXfJyW4hg
 S5npLYgX+lDlr3utUjpE0iGihL4gkEhJA0UVV8PIGh3ha0fCUMC2k0si8QajTKPocipqTl5S6wf
 Es5o9g5ZUUNh6gUGa8TFKwJQBf3KdfJKIZI/Fcxc7dyxUn/fYwps35/Pp6qjIFj9chWG54YJUnd
 EJRxrXMvFP+1tByIKzBgfMR4VwRDfbXGlazHQfb8MHNqK8PJdXD8Q17BfIAfDhyCusMf5bz0hWp
 va92SHI41VVSQmHLwkQvFvJwJh8i155IumMk/VrAZuqClwIlip61PW2dc4NEOmrVB+ssyM+/Xys
 VTxmWQkuIlHzZTK/KN6ihn4hb6MO+MdlxWJcoNsvE5Eqi5jhnSeq0lbiOCJG0evy2a6g3BVTbEf
 b4dTF9FWOowgy+hnDuA==
X-Proofpoint-ORIG-GUID: 9UaavklhFwZGZ8JUH0LXVAePb7ClRsXN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1ti0yZilmVxw
 4R5jcw6CMjFvjLcEoAhgVdgay+3X5A5zRVlPD9J2G6YEoHfXT2ZNbMdNNN8NYzDuB24wvDQV6zh
 sU5KEUlpq/9gMaUZAl886VC7Her2l88=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110060

On Fri, Dec 11, 2026 at 3:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> > Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> > is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> > and the CCU output mux must select the CCI before any transfer can
> > take place.
>
> [...]
>
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,nord-cci
> > +    then:
> > +      properties:
> > +        clocks:
> > +          items:
> > +            - description: Camera subsystem top AHB clock, needed by t=
he CCI
> > +                register interface and to access the CCU output mux
> > +            - description: CCI core clock
> > +            - description: AHB clock of the CCU wrapper the CCI sits i=
n
>
> It's sort of my fault for not paying more attention to this discussion
> earlier, but I wasn't aware that skipping CCU impacts bindings.
>
> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
> the "CCU wrapper".
>
> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
> AFTER all the CCIs' address ranges..
>
> Then, CCU and CCI are mutually exclusive, but in my reading of the
> doc there is a usecase (gpio control) that the legacy CCI is still
> useful for.. do we know if that is consumed anywhere in the real
> world?

As far as I understand, CCU is a QUP-like controller with additional
features for specific automotive use cases. It's not intended to be a
successor of CCI, but rather as a temporary solution until those
hardware features eventually make their way into CCI hw/design. There
is no plan for an upstream CCU driver, so CCI is what should be used
in mainline, it's a bit unfortunate though that this is not the
default config/routing.

Regards,
Loic
