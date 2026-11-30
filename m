Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039475;
	b=Z+ethWsTYiRCsPU9p68IpKLh3ibsFrLYcZZpGXiNiYshG+VKqwJXiM38cIZTzrQqxGqu
	 zM33LTVXeQ56AzsGXq+Uc+nnCfM412YbEocizgiNCnmDnVuUPBtLem66zlya2RT2PBpWj
	 gvIvJVvOlt5nKuEUq0pwGP10htXEF30HW12mO9h2/ZLrmXPImdwMB9WPA0ujtWtvU/H7T
	 pYnkjsjaOYFzRBInLU8gEii3be3+7bGcPjFc4G/0f+4O5mZhSbJp/1hcKrexDv9kMrSHT
	 F6rgTV6IlbF8H1YNeyhhc1lLcfwWIxXYenHH0ok4JOsboDr8wJtpsk4Hn8KeFPPXnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
	b=j1JscWaXuZoJlvglDnk6a4UeYObmhLHOrQKzjB1tsbZaBlJ7+wR4tSXnmSKymeFst4Ly
	 q5kugLnWRrMaMlckf8wK6ZOogj5IIxY3tds0tU3FJHTViqbWDb/I7myK32xxKrNS5Vmg5
	 uSAA8cTdZYY+TtBY7eojGDzQaksPQaLTp1SbWcL8rXwFUsiEmXsvIqJuVE01a61srxUxH
	 FlWLMjw80eDWVNvQpn3qvm7cqUshLVt8FclmhctHt2QMiMdmP7DGuopBaDH9mcBotNI0D
	 paOgZUe5nR5Gq6zoxLBzPoUsO68KpN5F5MKIZtt2So/f1sHYQ02BGG0eYGrSSb3fy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiQdf8aj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4AC606A320
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 11:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiQdf8aj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrfS1969781
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 11:51:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=; b=jq7gb1Uew6zhbwAL
	CyUjCU5gOq1kMRMRDKm8tG/iK/p0hmhYxAgzhmJsCuShv4lkt+Y2S0f7bWtCg98H
	GOP6x+ND8n3njKgNqLYcoIfNLhZ2Pq7bk/+UTwVd1zkOO13kgQ9HnjUv+WzTWBaB
	nMRyj0vKIEnCqypG2XYEAHM4hmxDO+NyVtGnp44t4TDNu9TglowGvdJf4BMI5r+F
	W2jmu94wFpBKgPpcF+45R7Ct9lc0Sn5wE2L40I3XgQ2AWaArTFedXYGwXfGk8gTa
	wOplHpjyIkaEdYJpxTO2z/W1dl03VX6L0ATZZOcYyJJdyoSxOt4qf9XdoE8g7WZB
	ScTZSA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gbxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 11:51:13 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92137a593c3so14025466d6.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 03:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039473; x=1796644273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=NiQdf8ajL0f1XidUZwcnUTQyrXMx/SbURwgaIXZB+z7zps4jFth7xQPF2evFXBYn27
         ltWrp2FTy9763FSvLTmsexNg01RB52AZTAEIxAWeNr8kbnw4nyww9wFzH4c4ujzupWIW
         LU3bzsC8efPtYsuVRZL3mIwZygp1l2oPzLrhano3oLeeTzTl9RudjZ7hcaXu/7iLkqii
         YBdnS5RrhjvjeqPMsrRKHyGFki+3iX3aBjcV6RrLFAJ5PvYrJnXxmScZr0hMDYQMpLv1
         jj20acuQvRQrIWnK+GueBRY9fwniJ3G6OEPLy8q39wPaiWhgUeV2B0DNLPgAcUx54XR+
         J/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039473; x=1796644273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=iSKybUiyMy4neqvyPrYx/GOg+cxEF5kxiQBEhbVDgPjiNrKSg7HGjAgD2ZNsbx71p8
         cwUf05VIMfRTOfuLBho9SreDhcyeBAKCOSLUdsvAqC1/zvxw1thX3R7vv5rNL4HjxsYY
         5HEi8BOr1COENefSB7o7OLetU69ugPIz6UUtR97xPogxQToy5XhkXgannCVRpXEhUCg8
         0i5z0aWVfcnKJECLCaBTsGaN24NvMwkY7QZL/BprSQ5jLlNI7a51ZTF7kZkxI0gNP8kG
         dR4fHkMf/4i4lpCIUX0soEhJYzNLhax08H15NCchw8eCXdvJ/GR4RAlvHNzC1BkeSCKA
         fQPw==
