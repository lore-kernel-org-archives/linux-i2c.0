Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272436;
	b=JvqYx76Eb+hxfVRl1zrD0WvmnA16mMpI5zguPBCxBtTgtoa9g9fKR0KP7GL7N3lx95xV
	 tTALxD9HAGqbiHUHrf0XyYNRPdfUvt+C6OP5khtYWQz197CTVUwaqAqTRp8aH+2CcY5bm
	 ITwq4F428UD9SlFZFJ+ulEmCTRVivghP9wi08MCL4kAhs2aiJ1u1EqX6CCXgSLG7B9HM4
	 hLoSP3YRAJ5CM6IFgy81CTx27eOUagzstiVFcgvzk5P1KZBiODuP/mXfb/eRL8uaVN6rN
	 o/pxPLV2g4peZaMhGfpGJ/vnXkvas35K1+w1HPGR1qG/QkuNvE8LZDdtHMbutTAUc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
	b=fZ4qCQtoPRt70cvdqTHeaSrQLmSuUSaMb/+O1aUi6C307h3vL+ZjnEre8WXIDaDPtGSE
	 TUTElMx5wNx70141XCy36/RMeMA7hLrm+ST03lFQjW1KH4eCVQdRqxuj1RCwHXgpixYbb
	 psF1lHI2C4G+s8N4rtIIAuVecH6SfEOgrlc3CfQ7NhBvoo6fRLTSFQFb3wQYLCWK3+XeK
	 qCGm8q6JuDl6CJEpzzQ8uqjROhADvgwR6bpIrDX+if2z5ehEn/KWwpykerZdW7EZZPofD
	 bb8JHBktqvXi16D6w/d0lbfEFFaEDvVqTfeEyFrU7XFAezcJa0GyYuFgCmUAHptx30A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D7elxexY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZUMx7h0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E91606A31F
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 18:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D7elxexY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZUMx7h0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAxob1745112
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 18:20:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=; b=D7elxexYW0dwLBdR
	h722ecVuhoaFi5X/oSgx2jsxsU1HnWYkf6DZVsKyK1Lc0cEuJoM0GA0SsVC+zlMl
	OI42cRYrSnQsBOyOPKdO1ai+5gAhSYDOOg0Wgk/3tu9PgMrDXOM2LUgvsPhycVCo
	+F59+S0PEX8HlQ4ymak5p/TssUA/YQ+sk1QAYGtSEGOTJoUNEKo7Br8yDLPsBDwv
	/xjLlZ8xVBKglTjhUvloTnzeyhInc/qpl2cwvyrQvJzU5agSHyEbkCxjouPYVQLU
	CD1J7sfmC7CXWorCA2VQaKr4WLmFUPQu2KmXY4HxipdKeJN8zFUyqpMU8UifgQx8
	9qKxPw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gsr4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 18:20:34 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so2711125c88.1
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797272434; x=1797877234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
        b=jZUMx7h00HZKLrMeX0LWdzB5f8u/MK8MPwvu4vUUP2Z8GGTaYDEP7QKCiebrbfzHru
         NSDvZ8KloRjMkUMOjE30fVg/vSATQj/f/FQgX6dONKt1hzjZqrNUOkO1YNCW0jTxKbYo
         esceFJUDYtzygOeqMglhlHpI0iZE+YsMCK2ltzSe6mSw9XGwy65/7Uhg3S2vL7Xbbm5C
         JM+CMdDZkMZfHHagJv0R0O4oEiY/tMfujJ2IP6O0XW3h/9MMWB2LMqKEoYHjMb6/tR5K
         ObiFVpEOeIKfdt6eIAP6SOe7J3Lu0m9txz3O5/lTNzXmOD9TmZkV56vxf1tlyv3DrTSD
         rNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272434; x=1797877234;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
        b=Hz1VNBu91LUlxsTEbvseUiPXrHpbSTGcV6PJse9kLi2CSqvTe7KHh/8GMPhRd1YGZt
         hK8OWGNw5/rj26Ocwb42wBVd3ZFHbaw9+Fz3wittBQd97UXIGUlBbS+yti70IEffXmcn
         l8RJXHemsr91YAQ2EmXuQnm39tyn9GR9AtM3JTfRvwoiRHe2XBl92RZ/LOAzlggntPBT
         l48tt7OxjYeBv59rslkm6+pb2EIBnjAtebnRaxkwflDWXvxxxkucxabr3xbFs8jV64MQ
         Stk9qVCtgAa4gkO4a9Xg95FJqWvp/PZPD15PUvKbea9Z/qv+edUx/E0RY3vUQ3ZtpzV7
         Aigw==
