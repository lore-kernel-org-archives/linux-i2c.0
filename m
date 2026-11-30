Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033676;
	b=Cy0514fkbn6KCuvWefIUX+ASyzRjV+XF1pkqLXRWZrYDbWU8LD5Ih0mahLyBygv6lQk1
	 oeu/gAkW1V6+onAhi4Kl7UwjeKbL122AR81iKuEzXvMtrduvCRd4PjjZLX//a5PtrVwSa
	 PNnBWclUGU5D0U6wOuE8GbxcwftA3E8HV0yihTSymggvv09Uq50V+pCD6YzXlFHPsQwht
	 kVOhAf6gezWgdPmN1v+LuGDqVUGXsuOd5QSLsCiJqw7Vsto7ixxt7Bd07I8aasVi5vV9K
	 mrGlJYXwOeoniX9hr0tdsHnbcXDdwdHw78u+glGWBDaVxvejJxo8HOPo9HGXo4+Z5EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
	b=3TRXuV8DUBPUZMERMxtkr+G9JmjnACHorOrOJZrw1AJNKlltSd17I+2yEUtK/oscReVN
	 qC2WQOON0M/ZP3RnT4ASPRyPBc8KWpyHHO3X3M27SnEkow8h8iQppsEO8vqIgiJwXtLCv
	 eLEkL4oXo/MB3ss2TEeHB1P/Jry9sLaaUJgBaunB4yfGsVPoVj2SdJA4HR6fItxJH1FsY
	 PonfU8bD76WfFksE32icChOJR06mDOOZlLQVIPO+S9Jy35Lt1cHT4bZ6+uHdzPvxkEGFR
	 QZMPXKI6sFr1A0OxQaJU25Rj10IdJLCRDvJaMGtRnfhWKO2mX1SpUI9+H/mrs4BPdpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqnkfaN7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgGsAgaY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54E1606A327
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqnkfaN7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgGsAgaY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsLp576009
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:14:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=; b=MqnkfaN7AglzHiAD
	Q2mzzzHireq5B9LYyyM5GukjIKv1u+jGEXErc9Ko0Eki/ShllZ/QiIWlp4Rq1trv
	jhOyIFz9iZzXp+xLc4/6eGihuWOt1cIZ10xNuprnWFMFxKqCf5W/m5JeXkmv7RKR
	51rpm/rDHxqyZpOXX1rbbhgWZWHKWcTtwFERNX0e6J3OQEv/DFLOVK1VCIrQUvsk
	9PGDr5xJMWtocj5sCPln2jVw1aKl/m4gsd6K07sw/xEKzwzwycS6vNjNCr689naJ
	XqxSlbXrSkkpxO4Ofoh0LG+Nd6iwybudGvxIuxn6aXy2vQ33hnOCwFw6zFx2EvY4
	jZo0zg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgqsw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:14:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so24969471cf.0
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033674; x=1796638474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
        b=cgGsAgaY7ZLTnV4Jb0tLmKXQDERgeLnrgch7FHx0yu+sD2mDUJsataSCIVAm9OhbuH
         ULH3ExpZrxOoTrLD69lsI9BafNDoe34hAJ2LIH2XC5IoEIx3wTBqu+qsNFCW6+Ceb37/
         ZA1NCe6Oc1LmUWe10L29lO6lpmN5eNwEHCbOEjqW+NkwPjq2QzC8SoeGyMkac1zReSt4
         8lDlD0+a6LURzV44p3mONUL59WCfXmE19yVvuCifKbE4EuzpWHCH3lLsP1aJDsse/BPD
         02u9AWJUHL8MMsEqfDfmN77pu8ydKkLUeMTuAzaaXyqm8paDqqclVvYZMIsKqTE8Nek7
         LsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033674; x=1796638474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
        b=Uvj3Lq6rV3OnpJW9LwdhKrq09GJxOVBdC5OTZlnRJ+FRmwohxenAahmRowAoIOiO/p
         FAeHyN54YLwFyGGMpE0zAvK4LP9i5FYA5musjmhJQ2roUesqzrA99hc/LlAQysVRpK/F
         a+/ugzLyFjgl9NWAnp5Qt1feCfWkT2j+Gy5SJ1j7eU8TFWV1/DU7QSsprbrlBuIClTE9
         kIONNADweXktVQem4FNHGCqvt7d1Jey7LXHFSfz9Tqb8RxnYML6dinuLKcvCtGggZXiy
         tRoAMFm1b9rTvHpqmnfPlmQudfGzx8vqPVwzByur9ou5SoWqNVUYth5g+BYubsWmgTp6
         23zw==
X-Forwarded-Encrypted: i=1; AL+hErEr+GLfmwAd8k6ztbmhyZSZUMyfzfihHdlPOlcr6vvwCHufcvkIxBhduTKVQlj46sVDc21meK1mjGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/11a48Uomn/G9xjLY9hI8XZxENHMlo46ivbpiGsP+AGXIiodKP
	XzcUCS3mToN7aMlAAv5IChlOmtN9BHHz1xV02V7XusQSrwkG2BKlLChSBpkMUf94nCsAvIoMMCo
	mrRGoSk3IV4K+5FYc49/ecoXoDixLON0ATyU6eLiqGZ4wtAGHYkSVZtXHgiJ7eXg=
