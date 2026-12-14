Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246295;
	b=KsBQq+gmfNGoRfmX938Og+WRbBJm8bXg1TzPd4eZi4ZXt0V9e5L1UqfpJJjxdkpXAxWv
	 pNgRSi/MUFQVyADhnikOaJKVtcp+aX2hcuL60625XlR4lZOicCR5qY1KVgUua/XAbs/sl
	 Ew1HsiIpCJ1ebwntrPAvKqwEXkYIeexV9HAp6DQ+KQQRD0Gg6PpVMlPEWtQUI0EK+zIW1
	 Wf7WxoWUZR/X4D0qbUuragF/ctKZcRREQTSBZeF4rz15lEden6h3NyLQHzxQhrcHPS/ZY
	 s1bmI+k8OD31NT95TbhGEiGlsj+MuVHMYYi9kx1iixeRKnGefDfCHfILIAGIP6xqPbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
	b=qxR5ycJDU0uV022j5M34wOz2qz2MvagXYMCAY4S5sjOE8EQFet4TKuZ+dbABQ5bYUsrT
	 UvSI7abPkqbS6BTc+/a72lbV4KcsYyeZ4ePFf+ho7OX7pkOB+Kr0CfNqL4Enj3oOn/q3A
	 vme+s5xi5b5s0DgLP7DeA9GfJzQj0XsSl5ybhKIxWEtSsf9TwOoXMuc8a0fibrRPgmKjl
	 PUMyR21Ze2KSlOQAFdbjYvJ3wYJsNnqjQ2KbZLvfnCNScqW5dGE1qfjbNPZ/uQT06vbFc
	 tABu11m8BelCLZis0y7RlsmlzgTCBHKNtJqbyHYdlCD2ADa5zB0dLmNDudHRuZKN8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001D6606A31D
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh7Z41119938
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=; b=EcBkezqE0YJUw4cq
	DI+Z+4kiaUF3X+hrdpU8dFBqtXWpIDMhrmp+mPEXz9GQYgZWWgIXYbTr4vAWSBsO
	YnaPQmVbbloWEIH5qEq4qSfAWqnMmHVrDXI4Wi6Isz24e1KAlW3fU5znbuONf8lS
	kBqXkLbrbhtcPdb5+h9VyVhIBMPdhxcOZlLTW72k1A6fdpXnNW5gCKpGSW5ZQK01
	DbOCkcKIq1E9ufMN6sbphqreqETIbUP4V9n5EbFWUGK+qhAgmEYYvj2SW3EeJMXj
	zQ9IuelITIMMBMbOhzfQAJhE00nKINJORKRKsTEGYBSwV26iB9l+WLibLcMqJXW4
	+BDKrQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwn7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:04:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990758837bdso37513241.1
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 03:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246293; x=1797851093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=MBVnQYdXbekWAoDKCXXbvOxlaeHqn2dMLWyzOULknEQ6sGAU1DdGuFMV1m+xdQ5V7p
         2OaWtpEItT9NpAA2qU5FMuFbVpTyYvakBsy40e7k0lYQtqSVB6VxkbNlWRdB69DFTUki
         pCnHPlhahE7Fg9YRj5AjM74HlyRAo8lDgsOhqZhmhGF4t9MIsbjazTaVbW1u2XnyjfZi
         VGwbF0zuJs10KQQx/2qrkrsDLhdTmgmPKyWzzOwxI3JyEiinIOLGAZGwf+PohYlG2xD+
         zNeS8LrNnXgNa4Hxt+6auSDD4S124Y6n3aGktROO6K4WLOBbEPSRJUB//g9TgZNS25v+
         pZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246293; x=1797851093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=A1m/9zbh30u2eo1KStiuxeb8YdDYLeVdn53AulbovVGdM4DGmcOoh+6/SA0rYTrgt5
         wlFMRCgNWsD9oFJ4VKLNXRFdK+QpunZdaPh4T+m2OBGUCG/z8XhfdbxxQ+1Ut2wk2TXB
         oI7j4d/TEVZ9t0jIhQqrR1ONGYEHozKcYPiduP1iFMpPeyOsMdGYKplg1BL0Uf3ycxRP
         YWinloraEX6cKnOgGDP5uyzkhrMCD8ixpgSv2y/fucuDffxBNfbhDCba6PYXLaQw9BXA
         WfqjMBksAwnMQkAG2N53vXLKVkYMML/zj1QiR6l6m90OytMT8Cre21TzphjoFo1lJrnh
         fMQg==