X-Forwarded-Encrypted: i=1; AL+hErFzzewkM3wYpMgbrDf6b1yOF2JNaTwE79UXBMi8w3QYTWkibgq8wz9GcD5Ec7aTTk9irVF4qGXzPV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSaQJLfY5WIrBcxCge179s83BzsFaK75Zif3ohUwpLyrqCOd71
	ammU80BWDrQAOBekXJTvfRTMB+kIMc3+0Fx9aLpkXw3N3HAF/sxhPQyN+z7NbLK1v9ud687nmOn
	yG2+gjYLPjpMcw19W6gR2abG15K8KsXUpSZ0znFk3exW+GRQdfiQtFO16Duw6RVCoRgBQAbU=
X-Gm-Gg: AZFdTZfLauWUluhwogogK4jA1CzgRu1wmeHfrqPkBZW/K8OSdibuXMNXatlyfeOitKx
	xHdfeGqFnyW5noxA9eAV782naeUO+9m3G/NwWgeV/ifutH5nkvehJ67vdVboFvhMw2gp4gMRvnP
	hG3hEQIG0yg66vmO50+IAkMiPCg1ZCzaPmRbyEM+KN2dOF59Xq/pYfT6370KR5jBgfm17155zdW
	fMvnYXey47qo1k7sAKp1FvXrzmHU/bfk/Uke3hetIqv1Um8FvVRV+YXIqLrg6WwekrC0MI0LyVH
	D4LhB14njzQYRcGTCM0+jduMDzHGHEJV36x/JC03gqX4bS52+AWZcLhiIX8Y8jVKNeyWrrG2avP
	mzfn6XHLyKj+MIjNFqASnJg6Krr9kkVUu80Gsygp3o6OKv1r0OqHqbeo1SuISbeQinspQY0IZum
	8vAxo1rzxIUZY21hruU/z8zCMU940q
X-Received: by 2002:a05:693c:3942:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389fc956fc1mr8663052eec.29.1797272433800;
        Mon, 14 Dec 2026 10:20:33 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389fc956fc1mr8662987eec.29.1797272432994;
        Mon, 14 Dec 2026 10:20:32 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm28915401eec.29.2026.12.14.10.20.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:20:32 -0800 (PST)
Message-ID: <0857c91d-6145-4feb-8df8-b9d87e9fdbac@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:20:32 -0800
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
 <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
 <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfXzRXannt5g4Lq
 hWSNvGMWXSqSpFVYiEWcr8o78qq0raq2q1/DXnbNCNKm6NBBu1eHE2atvePOA9HOSIefynnr/4H
 Gl86lOPi+QAbfyRiEcx+je+XrKJKCvGaTyTxyb3NQuRwPmSq/MZSG6v9GJAQ1w+jiwGbjZqXL94
 DSJnC0Hxl6BXWwps1wvkftyHSCIbbBSaChNi7pxCyaq2PlUn2ugfWW066MT24v7nCqI9jfRLF7+
 lN5jrJJFrYqPrRlCZa9gpit/XXsz7bkcm4aLHBKewVObHLscFghhNY41Xg43o/pUTw5GYhcsyNa
 obSUirSGQpCxWlvl50heuYvj1hnbKSLRDjVT3u1bP4/ASULcGiOqv7fAVNLNuF9Fe5HuGJ4zF4d
 dXeFEwlwWS7/RCe3gY1E0onNQL4mPwf2qNiNOIkm2mgvXHpI0dBBhhBKmrpzd0rbeAj8JP498m5
 OpO3ew++YWCD/bSLEPQ==
