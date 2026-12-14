Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260866;
	b=A0ER0jJjx5eQ76en5cB2Zk7cGhNaWMy3A6x8R5bD78SsA3sij5lbrlKiAY+iE1PWUX7/
	 1haNeYhN7e3wFEunPLz4L2n8BSPqEnJzD+pCuC8GU7kbcLBoAuhlYYH8y9Se7PSBxpx98
	 nRTLG9lwfjGuSiIRHKu8jF209vMsE2/xxlin4jmmY7BBJClHEIu5qfZ9Qqn+WVCxZlJDO
	 NH8ktjBFCprC+r7QYcflpg4zYndz5q+70FM4YY6YQuVF14Jz/nQ/t5GPxWAS/+MZjMeCy
	 DhBognPIJOvqNrn+YeXMfdLJPcbcIsgsS+k5bvpWoCdFWC8tC/YkbM+DNihvezlUQzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
	b=UZ7eiajfNt0KNPFMr18y6Eo3v9Bt1MBFldVc2Z16m4LI1NYtMNMlQXNsj5EfxHP+Jpnw
	 sIW4PqTEJalu1CJ5OiNP23haNB22gYifJXizTekbX60GpYR9TQxCo4Mwn18PWxyXzDzht
	 7GtbINT9hYpcTtT6EzSiKvkI+QYQxUb0mfRXk4ScWAcdAFZoS4ljNjvhMj6By7ed6SFsl
	 lzaDebsKvH4z92qgm8+tFO7NhTAqHarPoQOyTr94EE+WfKmTAIwRmF0m97ZX/aYPCBWx8
	 mx0feXNSRPOfYgkdvl3K/YjbvKivw0A4EPZ5vMkgOfoBbFHdydHAlIPPXa6lT48v79g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733AE606A338
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733AE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvcq1132232
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 15:07:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=; b=VErA41rbpINacFpC
	A3j9CpCP1chO39Op+El4sp3CFUeE6XlmfGjVv+QEaP3srF60oKOx9bP2QYgVywzp
	6rWQvMPgy0oZkTCdUal7jdsMmegD4q0nCfstcdwuyMLzfM0a7CFMJg4Rz4ejWLID
	ND55DE+GL2zIHlR5Gl9q/3HZXtE83i+9UujAvEE+NtPGvGgqTdqn58STbGiyN720
	4au4ygwRhpbJAoCwJNgSwGlaEswTX3Ws64BQ514obXIekltYjk6NPWCLUTIqCuFu
	6h1/E59gDKfbwVweHD6gs+JUgGOrcOgCKfd2PlN3i0yFVha6hfAG032RG638B+Q4
	jL78Mg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphefr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 15:07:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso829236685a.2
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 07:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260864; cv=none;
        d=google.com; s=arc-20260327;
        b=VxCLZTRLqVJh9VlR4qI+U4jl9oew4/+vXurcNnzmyHRbP0pVhKW7/7mublLVp+ISc5
         ttIfJexs/YcLNc94oLHhYexV4IdGqBW7WxBMEgi9QjMqnOTfye6SLMgs6bSHxqlTU0z8
         5ycPeCBKeF72O0cx5qmXPLPc5l+/5Iq0PNfvkRCwABUnv50jfXVY6j0vz+Q3tz7Q55Ep
         OyMPi6N1YTz3oD7B0jzf5+kdDe7s4yd906VE46BWycALWhMEPvaNtUsNxefGPEU4yp0O
         iRtcxmTK88H3RzUdz7+jtfC653O3ir/DoGSnAo5LjO5JoKbhSz+XngHIe2btPzG+COiz
         x77w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        fh=4vKW6sJWXLQNXDNF6UG+ogLTMH/b2ySSoJ3t6TWgXC0=;
        b=a0xBLTM5fKju+8pcqx9Aj0ev0+0U5esYESktnJrgnB8rvOBnKr0HoW93UD5K2DLeKK
         2nUOFx5b6yP7JFvOiQfTbhBMpfMkKwnLnlVNKPIgvvOTQn3jux2rNbeg7t2q29s5i8wU
         oueuUrOc3CvVI8h6qA+bBxL0TyBqcrOfgWu3oOyPugiUVIHwLcA9mhA4LE/nVggqTWSe
         ewWi8ElS9ELs87fPd1PRjclP47RuWk85AUr68Rym8239aM7O7TxucQraEM4bupzJ3ceb
         HuWBeF/RyfD3HQw4P+oiJobXkssaH8nkcMeW/BCQyCqFM2FB8wOUHIfFcJuqpOf3hZLJ
         8Vag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260864; x=1797865664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=BQgxBlJzym4VUau/68fpcL3+uLG9Y8m94Tf7dPJVPt/bfnxr+6TidSaJa9bqM0aXpa
         Sb5zliEuMWk6xRK07ap3/YQQEGPGEThhBafXGN5Q1JumFrBy+7po/wbtmw/3bsbGRpl8
         bQexi3tNXCiD/SpIJqWJJPDiqrLVcby8c3N1XpWZ60fCO9fTIu2tIjVH4wBNhVT5pz0o
         HcY+J1eG++pSuxKWF1ZrjQYDGZbmcGA+pzwgW6GUzfBuo/KQBeAX8e6CqS5TqO1rbF9d
         ksJzIAihy+EzJUXH1lTpopD89swzu4jDYUWIQpq6G6s568Ot9ufNf8SM8h4jEewhkf3K
         xI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260864; x=1797865664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=a0+JVQ0sFYK6aGoMO35uXMPEB7UGYH93J3yqXCs9/nkiDh7LYmvVsDWu9eaz/QRWRH
         jptOH70weZtoYZa9Fy7hc0/CE9rX9F0coKjBKaPCZ7YAiqEyhxxkBBkDauuhU7SZ/S7l
         ONZ3uBkKxI0FJ4EMy8t8NMDicU7WI+8rJsUIRRd7EFmkCirzjwuGVYQ7iQl0bRjQ5Ufj
         12EA59tStkwDj5xm0ha8aCQ6qKl9Yw/FjvrEa5Q8Nl0NIBSFpNR7M44PE/Vu7EM4QoaE
         A2KtjsOk960XFvSv8RHu+SvZrca35FrCO6HOi1Uxg9jU8u4fBKLwPROaJ7BwqejV6E0t
         4HeA==
