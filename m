Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245453;
	b=0OAHQwIb2466jzKvOS+6xHxtq7ZvSfcOqHkhDXQXy2mGu8OkBK0YRc4nLhqfTQRDWF8P
	 uaGPHmh+m869hW+VkOwY6EOKJ8RILTsrcbKB98a/55QkYAKI/EaC0KbQOmcHQe/Kdg7b1
	 Im3pqJqOgKtn4Oxm5A5FSQBWRavgW4tqWy/C9Z+wUU4C/1hw7bsGGGnelDTHV8eub4VoH
	 l8R9iYQUk7XmiIz1VBqBk+QOSRNBdmxrJD8LJmTLsTPFbTirycwLE/anvmzw93oLFZVmS
	 9E0IgUjK/K3RLRRMg0Vd2K3BxwG5XXkn8KlGhTUSGjEuS+qmM0x7BZkum+qPALpJMsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
	b=cItCBydvvjOU0Ka9tnwxYcuAnBJB6QlSaJMvEKy3/eoiz3r1038w9i57jRri/VbJmM9P
	 y87P5LH2yQfE4mgJj0Nhe2wVSZImL4o9aNyHSYcjIbSeBlAHyf1Wm+CINyFMGIHjdtd6x
	 6BQWeNPEiBR4DwmXD9fjk2utItEsMtn7YbXeQ3I5GCKZI0dDQNAnmaEZ8udZ+Np56RmcS
	 VZSotv9qnoc36wNPHh8szf6IJjSuCCn4H4MFqHL7fE78cq86rN+EIkC4mBtt5Ul9Oje5X
	 e6MnAG5e7rSojCEIQWR/jobX39y2Xkc7HklJ5ihdTYK1o7Fomhq0oB9hS3tepB8U6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFCE606A682
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFCE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhJIR1890148
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:50:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=; b=VXKp5ziADVQBhT0A
	53Hb2kipAy9jboa/fQFN66zeZuwcsDxr4X6lSHz5P5Tof0Qqg0222GDYinAaJvEe
	EcrrqJshAmjB/SwR1dxddcQknhAihgUzVMCK8P2ocRSWexZIdofDZdT4HRjalpe0
	6ttdKqhJxOfYrAmnPOxSXsCRp1IzJ/M6dR8IAODOSWH0j88elJu0F6nJdQiN7M6t
	qD3RlMER4SkltpxwgXIn3BXRCcztYaTrbJ1GZWdnnVjRiriSXsJ08LlKzosO93Gp
	ZPVsHBYMW8eGCduNZ9XeGQVkcdcUDBnJaYsSjGutm70KTFUyP/K3K/8pI+uZum62
	AWJ3Nw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8bwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:50:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so8062791cf.2
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245448; x=1797850248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=NHFn1aBJYoTTkF81Iwn6+V8zYY7SonZuu19RddsQB7y/cI7dhZZvAn/pU90NAs3HkD
         4q33xUfe/ripRnYU+FnvjfjW1k9JoFc9u6jZGlBZhDPIvrFesg5Y2KsmN/3KWZHXaTPz
         d2t7hALEwjVNAZMhQJomiqD+dBliTAOQaVAecV56nlQ6fkNesYY2mUVy4AIe9b9y+v74
         p25hU+lEtNhxII5tPOhA+3hIy5FB4IQj6l6mrc2zQKT1O95/Gp4a0lrdIvbV2AFTws4q
         LRVMgGM1LfYPdguNnJqZGoPZGLz3mrcCcHibswi2aCBcfCT5pzFRXgXWMeOuQxDmvarz
         h+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245448; x=1797850248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=trPjgSQyf7v3RG4cj48ywMOmIJLQriklMH5AYg8r1dXtrweOjnYI5Ja4ONXNjvWP3a
         9PJNgwnJM+NzRz3MKpgtQfMRNLpFrn9s05Rt0QhQbrufr9KW8+FiZ6tBPfgjQ9qHEnbM
         emRukbQJZWtbMnRx1BJg8WdwK51WEybBwr7fV+Wi6VC/IaQC+QtNnFTrpirSuYRN9H3K
         0IrVCGd7zSBXhcCGmGaNGWZ+ob3xaSpmaW9X9knG4zBfzptflJpS9of9y9CkggdQwM5l
         A0UliT7x3Z/vfzZZ2RVIWjqcLTq/sVsLGKrlxaq1WxdDB9Y1qV1OhjEObGvr4Hzk6ki5
         fWow==
