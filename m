Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811384;
	b=V1zmmIGnZVMYb2frGxkSFCgzn+2VBqVy7LmHxECTLwJ73zhyR03OIdH5Ly0MVcYC59n0
	 5HoOUrMMXTRYC6puMRiJLdVi/n4KnGU1byWisfBwONejm7QNjTHQOXeu2VVRFA0VQxykS
	 MaesBM1lOk6Vm/gHhB8NYVbi1MOm3jUo7850K09EyBNFw8rCZqymYRNokmiTqXBVmC8Hq
	 3RLpjS0TZFdJp+BwCRD25ktQgGQJakw4++fXH2svY+gV7kaOOm7me07clOKWZ7cpx8w0o
	 mouaYOzHNRseoLS15D2KPocQiXDK188fGXo9VLHDJ8mzLXqqsEQkPlFSUnZsTlx1+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
	b=p2LGPYN5eunJNXHBYMFnDlHcnvaMFaJFUCt6Im5mQmWc9tJJLwqJdg78AlWmZ4YjD53o
	 o4tedh2QnVdA9dQa7hb1i5iJHalEqlgCD1bQKAXr7agYt4uzKTtUW/HnZ6lK2rCTzRObR
	 chN0usOauYe+vB0gbll+tKpGFCS87chDs4IxyilG/eSKlbMxpeE0bXC7DIH3mmoy6/OFw
	 C0IUprDWJvFWrW6Djw6AncCYVI7YUsx7qhEMeNjmUdOswyJE1ssQnUyjsa973ajnwOQtZ
	 KsM5n22JxXZ6LCo26kCi5eel2cAEDdfQYGjq98dqkrNBua9SwsGgBXk1/hzhI2t3DBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi+RkvXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CampycQG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEEF606A33F
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 10:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEEF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi+RkvXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CampycQG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a8851842181
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 10:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=; b=Gi+RkvXYPbRRGY4F
	iD8xekimtmBlKj9LVjjZjD9bRz5Ug4klasvT41zGdC1iItlQ23dmN4gE46+qSd0Q
	W2jqFiHbG0coV/4tmkJRb+AMOF3OLwh3EWgTaTJYfbwOzwGcMl+pRnBH4pQYk6ND
	OGmqWrvUhF3+GJFFHIOZ1NG54bDwuIouuxAjb2vPxIiRQ0D714yRclvnV+B+42r2
	z8P/46jsEDUzZ9bTUvTbdXsIwsv1nU15SY1xzJzIzT7D4G4eWAYJUQoonsMNj3NZ
	0JfFCQnsDkUXU/FbERxGxfySdCSAbHr+z1IyU4jbh2FmWlmPdWIo38rDr9otKpqf
	GjN/8Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchpkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 10:16:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso2200549c88.0
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 02:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811381; x=1797416181; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
        b=CampycQGQcMvCR5wSx5fHs5vYjh3n7bkb2hQNJt9XrgL7EbzWuh3PWGlJaz8LciTPe
         0G58z8XyumN662Dmeb1NqEpR3HQ8pY06yC8nl1b7fWMD6yjCmRhMi1/CBZe6BxIBs05J
         HcTjdkc6TtaLn8VGsh76hJf0Rm0eT44pPnbxmGC2394y+d2tssK9dF771IYpErxH5PgZ
         jp0W38FiQljO2zMtUg2OxYvb1qh9GkyrPrDk7ZIictC5cnPJ+lgTM+r2thUN5CIkQoWc
         UJ9L9goYO55gJ2GVJAvBxyJdHXzQA+1LGC1FlXJWB3EfnrskEvio8JomrA52h51fp6Jn
         5wvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811381; x=1797416181;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
        b=hZTk39T13N2jRKhS1zT04t8ACgqdoLuZLW40K5TjCiNaToSO/t4CYbJ2CJj6H48Hgv
         /WzRsSaiReqRYSBAB7OqNuwlirDFce04hMw+hFdP5cvVrUlrrKeBC0Qq5+FZfRv0aRxA
         5AXc9az2viSVjc3mKwmoneOPT/1Drg64OgAD4b9mR5De2q7SVGsF7D0AhhQrgoYZ5gIz
         ZBJkHZG+hQJsA8AMMDs58dLMlxC8x9TWvD5/htzuJ20s5TshegOPIlcd7Zrv5bOCih+D
         3qspgjc30ZG2WJw0HO6c3LY6PZI/KVo4H3pvPStqu6/ypZtdg5TTN/258zpPIhEEsuDS
         Z3qw==