X-Forwarded-Encrypted: i=1; AL+hErFHQ77PlNjGJE4coSliauFRwViizqbAUuLTozs9veRB9qZRoXQ7BWw6Z4zLMNGnO8NytJlVz2zF3Yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A/nXopb60KUKaharK3/BFOo7tCuk3qJGHdMWS9R33OjO8Xl7P
	X3EB5TjG3/ZxYe9qny+F1eVsiLYi/HYKk2nwdzQGwZnLoQxAzP6X+h9xLam6WypOcr4P2MNnJ4H
	9OyoZmXAXBIq5T1Mn0nXnzVJpZ/HCpOIg5mRXmv+XWlMUxrG/ILGs03Vp9/sqMNn4GdetKKxalC
	M6SIN7xnBPnSxdZut3LlCoCuzsZyaNhAN31oTiCTmZ8vL556C8F3XRSQ==
X-Gm-Gg: AZFdTZdfw9PqzdVIxrk25U4U08kXsVIgaox5ZrhDGX99y45iTyY7fs45oL5cLvVsY9b
	A08SBDbf05EdXtPyqilrN2DSEbX+X9VuQcKCShPvrXdSM5x2IS+QMj2hR1Sf5vdsbk8S50VA2zO
	2U3Vq5P/AftpAU3lv5FYfQy43MO+MLGdWlvQpjbm1q6KHehwEzFkVOFz9LdQSxK2/K8bjC19mm2
	jvSHDJoqLdVZ95YbmPfj1FOLpkv68ZucjPhHHUQiKEcLyWsNcjUj7L39hXYwST/42/IPh3WYqGL
	1xPOsQ96CTF9QlRk0g3gSgzQL+8mTR/4v0WXs24=
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id af79cd13be357-94afdf4e48fmr1375211485a.76.1797260863888;
        Mon, 14 Dec 2026 07:07:43 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id
 af79cd13be357-94afdf4e48fmr1375202485a.76.1797260863251; Mon, 14 Dec 2026
 07:07:43 -0800 (PST)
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
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com> <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
In-Reply-To: <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:07:32 +0100
X-Gm-Features: Aa3M54o6Fyku4370lR7uOn7sw45G-vTmJWzn_gMIAYQkjeRh5u8qdQ9K4wHhiJs
Message-ID: <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX1mrBBNX4p8HV
 in395Ai0tt0Scii+CAhgSg+yqYiuNF6aZ0ZPFFzNbzBfFLrsPu9q8DT+VJSgyXJ+OXbeeiQnq2/
 8gqxnjSeJUqyQnug52HmcQ9Wtd8RMLtxXlDOIWE9rFMe/uuTP8H1U+oT7pDdtIIcjt/FFxouh+S
 Ad3RnU+aQ7qMQKrSsCsTrwU7TTAtlAyaG+otLI1sTbLZfumyaBqov/dF83Ag4KHOn7qALHaNj9E
 1RsZEAKAIle7WJlpy0XTaueWU3+tJyNQjoA6fk5YQJx5gfpnD3fHeaaK7S8TgCFdsDwTF1je5wh
 nmfVXtkEL69tOkjyn8zP0CPol+F3lMNLzDnD6fijCNfco13eqcrm0zMPgiG/7c70Iz2r2MpKcS+
 2oW67lsV2qgU2Li6EGPxtJy6EerVWABbckvFP5DKDxvatfVET65E2dyOB5KpUdgVL1p1BCyl0t+
 2EEDfx1MEDigySsIkQQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200640 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=w09-py6kLq4Hnh9PzwEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 4zCAkqTNd-YjOcVSfNK8r9uAtAiY8ope
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2sDxXkFRhOFi
 YC0mjhkpAZVg2+AdQvzRAGRJ/Abx+Zm/6gCZ6b65KgcUWM8pfY+ZUIWUpfElm2Wj6mJ+HKFkfie
 9I4GJ0pYauL7PfgE8/BKZ4DNiy8oYd0=
X-Proofpoint-GUID: 4zCAkqTNd-YjOcVSfNK8r9uAtAiY8ope
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

Hi Vijay,

On Mon, Dec 14, 2026 at 2:52=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/11/2026 6:16 AM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >   1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >   static void cci_remove(struct platform_device *pdev)
> >   {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
> Just to understand the history here, was this path never functional, or
> were we simply relying on the autosuspend delay keeping the controller
> powered until cci_halt() wrote CCI_HALT_REQ?
>
> The commit message describes the outcome as a halt timeout, but on some
> Qualcomm SoCs an unclocked register access raises a NoC error rather
> than being silently dropped, which can bring the system down. Did you
> observe only the "CCI halt timeout" message on unbind, or also a NOC
> error/crash?

It's because of autosuspend, if you set the delay to 0 you'll hit the
issue. If you look at generic __device_release_driver() function
you'll see that there is some runtime-pm toggling/logic happening
before device removal, with large enough autosuspend, this means that
the device is still non-suspended during cci_remove.

And correct, it causes a platform hang, and watchdog timeout for me.

> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >   }
> >
> >   static const struct cci_data cci_v1_data =3D {
> >
> Thanks,
> Vijay.
