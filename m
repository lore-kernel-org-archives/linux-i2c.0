Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585105;
	b=Rb0PZv6E6FUqNlQ402YtOYsXHqIoidDN6r+3Ciw2iGz747VQXT9Wy4LJoMQ3kf1glNbs
	 XD6rKv3ZPjcjKLqvgQnD411SPD29d25fOXnFJ4tXNUOvuiFZo3HoPAIogBq1DoWTGyl4O
	 Ybou7q6gMqcK09hMW/9igjnjSU7hoBjBBLiCgK3S2ROqR9ygaZhziWXaioD92iaoxgQi8
	 +XkvxwAzfXGjaz+/MzubJ1dy+0G89IGTBdSm/K1Hv8r6KhDX+dJkO5u2Pwt3cSacwoL35
	 zwMJC8Jf3S1Ov0MzoU4Hwz9tMQOJtT4Z5s2T1cKiPo0yrFyFjpXAxhEOmNBc98t9zIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
	b=N1DG06LX79K8G2E1Mv0ojs4q/cfK70WzW1yla1t/UyupaD9ms+naKVymUfJpjYbZz+sX
	 TiypUrZxuTbYbUVrrHFVYYKbljfgPocn2Jfuhp4vLv9zCPxytXwfe5quOZPzWlGyiL0zP
	 kIKsWpGJ+inmzPChMkuNgz+jJtvqT21zarwg6dNjN6+FxP/rjb8fYEmiqigss6SvM4rLy
	 s4cZRLynh/ok5MF/J0UNhSi/GqUkTPgH6jUpOYH9IQRM/GmL9ZnFfZVcvFxhd4mqHz0Rt
	 RYXyppGrJSGRKHowh7hs5tfsOclJpa5hHyqq/9g+aLjxTJcICkkZK4CvmGwSUk33gIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/ZKaVvl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F12606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 09:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/ZKaVvl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsRO1844289
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=; b=e3qNY2TN0RWaucXN
	tfSVdXJifmaNVlKlpv5gefqNVpprcVY9PlDxvJo24DviUmuy6zYl30txn8xOB0Ru
	6bvRodxyO4dlZKAVcQjcr8bWyNnudywcuUQZA0fs8r6YCqHCld0owyx1WTC6GWB6
	aLkD3Cbr0Bs9sA9gmy0ox9VS1pgAisyv72jtTcRMQy08SnSKUAud/XQtrsudGgoK
	XncMK1gGnmYyWxja6H3BbZD7IbP5y0hmBvjCLAQoexH0p/KVJnyPiWjGEiGwlPZv
	+ANlE745LjsndgFDrJQE1S997b2bS9936O+TW1+xiB9xIII5ta9zutSnIVHaK6eW
	XvMkKw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0pfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso100020985a.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 01:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585103; cv=none;
        d=google.com; s=arc-20260327;
        b=HIKUg1mw6rsPZCaGkPBFT3eZP6fDiOb8kTK8XP+Ynax95hFjylM/g02vEb9aIREYX1
         UWpqI1YGhRmtFzXT9zf92POn4IfuFL+VxLxTpyzu7/vcf564vfXjwt69W9QA777BCvYx
         ZPTzCTtTeqo14yOYRLEtsQztFGdRme/a5bTQzWcgICJ49JwADajnyYR1Axr+0pyhFVdF
         teSllzYRTGZAC8nq6ivnmWVC8jAKTBfWUfqBTTLLlSVTO5/wSGe7+3UKb2TBDLAMh6Ig
         XglP3sH7/MFAfQ7nUtFxG0QB9+SgBuvChLufpYss8UNSAja7AITOZpDH8+1TKr+5aNnF
         lEEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        fh=kpuNw1cwGvsN9AsIpYzoPh6tZMQ4fnHguyyDZt0gLAw=;
        b=Y2WkouTNIkZjS2MUZBYVzfuvM5vut/aFm1nI4D9piTspmet1dHdltmTERlb7DqK1vk
         n3FaSDzTpr5J2RkhkvfuQqGUthQ68gsZ2CjOBd9+rZKrsTqF7ha+xFgcWo5BkE3Dmgk+
         MdaCoPoLFJmi67q5apDWTzExKK1vQqU7PYTcdJ9Kh7MWyFMuAUjGIJIUPpDnafDq/J6m
         N6dMZ0LTGYQxr5NVFUhxL5fLBQK4ZGLNc9JLP+GcbwjPvibXtywgbWshMC/MrSbC8qj8
         OMaaNuawmRqZh5tWSAJ1Mmm67OBCyuew+Js++h0Buxr95YxXrXuzOP/Sax9FRgtzfwma
         +X5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585103; x=1798189903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=N/ZKaVvlWurwTMiBzqaKwC4ftb4tj8SK+8oq/Q4kiUdLm65H+I8j2G1S3/Hc6OOZcC
         ZhdQwaAUIiAXNsYvQ5EPKyXEQwFd0EuDRHNLSbyqrtzC2XBWwn8xDb4YruQCYmSFMSSi
         DTyzXK1CjWLQwVqcNcJuvPDlZuQP0A0eKF1+WglvKdQVsyTc3QryWdQlqzyygwg+CYTh
         9ciznLtkeLmNKpcpZfBttdMj+W3kjJyu66VtY9UhOUHjL5A1ygbCU7N4RLqMBtyj28uO
         0TYYQF5gLiCdWy7wzUjDwNNPtDpMoD1iZvcCwluiBoGwIcIcmO2uyvNrJyVw4cXoI/p1
         T8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585103; x=1798189903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=ipRrMR2FU+rJp+oM3eK4MhxuJ3jTUatCJuYArJKZa5swreYFKG4Fkl44vhrtx2ITbt
         qrW+4pSEHzZ4ESVmJ/j9AkDM1OjGPGVgdHL3e23OTUKjfQRvAYz42O2/cGVuknR556Jn
         gr/O1I4FoIaVktkqonk9nmrAcK2fHe6FfYxH0ozIOqvWOPItEy9c2oX4y3wEs6vtuzN3
         w2H5X22l1/Blf9UX1L04SuReagk49ZQZXwdlv4OEsBxKh40R1t49bmpAeey5UBM/+0Xd
         xn33vqpV7/l78E5FhPzDTzzgHRFW5PZZPMqtzJc8CRR+fz+BlhLUuyp1eVxOYJV/dZq5
         fnAQ==
