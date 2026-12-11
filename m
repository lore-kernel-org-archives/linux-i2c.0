Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981508;
	b=C2vn2UeuMcoeHL4BcqHgb4H7jAQmRKktxkPWFIW7VbgLsToTKM2BByes9WCVr0o4pJAN
	 5Ydd+YGbxSwdBshmdvHyb5u4irad2ajjfzIGqPE8Ui6ltTCaVNEtpR7JFvELuGDHBmIq5
	 sS23mxMX58GKHrtjU6iAFEpYiXX8TpKtT86zIZSk749+ex/wcbVf1OYklwk+5ao17OPDO
	 AbLO76fmD0DQtmEYn08PB8aFRSGcS982NLxI2ui0Oqz1uHZ+LiJgSTwsIVWG8rUJ0g60l
	 KItcEFQNf6X0BupRw8RUTk1WscOeUfrMmVS5bs40Q6geZ6Jz76blLlSSFMEXMog6wDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
	b=kEW+szdHcMlKb6bIMM4+L5xhpCb04mpP00ZfM4HTC6uUNgMfYOFnZxac8pPh0SdQ5cjb
	 LAAUA2BMabyADSu5Ky/nd2bVAFbHRNk457XN3bO5J+NhMpFCHY09NqxEz93qOPb9A/vXP
	 ae3uMOqrcLEEeUZihF4sYVfaQA72fZ6FULO7tBXW5RikPN72zX3WIjsWkxmoGla/Z/1el
	 h6IdAK2u4ajimHz4xsIJUet3X4HvjkbM2eyu+eg2xsxg1NAcriqWH90beeTjb6AEMShTf
	 RAeP8y1EnkBSDtmZZ+qjBw36RHeTInqFKtNwahrV8wiPfsRnf0xoD7SQx6+fCdpOD/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KEKDHCy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8685F606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8685F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KEKDHCy/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSLj3405980
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=; b=YjR6GNkY/dp31vtB
	GbTySVKB1zt/QGriOFREA9GG8MtCOJCRvTRN/QM8zcPAflev+SzqYc46jCEO9bCQ
	fgo4iuSOxzwj/KzuZDEKiaUW2eEB737gqsMSgspNwWcocn753eo2AVHWEKD2JfCg
	F8CTeCIq0oqRAm8fMMecItw/sk0m5t4QdA2GmQ87WYhfovmLj4hwzsTh0UHVHIlq
	5a1s+ebk15NBvVevi/ukkRf2UNiiEqBYAat+VBzBE/V1gj+T5BW+qqzVS+Wzf7zl
	U8UHe4nCnluvYpdIWXxgZEltlVGao7K912hdBS6OQXi4aA4MlpJ6ru6RtPv3oX74
	WH5muA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9wmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:31:47 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923e2003705so6864836d6.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 01:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981507; cv=none;
        d=google.com; s=arc-20260327;
        b=foYzaehRm6F0ZaI+Rfk4VRHr13sbO99FODe5GL9J1nmrkNg+6lUOG59d0M2KIeeZWp
         TzOHhfYhJaz0gkwIMV3YDuQjZtbsa6ZJF8poXxQq1p9D/Ur8kEfYmRLxsYu35wlmyTtt
         fN5GrdaGO4R2WcjSnUtTqYcaO48SURx1Heq17xOf601pImDWvyKvk1zfdRrMnRldn7+p
         1tErN0835JiYDD86CD7lnQPNDl8SLWYsWXUI/wEaJdrXzI42+kbE5stpTnQBdRDBuY/d
         7KRVZqDW87YzXcVVnLvM1TAhmMH4csed5vRIk8pKu3pn5f6Ir5WqJVBTH33xfNly0j8G
         DmVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        fh=e+YKNkFbhh024Kf3b7fnaEfFTnL4jgwEoex7KxMFo38=;
        b=EWbxEPwTWgZh60bLYUgaNiSqufyA/WBWgc3VyIVA3gs6/brGkDxWaPDc2G8zNWXhka
         MMe9PvuKFN9n1WVFZPwKRpGVMdKlHVHAsRwh1SYY9+Cacj29VQke9hO4tfjyAnakijzs
         AsPMkK0PF0LxO+cLTaU5QhajJSzheIZLdYN25ozNM70HZhBCoUH56NSjKEMl2aWEaHX3
         X26raD2Ta3YUMzWsIUfs9DwS4jTUcbPBUtJF4xk0p9VS4ejRIeAy9Djzt8BW2a/fYBW7
         Meoa9xHnaWLjgwuy1fAYy+57Fq3rRzs16KAep5+LQafFn1nedMQFbBbvHn5bvCYcP4U5
         D5AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981507; x=1797586307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=KEKDHCy/SAfELq/iUt5K5vb72l7dE2Gguh6yWglZ3B2fT8KkrJ81Uj4QGcQq5aolXM
         MmZgzKMn7HPIqCCnqZb4WQJD39Ji8FSdgqPa1JXbXl7lmLCYWxit+M+RHjBmoEYN0ynJ
         s5Mz9XS2+q+loK0wlQkfoSAmAdjvdOv5+pn/KosOcL/gJzcFXLnIW6t/Bs/+yfURc3g6
         xml7atj0vo4zzP0dIP93QyM1zv6pIyNn2eAgzfE9p8WtxuX6aNS7J4ouStrB0Obyuh65
         fvv/weoFO62agvZL69FWU29IDQKz3QMwugrDuwCHkue/5xw++MoXq3OJTJOXvQNek9m7
         AGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981507; x=1797586307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=BgsXO68GBf9hndQkiYtMvwsi/J4D2UfrkmPyORF0mAK9wzJQiVAfLZWTRo5hz9xGHQ
         Eo7KxkTnqHT/ZkfGG8iN7hnrsSK14SZe0hlnve9MsSRDb1bZEemaiPsFAvewuOIjnCkV
         RvCeIC2E1QKUz7A4RHXtk0OIp5vU4J2d0AXOvbuwhSHnnuL7pO/xP7YlnOBv7/BBXyVF
         ZweOoHmSQiTvCfk22bPF0cQCyaOiuqlXXdudljS9QghvXC5DetL7LMXqrOIiPsQ8Q9AL
         YDzupfUA441hAlJEOOxkPG6ghIYhxL12pmP57gDI0Xn8vvAnDPPlVIMnrxoV1hyQe2fv
         3mCw==
