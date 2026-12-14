Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248214;
	b=G+y8a7fPQsSEsVOUeRzezT4llwECuWV+wXY/WDg2LlVgioPFBRoIhpNMDwThOCiKcgxT
	 W3zmTnQVKMJKseEHXqLqaMT3KKSJKE6BxxqgbVUuskxkwNPhZpBW2vHEgB4W7ynG038GV
	 FGJpnDDMlXsytfEroxRdINtrgvRpCM6rBME2GrzlctccvEc14F+uEiCz6e5OncyQ7Hk76
	 kb1RGP4Q1ms9GxJwe8agUYR/4yN8ycSRQX+hNtdXnd8fZpxLsTQDtbL6su3P36egd9A4z
	 euOrcXtsaXmIgTimiTPB/dA0Tay+KcrMkJS0eYl+M0nfL4QIMMOQfXwEDmtBxmfPS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
	b=e24sMIGDnafMYWV97ykW8G5cLPjX788ZGKZWkkE/vgextXsBQz2oLCn98fPkxEi/X4WB
	 t83C65HW4ZoVaxVb0Y3+IwVhCmzTpH8wsg8R1AE2UmcD40IDSSQWaPKpB3Ffra/6Rh9DN
	 9o1exBJnzyAWH+j9lHGdCZW+DPYFDOCDMZw6PFxjdCv3p27WIJBFyhszOpNz4h5QpbsQo
	 7ZHlEVU4/ZmN9fSxbllDm6ydUF0Tlo5ufqrlbVl5uEHxlQib2qYa03lNMJR8fr/4LHjzV
	 8Jq/s2dGemcb6HcxYY52GUyMHdiD27hSxvuM6lgT1A+ZHOqN/noWrex4ZdUAD06j7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B144B606A698
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B144B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEY81586965
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=; b=mN1P5l9x7r46kUvp
	Y5456ws1/e5AYrtLW1nIBsFSRaNF9mpusRS/eiNaKas3NT9fiKYHt5njWzDo0MZs
	RhCe+gzFiG3uuhgBdkc2i3AGBtYlyI0trcC3Bc+KWeoBAonhGaAKBKF6Bb3Bnxnn
	oZaaswrO7bD88iIIx/iAC+84lz7H588uzjBelhV9rN0Eybi007TpyR6PHYzsXzd8
	dkbU+L620eVtZ3/B9o5pikn62x4jATxWejdTbAbSBpMRusgiyh1V4oy9iF+P2G1n
	dijBcE0O1JZKeG+lHXkuhDv/Hbm3bRlnMWyTZmVNuAYoknKZSRK6pecSvIo8w593
	14M8Og==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988bre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:36:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so12936731cf.3
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 03:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248210; x=1797853010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=CNSX0U66oUZFv9ti4SOF/6f1Kz0pRT4HkEPDaejkxa5NYSk9KkyTnpHM4o/buAAGBI
         ALEE65aKZ/qJmw3FvNWyzmg6q36oXSlna+ozMaQKFuj+M8B/ztKXZrPU4mEY2RO5myZ4
         I64OH6G2njb90EfV2b9rIwoTIO4a96IB55o4QZPq4/EaJEajqEDa7nDsz46rZcpTibCz
         i6/BCA3vDTl6uQ+YHwL/nQHPJaDSiqGsHAZYydaQ+5CgoZrnSdL2/2Ev4d7Xu07pFvYA
         XYUEPZWNTutGOuosmtApMNPTXl69eEVfDC2UPXt1Zk/ibEuyJ4gSP1DTZi/nbxTKJFvh
         WkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248210; x=1797853010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=ZWU4A8ftOYLJlql5x064n/GqmATbM8BgtlILRYY0hcVgFqYpg6GLl1qX2teAJvFCWK
         m8Q9vABG7Xf6Kcs+1I40qhPRhLb+ONkORjrcgqO6Acp6O6vIOnE4uJqFnkuRXO7H5JgT
         C98mANa/dUn39iIRXEJ7d2IpgLhkm1j3/MC3ufBDRyJ0DJQZQ/wW3b7UoAzkAl6p4ytO
         drfwMYsX2RlZn5WSrKOMQBHWBecZiriAgIX1qpNPFYaF9E/Bqu3ARMezUMl5Tg8Gh7zA
         DZy3OTLYSz9ScCGZb+mkfBxzN46oNGxA9YMJULTf/fDRrFCgCPMuI+FekFw3BgxV5IXP
         ceGA==