X-Forwarded-Encrypted: i=1; AL+hErEWdxd9qoKpw10tgKscvG6rcuYsFR7Q+1Qm1+I27qlrhaRz6thK8TLPMr6qjlgsqYCWOynRtqNd2Vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8e37ojKgJSVIjcf0w8wXxe9aPU0f1irs751yA5DjtB6pBBeM+
	Wx855g/mHAzNs7b54TkY+VwSR3AOpxVWYQ+Da3i+7bSy6D46w2HaIVSwx04kidm3tlkjvwPxK43
	WZKTc487zmK5Mj6582t3KUTztxwsHGqSSzqOQ6OwNP2FTFgitfl2Gera1AeFrQ0/4KWGIFhBuIE
	pzvaXwoI/CSeQq5rCkf20MEMJcBTQSUlzzHrsWSg==
X-Gm-Gg: AZFdTZeuVOUphPN0le//Dj1tZCBOWj0kaz42ymNcng48KGErLBaIyeBXhSwE5438zMn
	lhmuyPRhlqU2q+NV7Id36IvCYyFC7GdkU3nOhgH+Q1p0JlWWZ6uzg9hHUfD7DxPAeiqB65aJnFk
	ycDVnbQdyrnPEWojOK2foZzcc0ikjg8jwc4MVKEPriF7ICdzXQWKeIWBr8FhTuV+Nfm945O2MM0
	h9IACq9ccTMpUQzHfzp/hRhMe4aveBhbaRLxke6i/VRmtYgMe9UWMAKHNEKjOxCpAqlcO1L3i5G
	POTRq4LCq94G85g3Tnqf1av2WzKEYA21/qqGJ+4=
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id af79cd13be357-94f13843517mr874006085a.35.1797585103416;
        Fri, 18 Dec 2026 01:11:43 -0800 (PST)
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-94f13843517mr874003985a.35.1797585103043; Fri, 18 Dec 2026
 01:11:43 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com> <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