X-Forwarded-Encrypted: i=1; AL+hErGLzcKncLH4y4qyR6CIRdhDpL2FwglR8V/EU9z+ptgW8tbid1g5L7Ewckv2oAHYXhoKEjtuXOTuz0E=@vger.kernel.org
X-Gm-Message-State: APuU4Z//HUDMn9zBJYMoRCJrJt8OAhNJ8W9QfFXM3ikvMdoJlPnN9YCb
	feSXyi0hzOuAYpthVUuD9KcmHIAptbUci2tMz9U2azyd9CU0zrAqRhKiYZPPeUO1hpRQ9wxbOXT
	JOgMRKK0eVOmbdrSPkaWohU2oW906CgAoDaL3/5QMcdICxNBkc+gWTtxke1oEBtk=
X-Gm-Gg: AZFdTZd80UaAycOUL/vBRS22U2KKnDvbuGTNyWC3iJUYjC1G7tpFjFYQ7VDGspFpq/e
	+CI6HY9Q1UwLT4mHsdSeT3mDHq7Z9pf3lCadIkbb7ebdOZ1eGY2irfYswLhT/olnUGnCTMnXu5t
	l9ExlwzJXq4qYu8feRq9m0qgPzkTq0Xb0iJ2W+ds+6rdoBDDbWxfd9iJ/inqIXG3OXIPdSd9dFv
	4wLo7Aq9CNsUycZOLbnhFZZ0NJdT2YxLBFdNHZLnzmX+kbhhRTSDZJTw6N4qc3uojZgKESX6JbM
	wCsOaLLuymKEWnf418np2Vx66Zabl1k+51K1AAAan4BEY+9fO/RzKrQN+NDj3TD6Gg0/xoUvFWn
	i4BiWzv0f80swubtYqvJqAKfb1WP2wbvVGwombjm6ye7UJwvt3teerQpYab3x27guuhrUzi4=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168843301cf.4.1797245447960;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168842781cf.4.1797245447272;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm161793366b.7.2026.12.14.02.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:50:46 -0800 (PST)
Message-ID: <f4ef29eb-bce4-4d03-b3b1-b0a93a9b41eb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:50:44 +0100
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
Subject: Re: [PATCH v2] i2c: qup: Release DMA channels if interconnect lookup
 fails
To: Yige Jiang <yigejiang86@gmail.com>, linux-i2c@vger.kernel.org
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Stephan Gerhold <stephan@gerhold.net>
References: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXwJfx7ABYmKmh
 aAZmheAv/oIOW6qHWpDgW5k66w5n0gso6tHYdDVLjexobaef2Qn5faUeCyPwwsawb2cS0xfnRg4
 e1P5L7+2p5FMErAOygeN04bXzwgLM9r3LpUo9Y+ZTVZwCLrO/UtnP9jWKB/mm9jlxgcHj5zVFyP
 P7Xf9+yxEYJ8FSgp5c+31/Wx7H1Mod7JPOOOPIiB3FO/Ncc9h8X7MyXJXDJ9wi43QSfHIO4VpFQ
 A5GmzYlvS+75AQ15eXyqrjU0FwgolRcMNpYqT420U6dzRpoxO8FptBUTjCquVAYF3vba0aWzDse
 pPLO2wesU+YfDf1oRDHISBWf6mZcBAUWeV69Ac74rm0a18QKQz+dCRU2BCEOxFA6CWzypon8040
 nYfPUg69nPPw0na2JDn15wWsEl6mLhCughKP1cgnsOBaGotJDl0S9WRFFwc5HutaWR5/e/Ky+kF
 kLTaLQ1xXBCCbdoD9Nw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fca08 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=5nepoHteBdITfgiwhNsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: sx7ZnHaJGduzI20Y2XDQNxXplnC1iCUR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX/ZNSDS1Ge6ss
 4rIld/Wxz8jtULDxvXduN8+UN7sWJin2MVs9DHFA2qTghWqiDFbGIrkJc//GNDQ7HBdJZZvqww7
 vAX/qrD/mRttLO/ZqbsdmKvIPHGkwjo=
X-Proofpoint-GUID: sx7ZnHaJGduzI20Y2XDQNxXplnC1iCUR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 11/6/26 8:03 AM, Yige Jiang wrote:
> qup_i2c_probe() acquires both BAM DMA channels before getting its
> interconnect path. If devm_of_icc_get() fails, the direct return skips
> the DMA cleanup and leaks both channels, including when probe is
> deferred. A later probe can no longer acquire those channels.
> 
> Use devm_dma_request_chan() so probe failure automatically releases the
> channels. Group the two requests so a failed RX request also releases
> TX immediately before probe falls back to PIO. Keep reusing the acquired
> pair when the transfer path calls qup_i2c_req_dma() again.
> 
> Close the successful group so it can be released explicitly at the
> existing probe unwind and remove sites without releasing later device
> resources. Release the group directly in remove, preserving the channel
> pointer state there. The direct interconnect error return is covered by
> the automatic devres cleanup.
> 
> Fixes: d4f35233a634 ("i2c: qup: Vote for interconnect bandwidth to DRAM")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

I think this looks good now, can someone else take a look?

Konrad