X-Proofpoint-GUID: 93tAaTGFDNTJPhpT1e_RBUqN7ogX6g5Y
X-Proofpoint-ORIG-GUID: 93tAaTGFDNTJPhpT1e_RBUqN7ogX6g5Y
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b203372 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=d1TnXSn1CYf8arEYB08A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX0lx+l6fO9adT
 xEiCYBtTMD7MzUnLlIzuPX1DrSlh0Rpq0AM1VyoCQEYZ3zWNQEvYEhavirQHWK3X1mkcciq8Qpk
 ueHxeCYHrNPeucpGuIC3csJ54wrhBF4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140072

Hi Loic,

On 12/14/2026 7:07 AM, Loic Poulain wrote:
> Hi Vijay,
> 
> On Mon, Dec 14, 2026 at 2:52 PM Vijay Kumar Tumati
> <vijay.tumati@oss.qualcomm.com> wrote:
>>
>> Hi Loic,
>>
>> On 12/11/2026 6:16 AM, Loic Poulain wrote:
>>> __device_release_driver() drops the runtime PM reference it holds for the
>>> device before calling into the driver's remove() callback, so by the time
>>> cci_remove() runs the controller may already be runtime suspended with
>>> the CCI clocks gated. cci_halt() then does an unclocked write to
>>> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
>>>
>>> Resume the device for the teardown and drop the reference once it is
>>> done, skipping the halt altogether if the device cannot be resumed.
>>>
>>> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> ---
>>>    drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>>>    1 file changed, 8 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
>>> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
>>> --- a/drivers/i2c/busses/i2c-qcom-cci.c
>>> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
>>> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>>>    static void cci_remove(struct platform_device *pdev)
>>>    {
>>>        struct cci *cci = platform_get_drvdata(pdev);
>>> -     int i;
>>> +     int i, ret;
>>> +
>>> +     /* Ensure the device is clocked before issuing the halt requests */
>>> +     ret = pm_runtime_get_sync(cci->dev);
>> Just to understand the history here, was this path never functional, or
>> were we simply relying on the autosuspend delay keeping the controller
>> powered until cci_halt() wrote CCI_HALT_REQ?
>>
>> The commit message describes the outcome as a halt timeout, but on some
>> Qualcomm SoCs an unclocked register access raises a NoC error rather
>> than being silently dropped, which can bring the system down. Did you
>> observe only the "CCI halt timeout" message on unbind, or also a NOC
>> error/crash?
> 
> It's because of autosuspend, if you set the delay to 0 you'll hit the
> issue. If you look at generic __device_release_driver() function
> you'll see that there is some runtime-pm toggling/logic happening
> before device removal, with large enough autosuspend, this means that
> the device is still non-suspended during cci_remove.
> 
> And correct, it causes a platform hang, and watchdog timeout for me.
> 
Thank you for the clarification. Is it worth updating the commit
message to mention the possible platform hang? It currently reads
like a harmless timeout. Feel free to ignore if you think it's not
needed.
>>>
>>>        for (i = 0; i < cci->data->num_masters; i++) {
>>>                if (cci->master[i].cci) {
>>>                        i2c_del_adapter(&cci->master[i].adap);
>>> -                     cci_halt(cci, i);
>>> +                     if (ret >= 0)
>>> +                             cci_halt(cci, i);
>>>                }
>>>        }
>>> +
>>> +     pm_runtime_put_sync(cci->dev);
>>>    }
>>>
>>>    static const struct cci_data cci_v1_data = {
>>>
>> Thanks,
>> Vijay.
Thanks,
Vijay.