In-Reply-To: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:11:32 +0100
X-Gm-Features: Aa3M54oSbsWVxYBHgi_qpUAPg1GmwRx-PlIz0MyDSScyby7Phs25cxvSGx_95aU
Message-ID: <CAFEp6-1s2Wuv70oKCyOnDhFNvdKTWwJMPVV=fd2DGUtD37ao7g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: p0yJAK2VsZHmir8-wc_JVJ4075Zir-mW
X-Proofpoint-ORIG-GUID: p0yJAK2VsZHmir8-wc_JVJ4075Zir-mW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX87mJiQkEOM5+
 r5rdP4UhIHSfoPEgJy1i7H3LS1Umbqa4/lZm0F5Xp0UALis2HoprWJbyGHxNEFMvt7wQNJcoWhL
 1k0UG/G2oUEjIC8vTphE8iZ0dZ9tPgcgqwQDJkypVJ3yYvI2ITUimci0SkzQhsM8omUtHNGREZH
 3sjnupBYStgoDjYJ3xNexv9/krlhoGHPyQuyGgDA/jUJbMPcjU8JgtjFuhuxtr2hfKA7HrV9cPe
 2coco7y7nripjPs06vG3GBvhH3fhB3Q22Oep++bLklx5nFPS8qvyTwMrcs+SGvdHG5gKKBpgk8Q
 c9mLmGAjD3pFWV1IlTBeK8NSlMKzLMBvC34vw8/TZzyGfLuOqWhcxVE2fGjMyOFxVX2HQTkPzJf
 kRQbUKzc1O4awrqksxlJEe1lsEAh3E13A/ZkhNU1Mivl2zimu2Moa7u0B/LknlCSB9wbyL0O/Zj
 ZWzRIUeNYoOVOpQS5Fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX0f042xlSV739
 q7pZJKzMAwX0D8Q48VJJp8wRYUecPfTjsdLNRpv6KNL+dQb5WYgHQv9BZCW4Ws3PWMM0eB/rT9l
 c1FOsEqdeZqMX5N9z9HJN/+UdCCc220=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f8d0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=kFkW_AfBTX3Hh4MCa-AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Hi Vlad,

On Wed, Dec 16, 2026 at 9:58=E2=80=AFPM Vladimir Zapolskiy
<vladimir.zapolskiy@linaro.org> wrote:
>
> On 12/11/26 16:16, Loic Poulain wrote:
> >  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned=
 by
> > runtime PM: the device is marked active while they are on, and the devr=
es
> > cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> > the device synchronously and so disables the clocks. The error_i2c path
> > therefore has nothing left to undo and must not fall through the clk
> > disabling.
> >
> > With CONFIG_PM=3Dn there is no such cleanup, as
> > devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks sta=
y
> > on for the lifetime of the device, so the error path still has to disab=
le
> > them itself.
> >
> > Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
> >   1 file changed, 8 insertions(+)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a04=
28b9c3090481e8436 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /*
> > +      * Runtime PM owns the clocks from here on and releases them from=
 its
> > +      * devres cleanup, unless runtime PM is not built in.
> > +      */
> > +     if (IS_ENABLED(CONFIG_PM))
> > +             return ret;
> > +
> >   disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
>
> This change has a conflict with the other change:
> * https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qual=
comm.com/
>
> What is important, it is not just another merge conflict, under the regul=
ar
> CONFIG_PM=3Dy situation devm_free_irq() from v9 1/7 above will be skipped=
, and
> unlikely this has been intended.
>
> I'd recommend to join two changesets into one to exclude the resulting ne=
w error
> coming from two fixes.

Good point, I will join them in a v10.

Thanks,
Loic