X-Gm-Message-State: APuU4Z8QY+M5O1zM5wfJq+jS60xGDL72oGA9jyHHate5qK1jmXpC0a5s
	POClueqU8Dpjm6cYTtWdT/DWi+j7Mbp0cPxORyxUXLCfAeThKaPnoPdKu7oNMZqFtX9tdXf7K/V
	0/YfhV8P6K1CYcmzS/btAnlXsdTGSsgP+5whVeVQ2ABkVx6QNIl2/s2cKDpxuqv0qYFfR3BU=
X-Gm-Gg: AZFdTZdMp444fPIi8UjjAyqRd7T0qOiTlHMMnbEJrZKQ4eKp1gBE2AAa4U0SZLpQoan
	RlgS7twsYNtLANXxeosr8tJbnHj8Z2d3TdN+EzB13OkTXnG4q1CHMfNGfw9AAZtkvIJOga4KRdA
	i3uMcDvmG6MmkRCnD9Ci4UY6158Ryo/szhxK0ovwzfvBMgwhNgkMhhNqkVrQPgSkro//+5kVVkE
	Flo3cxgTQhYTsbgWhYC6/2x0hnj2PiiyosA1gzHPYqCZVFBNykq9nDHEb7O33OfjN+qWJXp/5yb
	WaRlTcn01kEh/GAwsCXZLo9mrPxPY/pERkMif/DPhEY3De1xd9VAIJNN6LoKKA19YYcIkR9xTXA
	+yslMeEkViWp0I2dWsyMuHNDr28xbpguMUzV/hVyAcASlG2Vf3HVA8OHW/mZSKXtEIJjNbg4=
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817625116d6.2.1796039473378;
        Mon, 30 Nov 2026 03:51:13 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817624526d6.2.1796039472859;
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14405285a12.28.2026.11.30.03.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Message-ID: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:51:10 +0100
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
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX64evrK9HsZsN
 D9Y6U7BFGI+JddXworzpwGbbOtk4SqHHOibQtl7TZ3sikzIKjo5+feR/UDLOSxG03tmask7X9Jv
 jDjY/vOaSRDUkE2tL+LTrIPhVSDNsSU=
X-Proofpoint-ORIG-GUID: X38Pkt0h4dzabAkAV2iBtgX__J55joFH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX1vHTtz4P0gC1
 tiHjIqjJpPsxIoIMBlq9g1I9eBYWRNIorfjfd+Fq48wIW+B0feDMaLjWo4CNFH2QDPSj7twe9r3
 zw9gjBAfNhUDsDzS8SD4+WUz0QdIAngcLFDUo+wG1OG8DW8jF/nTtv6aH2j2/2zipCWTyqS9k0N
 vtpR3/Re5nW3cotlJRpGI5x0V61AqbzVKHfwzxn/94f3XejZ6CMgR+253Kaqvvplc0Mg1uii5La
 /WQHF/b0HKLHzyPEGAwj/Yc/RWZDU7GQOINRRv3i1MZ9CLymlPe4tFUgDVxPNhf/bFMPsJn7yvU
 kgdNBBt03ijcnKvW+Lr2pWoVRV0yr52eIMlwuDZ2SsGapIExN103CV+BWxOpfw1YGspJv+Hpjsf
 iIoYyoDtbm5s5NsoTw3/TSapz3sl2hUjbCrR3HUZu+Md4dK/KFszOABACxX0BghEpQGf2eH++Cs
 RlpjwUsU4Kd3Op4u94g==
X-Proofpoint-GUID: X38Pkt0h4dzabAkAV2iBtgX__J55joFH
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d6331 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=eBevWOtCXoc6O04Qp4IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300047

On 11/30/26 11:36 AM, Loic Poulain wrote:
> Improves the Qualcomm CCI I2C driver read/write in different ways:
> 
> - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
>   are currently hardcoded per DT compatible string in a handful of
>   cci_data instances. Replace the static per-compatible structs with a
>   single version-sorted capability catalog resolved at runtime from
>   CCI_HW_VERSION.

Sashiko complains this patchset fails to apply (couldn't find base-commit
and didn't apply on Andi's tree nor on next/master).

Konrad