X-Gm-Gg: AZFdTZfV6Zddhjl70qmTmR8+1bytwgAxxot9YIDhVO3r6CPGbYpTWbcYI5B2Y01Jg+L
	yr/ByMwV5VQry2zKLfT7+jZcqLLTyTXmcPW/5Nzmsz9A/AaGJFRw/RmYHdziew0qGA4o+grNVgR
	BNAVIyYxnLs+UJ/BCISCNZ0bHTzM6geK+B0pM+iQ8rb23HZxB3JjaR49zqwmTtYBm1UO3SiNZFe
	vR8R5II/iehLJ/PfWCdJN/Fm86AZKLbSmh/QF/BJvoyOgMNxnJh0PN5VzuCwFhIHtf/0AqOfjYI
	w1v73CC9lMoCVrCC7h61K0qNBx57NrnKHddJCLRiyFMYSZeLdu2VFEJVWbivvcFmV8zgaotU5t1
	DvqRTWBM9gLlivz6DPofx96yy1wQGDYJsxKI6eFpI/WNupPaqIIkNamT8izFo6NCxvge8als=
X-Received: by 2002:a05:620a:a50f:b0:949:a6de:cf5 with SMTP id af79cd13be357-949bab1db0amr6203300185a.5.1796033673829;
        Mon, 30 Nov 2026 02:14:33 -0800 (PST)
X-Received: by 2002:a05:620a:a50f:b0:949:a6de:cf5 with SMTP id af79cd13be357-949bab1db0amr6203294385a.5.1796033673334;
        Mon, 30 Nov 2026 02:14:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1114698066b.13.2026.11.30.02.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:14:32 -0800 (PST)
Message-ID: <421153ed-d665-4907-8900-19d6ccf735d9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:14:30 +0100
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
Subject: Re: [PATCH] i2c: qup: scale the transfer timeout with the transfer
 length
To: cookys@gmail.com, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261114-qup-timeout-v1-1-ab3be931d506@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qup-timeout-v1-1-ab3be931d506@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX8a28KnVExSxG
 58nRdXyysltlugCKaKhv25/25x7evH2KCI74I8kBMyqPYtb5n3XjYaVsVncze2uKldZEgRFh6ZD
 QgS+KlrKvvvrPwCm70ulgJAkiAlT0SG8V4CeMWmiFlO8JflmOof3YTRWN3qf/9ov3GnXfMG1IAi
 7wUcFRjbKHvXBD+3GeVP9IGTRMFiLQKoj1KAI722N1iVBuNFj8EgoamwVKiE8GuU/ushm8mWDDm
 we1lekPMIuChVrNecvXMHkjfJmqC5eZmvZm/UYKNcOEMmlYeghTmaQ6ZXH7ppfAIBAUiMqMuMcU
 adADM0AEAiQSPSZKgeMcN0iQEdvpo5djYXgQjsxGCN7ivQFbm8vkoQNep8fAb/lM6vrh+iRitEi
 9c2REqOxuhykP2tvkr35mJnNI3kXTryqJbiCLhU1TKV18EWTMb35AePRkcrmdjhXwCPY3vJoGiv
 ZcDZZU6H92pKyGjYwJQ==
X-Proofpoint-ORIG-GUID: Zwk2nU7OGm-zsEWIfJ-2CJ9PuxXTCFhA
X-Proofpoint-GUID: Zwk2nU7OGm-zsEWIfJ-2CJ9PuxXTCFhA
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4c8a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Qq8Bu9NtBfF62FaPkMwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfXwG81enCb9FLE
 NSOHhO6M0BlI2dMJ2M0cMRRlD5RUNu4mVmGEPHYMCgIEDq5fl8g5mt3ZDbSS0ujN1cojv74aU28
 zt1y8Ey5x6kBVLX9eee8fOI4lQIzijc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300040

On 11/14/26 3:02 PM, cookys via B4 Relay wrote:
> From: cookys <cookys@gmail.com>
> 
> qup_i2c_probe() sets one transfer timeout for the adapter, sized for the
> largest DMA transfer: TOUT_MIN (2 s) plus MX_DMA_TX_RX_LEN (128 KiB)
> byte times. At the default 100 kHz that is 2 s + 131072 x 99 us, about
> 15 s, and every wait uses it, even for a one-byte read. A transfer that
> never completes therefore stalls its caller for 15 s before -ETIMEDOUT.
> 
> On the Lenovo ThinkSmart View (APQ8053) the FT8201 touch controller
> sometimes does not complete the first read after power-up (about one
> boot in four). edt_ft5x06 probes asynchronously, so for those 15 s
> every module init waits in async_synchronize_full(), and boot stalls:
> 
>   probe of 2-0038 with driver edt_ft5x06 returned 0 after 15343275 usecs
> 
> Set the timeout before each wait from the bytes that wait covers: the
> message length on the FIFO and block paths (v1 and v2), the total of
> the messages in the batch on the BAM path. The probe-time value is now
> only the initial default. With this change the same failed read returns
> after about 2 s:
> 
>   probe of 2-0038 with driver edt_ft5x06 returned 0 after 2353169 usecs
> 
> Tested on the ThinkSmart View (msm8953-mainline 7.3 with this change),
> 24 boots: touch probe 0.32-0.35 s, and 2.35 s in the one boot where
> the controller missed its first read.
> 
> Assisted-by: Grok:grok-4.6
> Assisted-by: Claude:claude-opus-5-5

These tags are obsolete now

> Signed-off-by: cookys <cookys@gmail.com>

Please use a well-known identity (i.e. your real name)

https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

We may also want to use the new i2c_update_timeout()

Konrad