X-Gm-Message-State: AB4q+uEP+ywh4sngYzBDBADQPq5xrLvFLyOh+nacilWLuK44x3as1Us9
	ncPnqlH+tXt9Ek89cvSz/NboE4HVNTD0lx0mDn2HbDmQaIOOHxe9wZYVeRALqmZW2jdou+6VM54
	f1MpcdRrc+ogjbsyht/8RtHDF7yj/6pqvg3GWIrHwYr8BBVc9ibHh5uF72ZdAZ/0=
X-Gm-Gg: AZFdTZff55Ww15kfWvubclaXqhmYqhP+3QVlIAclgDRRl6dcqrsTs/iudOh4qqe/Sn1
	YoEiKQ+RbTfnAm1CLXZ5rPIICSFNTL6aguzGvcubOOVSjdWLpP/mwsrWL4gnlYYeVvpwVNr3C95
	S/OmYzri4flhPWyE8+vIadrV2o46/JaJW6jd/AkkRamqoTYyu1pE2ii6PwygJOUcBz+KC55Qbcf
	KsjTGCplynKIIBp/KHqkaCiYPhYOpbeB2k1iFtJRqm1MMxnTgSEgPvZ0GRVmUloCpXtt4tnt9or
	yXsbqa/IAT6tUvm0kUklaCfInj93+7AABVSqnLmqfttXn36O6KgV5L3j+QvsSZ9dw/82UZMRjYp
	LoFx0Ihz+kNOQVM/n42Y8rltxqMpEQeUU8lwEXTnvbblR+l9J9QpR/QqZmzUneDWmOJdXSIU=
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085537e0c.3.1797246293015;
        Mon, 14 Dec 2026 03:04:53 -0800 (PST)
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085503e0c.3.1797246292534;
        Mon, 14 Dec 2026 03:04:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm162057266b.15.2026.12.14.03.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:04:51 -0800 (PST)
Message-ID: <25bbbc2c-8f13-4e43-b871-57431ee7978d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:04:49 +0100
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXyyzwyCRIxQww
 MYycgDKoaDDPg+pcpH/5ypEctHamnncdg73VCu7HRlKLST7d7nHL0PH2vAvceSUhFTiJqqP8q/f
 rp8lU4uYQCct6yuBAGQkGRmIB62GIoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2Wx8qRgenKOq
 VqdOWN7iThqVbel6s3OLKC9tzskW1nbzyalL18/dN9Uc32O8KveOpqxs9QuTxm/JYPJGxIIl5zL
 qKdqebZ6M3GvX0gQboVoTKKrEeaKVUY/bRPqj0b1aErDvGjYEomYzN4vNaq6AQDr24ovtXmJpUX
 9I9H8kE+huKHZKVGlFH+nOMAxaO08ZxwceKsIU75xv0pARLz9ncwY/qCLCfp5xTrXuUrOKZPzo8
 V5t0opy59r6aoJuUaEdgntGeBaYXuWhPYxTlWrTddLEEhgqkVUrxthmmd78IyCyRPdYkLwbCWnI
 INd0H0Sslnxg2lAR9NsEKmtPqZ/GL2oTtgz7YTSegt6nJ/ga3Ri2hHbAfbrbgvCEjKQ22z+RzGs
 1ZCMLjQKYDovz9wjr4QfolOjLR19mC4h0IZB3RFr8Hgw26h9/fWxt4cUquDeBWDAFxk0Rj8LPbd
 +RKVJv11eWYd04W9sFg==
X-Proofpoint-GUID: mWOTXsF5yEPHBsmzHHzDS0sE_lGq4ONn
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fcd55 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: mWOTXsF5yEPHBsmzHHzDS0sE_lGq4ONn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 3:16 PM, Loic Poulain wrote:
> __device_release_driver() drops the runtime PM reference it holds for the
> device before calling into the driver's remove() callback, so by the time
> cci_remove() runs the controller may already be runtime suspended with
> the CCI clocks gated. cci_halt() then does an unclocked write to
> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> 
> Resume the device for the teardown and drop the reference once it is
> done, skipping the halt altogether if the device cannot be resumed.
> 
> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