X-Forwarded-Encrypted: i=1; AL+hErEEmg2yDva82oSgBwAO9CS1YdDFT5fhiTr43BZkL07cPMQG7qva+Sjst2hKj+iup7H2X2sV1MHZcjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a8ESHpatlKW+vbX59LE31yjykirLmJERX1rYrersffukZa81q
	2bsJwDaJVmi8/v+y+Qj/A8Pjvd300pmLeeVoBHr/JL3TwjPGHnTChKNaE9/kCHIpmPw1IgZjXCI
	pgdIcg3jXi28sS/NLB8uXBv2BtMciJ/sed+DQa/2Rk0cK6QCmz0YKI6V+L+dwrA8=
X-Gm-Gg: AZFdTZd6cpa9SpvA4dBbdtIeqzZ6wNWAg59D8yGBxxHE7PhK8JoUN1jyG/czShe0416
	2O8AAoVd7IIGbxpwHFYy283JJD1ihggmMuL/l0znDCaVJu4Hceg2VmlF4UlvvxSBWeCpmZGpinV
	FSBMeBpDPQ3B681cJ8Fgxp4vz5m6XGz8xEyslkvR/DVJmAo6YP0pTlsTrj/r8l/Hv0WicyPsyVb
	S424+bAOOk9pHblOi1MTS5rU45Sq2/78eNMQ2i9saYknuG8zhTDG2nOtvtwmZntXNZY9dZXx6GE
	kSOOu6SOM5/Yyee6iOXtJq3g+D7xMFOjQNwHa+3p8iRUHbzFOhifm+9i+tk/Ao0bQiVWRWqxgvH
	2ZHXszamsAaL6WnjtAr9Zs+OldNZ1+ei0tJ5tU/Gmk+g+juAfrd1GvZk7SdQPzahyzXJwr3E=
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228951546d6.5.1797248210036;
        Mon, 14 Dec 2026 03:36:50 -0800 (PST)
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228950946d6.5.1797248209326;
        Mon, 14 Dec 2026 03:36:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm168280466b.66.2026.12.14.03.36.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:36:48 -0800 (PST)
Message-ID: <01f61f1d-9e64-41bf-95c1-a8b0dbbc495d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:36:47 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-geni: Add panic notifier to prevent
 transfers during panic
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fd4d3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_Oor6WWTAxJwaDdBMhIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: mNEiVm7qp4ztzh8lSC4ifN7BYJiKriiC
X-Proofpoint-ORIG-GUID: mNEiVm7qp4ztzh8lSC4ifN7BYJiKriiC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX4HHktQczXHaQ
 DPL9h3hopUYI7c90ba9fwxYAEJaonHRIcpDJVVno8kmvtoYFlzkiS9+Oz4e8qPFTa0DWlNpxvzQ
 d5JqCNo61lTAaiBCLm+8nw4Flef4N6dixAdDiggoham1FIFbciIyDnYTlY93B2rlQRmNhkSX6oc
 AicPhI1TliW2u8Cs2EMsYh67sIYwZCLXbwyrvXIhTCi4N1fMklF9N0bhoqxymJzbnhfAaHrpFtb
 G2Nf4ptYzinzdqjHkG0QBI/wyh2MsN7hYT6ZNAR0M66H82S0tBpQPg4TVF348zvzgUNcWbRw+VL
 CWq/d77oMg9DQBMjymYrqiiRUILSg3S4qYF4oreE1LeU4QwDor1bg+wq9EIoF0EczWOoODRgNSb
 ItQLq4jfvS8Ae4WnVzX0nAcQHNs5R81V7unf+JbxvMblEh+ZrJJUQB/iF/nSsmsXM+6tiq6mccn
 r7yxbHCu+YeYfcaA5ig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX35JLP0+mxEPs
 MgT2390pzICocnS0xssF85gxNJ1hhIQA+48A0/7u8tuyaO/EZGTjZPwxos6JrNOTrgv/wt90uLc
 LX3uKSsNJWYe0DTinKLjIybkU7bdMt4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

On 11/6/26 3:29 PM, Praveen Talari wrote:
> When a VM crashes with an active I2C DMA transfer in progress, the
> SMMU raises context faults as the DMA engine continues to access IOVAs
> that are invalidated when the VM's memory context is torn down. These
> faults can affect other VMs sharing the same SMMU instance.
> 
> Register a panic notifier that calls the same geni_i2c_quiesce()
> helper used by the shutdown path. This marks the I2C adapter
> suspended, preventing new transfers from being initiated, and
> cancels/aborts any transfer already in flight, limiting the window
> during which the DMA engine can access IOVAs that are about to be
> invalidated.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

On another thought, shouldn't the GPI driver take care of
quiescing that hw as much as it can, instead of wiring this
up in every protocol driver?

Konrad