X-Forwarded-Encrypted: i=1; AL+hErEsH5N5DsuF1uVYEANeUU9M/tdYb6H9pqmA/7sUsouqaS+DF6/iQSwVl9aTe1CnLmkHr1Da4+CBUrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EHtCP9/IjnNkxIuadY5cy5HV5ccNB7ry/gPLmmlF0blKNOBB0
	Dg6owEoPfa9kIN4yppYnEwM6kCKD1+bN8RzDId934oLxhBeLYANvz1cpalxu//APizrEWBiG/0Z
	EmtStKquL4wLVUwFj89V3j5DQsta46sPuvmG3hDVAok52bITL/Rxe7ZprfWD/ups=
X-Gm-Gg: AZFdTZdHD5e87Z3fcZdlle4H0LZN53gWRPF+9EnIkC6k8wP2z3GT5q/TaYON4mOQwIL
	kAnuVMLddhRXco8+Pae8TVgBdsZl6UoxWGTv2S94bid6pnjDn7FwKY/1WWYNmUHvJT0LhvMpqAu
	PTd1TwRmUpo+jVE7D/ucEW1isbY8+OgXaCfnPtc1FwTS32vV9WIe1OQ32bmEy3UY0qUTTNrGsGL
	685GXvmz1S2iTSSJBXPvr1vPdIjNNKT1Afidx32MGkGw9ilEje8MAXSvaW9lAw1BOUAcOq88Xic
	b8HZA2KE0n6/0EQzhQfUTyq85594psMA1ezNBZg7AghrRtP3fNnYfHazj09QwwUEzis0nLDkxn/
	HqoUEpjTezXlRlBjd/qhIMdCQVz5fXZ6zZRlYl8pcYsyAuVd/axmy5tds1JeUGLBnyI1q5Tlfy2
	HGGueFBYfNbr74S4fjDucIZ79VR4u/adDeRFJ6I3giCAvSfNW9FJB9+1dKB/yTnq9/nY64tUjIf
	LqW7Q==
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr1788053c88.23.1796811381175;
        Wed, 09 Dec 2026 02:16:21 -0800 (PST)
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr1788036c88.23.1796811380633;
        Wed, 09 Dec 2026 02:16:20 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6734896c88.15.2026.12.09.02.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:16:20 -0800 (PST)
Date: Wed, 9 Dec 2026 15:46:14 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>, andersson@kernel.org
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] i2c: qcom-geni: Allow minor deviation in clock rate for
 clock map selection
Message-ID: <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
 <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: OeRBy6fWjDHRg7-f-sdB7FCGscEXJ05j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX80RtgiyFWNsh
 E0QkHHmc/BXgW5Z5fGbRTqF9I0hD+5hrNEpWqxZoyMwW9v0kdn2ui5JFSdcNOzd2lDfyq0KepOf
 fyAAZ3beQ8E+WdXsfmLqrWp0tTShUwA=