X-Forwarded-Encrypted: i=1; AL+hErFRDW1XTcdoQWyanlcqe9kX0Q9B0Lhw8VWHcxcq4JY+/2eYTAfb0FP06jOVJIwqbNqhIHyWsdK4Bd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkDyZ3dcoVLfQLbjtQYC2uCIu23w0TohJfebETkxgbxlEFzfa5
	5l5K8zbkrXTkYYuFpjoiFOywuXIjWM5NLbL3EQP0DrPur/SMuByN1YemtergyY5WTKyMtZu3Bs2
	F3KSyMAViLsvCfrG83IQWLAm5+/JH61S16uRsrR9dxy8mqmlAL/OHsAoYv8oI5X588D8NG6gVq/
	KfoNSKsr/eXNpF+S6FPBS6feJfASMFMbI9ext77Q==
X-Gm-Gg: AZFdTZf6Pox8/wDyksni7718dZkZoaS11VPBiqLP6mQTlDrvIHGeTLd3vyTL5hn+XFZ
	bs8Ks87YQcFMe6YRm72LBt5CJto+++SpMwhFPa5jXKzghYqo2vU6Z7UkA1ivqdy2agEYW93qdYO
	RDsfEEzByuMss6ZDq1JFVHLqLYQsx8WU3rePfGD/FqjR8GnNQM3K7UHBgpi5+3cnWEbL0EHDMBs
	xsrknAwN70Hi3bGYWzku2wnAynRfzvyfCrx9csqrIYtFlaFxOyNdBSU5E+JnjBQTdJ24kxMHyCw
	8D6cX0t/+Q==
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-923eafbbf51mr9750936d6.0.1796981506749;
        Fri, 11 Dec 2026 01:31:46 -0800 (PST)
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-923eafbbf51mr9750576d6.0.1796981506181; Fri, 11 Dec 2026
 01:31:46 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com> <axrYCLXNtr99uhjT@zenone.zhora.eu>
In-Reply-To: <axrYCLXNtr99uhjT@zenone.zhora.eu>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:31:34 +0100
X-Gm-Features: Aa3M54po3IHC9hJphtAU7_rzJsDe_avZB1wQnRWce2sCjEVNe-A12GpjUjo9skA
Message-ID: <CAFEp6-2HVNpgd3wNekhJq1RKi0K0Hag_KUxQYOmeN4FZsDUjOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: yA6ilOnN7PJdw0hC_0X0xp4D402sZZgZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX5V8AbQVy02NM
 s2IRCmQqJd710OEPbIfe+XZ+wBfgMV/zeptwB+rO5ccteGPWN5LzrlL30spaNbhV+5qQZwgW2ur
 I7xiKefkygk+/DZnSuh+NXUALHjOpBEWexZCNfDhi3yYX/N5p6jpjoADGo8N490ypQCkYaYnRMQ
 J0LIoXSwE6X8M94U6k/FKzkSR7UeSIAHtbNgEFC69dzXGMBSdmIpDwIG64zWtKfbRDK4D0KchHp
 bidkz8J0eS4pRqAh5FRi4I6fuD3KpEe373d5xdCNqP6OJ8gHbvtcuX2dCRlc4E4SFAkCmOJBq6H
 YGgU9sStunDuZ8UFUD9I18nEVkp1M9lBqq0bA0yVXeY2h+T/CAVJGbk1MhENbuMQaDJfXhWvIJE
 k4pyI4F6YUrsSOrd/3B5tfBfTkAmQbDbVr2cdSqZ5dmq4Qkd3pPMftE85Hh+HsWiV4gBR3H9yh/
 CdMLxpJiLxjK9CqEglg==
X-Proofpoint-GUID: yA6ilOnN7PJdw0hC_0X0xp4D402sZZgZ
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bc303 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=_Sbnt4vfiZ3iKLQz27MA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX+osrfJMcQkLy
 t+DpGuwmoyBh6a+8wCWPdtN6fDgdJ+DGAMcNEFc3ogFFk2D3rrTux3ylB+bKWeF5zXN+MepGdgO
 rbrOmO8sEXMRGC9Bzvnustvqp1SuJm4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Andi,

On Thu, Dec 10, 2026 at 10:28=E2=80=AFPM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Loic,
>
> ...
>
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2=
ade1aec9ce5aacedd 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /* Runtime PM owns the clocks */
> > +     return ret;
>
> I think this doesn't work with CONFIG_PM=3Dn and it would leave the
> clocks enabled.

Good point. Then If we want to keep the driver non PM dependant,
we'll need an explicit CONFIG_PM check here to ensure the clocks
remain balanced.

Regards,
Loic


>
> Andi
>
> > +
> >  disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
> > --
> > 2.34.1
> >