X-Proofpoint-GUID: OeRBy6fWjDHRg7-f-sdB7FCGscEXJ05j
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b192a76 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=BR6FUqtiZ8ocD0pw8DQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX/iq2VvynCLWf
 noD2MGsfDg/cHSoHB57yBttk/RaJR47rw8Kd6+B51FLmok+xZmEU/8B+lJEEiVJ/wY4plLEXDcx
 CAON8E8nV6Uts/Zg944WbT0lyiaAsChaB++ovxOce9t9lAVt1Uj/O2SkH3W9K1hMZJSQFZf8ocV
 +PbFaHshQNSg+G0IOReqCLKEZuwtP7TuXQCiP6FMaAfBgkohYYoC5VOXWd6K1KcizUczn8YVlWE
 bJAJ4hJeBnC7VPO80SJD0RCMhfG7PKwnCIz7oqC0JnpwVIaKCtatWMrWOwm0zt1y7MmGZE/oJMw
 P+k66GG0CiA0FkSN/p7ZMPWDXAtd3HnuAnuw4bw4IDzePR+xsSf9cJPJT/Fs6/Fm8GkvgjMqLk2
 lOIPAYm3WC3kvqMO0wSbHHXplx13IHvBkPZQwGlNKXJ3jeXdR+AGu9Ja+KpN3WJ5f/54kOokkoe
 oYeGg5y3ARBHp4tBNEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090037

On Wed, Dec 09, 2026 at 03:06:13PM +0530, Mukesh Savaliya wrote:
>
>
> On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
> > On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
> > >
> > > On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
> > > > gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
> > > > This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
> > > > fail, and the requested frequency is assumed as 19.2MHz.
> > > >
> > > > To avoid this allow for a +/- delta in the rate comparison.
> > >
> > > By How much ?
> >
> > In my case it was '1' (i.e. 31999999 Hz).
> >
> It should still pick up nearest one right ? which is 32MHz.

The clock API doesn't pick the rate. It calculates based on the input rate
and dividers. In this case it is clk_rcg2_ops -> .recalc_rate ->
clk_rcg2_recalc_rate -> __clk_rcg2_recalc_rate -> calc_rate. This API gets
the divider values from the registers and does the calculation. Since these
are handled as integers we get these kind of +/- delta.

> This 1Hz can be an obvious measurement issue also OR deviation too.

As I understand, there is no measurement just calculation. The calc_rate()
function uses the mult_frac() kernel macro which says

	/* Calculate "x * n / d" without unnecessary overflow or loss of precision. */

> And more is possible.

LLM says:-

❯ What is the maximum error that can happen with the mult_frac macro in
include/linux/math.h

  Searched for 1 pattern

● The macro's rounding error is less than 1, and the result is the exact
truncated value. The one way it can be badly wrong is overflow.

  Rounding. mult_frac() is at include/linux/math.h:120. Write x = q·d + r,
with q = x/d and r = x%d. The macro returns q*n + (r*n)/d.

  - x·n/d = q·n + r·n/d exactly.
  - q·n is an integer, so the only truncation is the single division
    (r*n)/d.
  - The result therefore equals trunc(x*n/d), which is what you'd get from
    an infinitely wide multiply and one divide.
  - It also holds for negative operands. q·n and r·n/d always have the same
    sign, so the truncations never fight each other.

  So it never loses any precision beyond the final division, and the error
against the true rational value is (d-1)/d of one unit at most. For
integers that is strictly less than 1, and the result is never off by even
1 from floor or trunc of the true value. The plain x * n / d has the same
rounding. It just
  overflows far sooner.

  Overflow, which is the real limit. All arithmetic is done in typeof(x),
so the error is only bounded when the intermediates fit in that type.

  - q * n must fit. That holds whenever the true result x·n/d fits, since
    q·n ≤ x·n/d.
  - r * n must fit. Since r < d, this requires roughly (d-1) * n <
    TYPE_MAX. This is the usual way it breaks. For example, with a u32 x
and n and d around 2^20, r*n can reach about 2^40 and silently wraps. The
error is then unbounded.

  Two further catches:
  - The type comes from x alone. If x is u32 and n is a wider type, r * n_
    is promoted and q * n_ is computed in the wider type. But the result is
assigned back to a typeof(x) value, so it can truncate.
  - If x is int and n is unsigned, the usual conversions turn r unsigned,
    and a negative x gives garbage.

  For a 32-bit x, pass a 64-bit x (cast it, or use mul_u64_u32_div()) when
(d-1)*n can exceed 2^32.

> Should this be fixed by clock API ?

Bjorn, can you advice on how to proceed?

Thanks
Varada

