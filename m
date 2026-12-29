Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563031;
	b=Nquq1/hvbZ3ZeVEw7Xq9N/4zFKKIdgwIKcMbAjitMFgc8wGnb5DK9XWh9TY60AmRD+LS
	 1elRUb9mJoyO5ZBub/YrTS14CPqe6xTaCMmGjsNhGAyBhvUzcRdaddNicsb7F139suEUX
	 j11WxFj6dF29K/u//Ww0Bxj1YhQbvcuZ2+70yR03/1ZjV+0Eq0YUsOwZvO5ALoijjbZgr
	 M9Bt7R39eHPFnMnSL7Qz99PQwMwp5lqqmtaxTRZPWiXgt7EqI85KpOxM/Zdlj0ii8gAZY
	 tOhDY/JF41xQF5W3KG7hXHyRAc2OT7zcMCqbLNHJEBD5L2D3czRQpKg9USHV2RPBnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RppgefiC6/+Db5IPPY7Ftpo4zmuR8vgZntWYNgvu7nU=;
	b=YwjomYq8zn7xWdFWxkOT53QGz/G87H2i/5OXltuBQ5e+PC3IsFYneMt1r7yrJvSENnZD
	 2eWjlHCwUcZ2oAfWaWlOoVjUdsf8ULe2w06bwYrIVFHTHQl4TaD7cS/mrK/3NPibpgK5L
	 MutlE0dHHtGf1X6KvNtWZmYihkJn4WxaNKW6JMRCjbyPlu+jmnVoYAvhr27DwD9RxvQ5w
	 8nEInBU0324AUIAs1QaWKrrcLxiOq1HQN/qh/8Fr+Z/0kv2X81XZcXiZlLtg/a4IcQAGi
	 kIW3jOw6l/9d22eBxlUXPHNTptPwC+9WiSss8TQQJ/Bu33F6Ey2r5nWVtWjMPwCch0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dq7Y+TF9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B6jPJJ7A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CD0606A335
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 16:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CD0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dq7Y+TF9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B6jPJJ7A
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBLRY1420819
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 16:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RppgefiC6/+Db5IPPY7Ftpo4zmuR8vgZntWYNgvu7nU=; b=dq7Y+TF98Z9798oQ
	CUWTuEzCrIJyyNoxBBBXSJ7L5xhAOhQB0Wx0ncem5ZRus4mWw2XFyrs/yvxBYlrO
	Lkz/QiAoRNFgz3OoxhbkiIsZ2iFaTMNaSPJyfiK/5RT1fFG63BserZh4Kz9E4dLc
	d9WkBC1dT1RyoSy/BEZe3bJV2508xZ08b6BhEq7pErQbsDoHDSH4khKW1MTq30P9
	A1y/UOhND6/nJ7icGeur8Lfw439Y73u39nRGiTOthNqbqOThQa1a6bHVehDerMlP
	9dQVC6b8CIbZSJlFbvpBDlW+uodiMupJdGwGrcTVOYo101ix40Yywe/rsNbXoWFj
	nFJMMQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3sya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 16:50:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so1320418985a.2
        for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 08:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798563029; x=1799167829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RppgefiC6/+Db5IPPY7Ftpo4zmuR8vgZntWYNgvu7nU=;
        b=B6jPJJ7A//qA4Gf2pysbkCP6G/RbPwW0APhlnbSJQ55O+ul0nxscsK1H1AjPPP5FiQ
         QavCjK3DEFU2rRnTEOdHhsBzfa83hAqU2531c/6YhSYsaOF4X2Pd++G9j9wDyyNTx1Rl
         4hlu5hM/y0dzacz10yx4YFtycIOmNgKu78D5JymK/aTv4J1eU9zz9t9qkvJ8Qi8akkBw
         Sa+3cHOgwUldRLEi9RCzu5i2QUUFeV8c49IasbaZ/TqwR6OM/ae3o7knaxiTL7TeRC5Q
         IWL73kvkxHPy1tyNeu2TM9gY39dBaEYzlFewIA86clCG6HUneohZYSoP4gqdd/+3np8O
         F8OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563029; x=1799167829;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RppgefiC6/+Db5IPPY7Ftpo4zmuR8vgZntWYNgvu7nU=;
        b=Z0uPRmQwTUvR51nFo04XUfo3m7ZrnA9I9uxolSxc2wKUZqyjpTnenSJx9OIGP01FWB
         5cPbNjLltDL1ip2BKdvaoZZFIe0Nxfe8F8c9Nnxbfc7qAqM8m29KaTizAIQRHI2upLB5
         tcmFx49TZonY+7NwPIFUuk8i9hAqLQfm514GojIBYfvDtA1M77yXnKrAHZRrLWFCTLHO
         squag9MGgpZhRUp/2mQ6zUoXKXThJT9xJOjpo2usrjN36S4kOwTS2OXK07o7IQRVJIuA
         MUK6Hk5rqiFrp0PSKIEtZ1nctgOEz5NdcdPPT1PhUREuoRVVuUIie1v+1HT8c+txOzKZ
         O0Cw==
X-Forwarded-Encrypted: i=1; AL+hErGGQb+0l0KJJDz5xftem4CVQ7zU4tQcOm3TSRsmoDMjO9B3kjbdepnqk20LAbYZxuJm6u/vMRLD8nA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+pXkn/MLlbZepqRogSFRItMqIXsFlfCfM4luci+5F/D1C3Csp
	z/gv3vIZwWWHoluQwKXAHShN85DPCsg3iqCG3sq7LViyuinXwTjWibJyfWumFODBr3iu3TIKJdT
	acQHsO3B3E9tzqgBPsYmPLcybdeGAVYyDsEjT63YG/TAMe4kLsx8CjKRv9Dr2OU6bdIG2qX8=
X-Gm-Gg: AZFdTZddjVw63/rbpBr+/alPeYBGaidFCy1oFHSFevys7vnocbVlqH39BVviLVXtT6k
	rqM4GmpyQeza7RAYeMpguVAH9eqArwlFWI3Afn41VHTmq0+pKb8dUSfjHehFuBIreDXSLAcPwri
	cxtu15I6hQZ7kxDpxQ8hd4xFvLF1/ZWbdbQ/bOfv7Y+p0jGjhT0Wsoq1bh7pmXsTKxqDv01FLUv
	yva5At8B2ZAKjtJSmiEW3axbnCS3Z+psxO7pz7xt9BdirRoddk5AKPQm0kClaAGo8l2S1LJaMk/
	2BpEOApxGk7BBNTGd0IQLiVfxyrDgFa3uXhCY4aIzGyiOniR5M8V/O1yVJyaWIx4oJQArs1dXuE
	1gJfTH8yMeJchLFg7dhrDlHelI4olLajw1j+rtaZewvWqM6nrCCxyK246Aqggs4LppA85VSYoiJ
	H9Ce9hu7k/ZjXaiYcygJUQOhpx/miJadYb2B4t9dZJsPrmDFQ0g67Zy7J9pfEsHBhVWyHsNJEuv
	caHUAeX2QYUyNttm5ZGTEDzKdOdyL+tYh0NCPSfEbaMXzZXBX+2I3v8
X-Received: by 2002:a05:620a:3f97:b0:94c:9e64:a808 with SMTP id af79cd13be357-956278422f0mr4280459685a.5.1798563029197;
        Tue, 29 Dec 2026 08:50:29 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94c:9e64:a808 with SMTP id af79cd13be357-956278422f0mr4280453985a.5.1798563028713;
        Tue, 29 Dec 2026 08:50:28 -0800 (PST)
Received: from ?IPV6:2001:1c00:2a07:3a01:f271:322f:26b0:6eb5? (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm886420566b.6.2026.12.29.08.50.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 08:50:27 -0800 (PST)
Message-ID: <6c334ce3-3cb6-4a05-8abe-1ce44fd1709c@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:50:27 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH] i2c: designware: Use 100KHz as fallback speed for ACPI
 I2C busses
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
References: <20261227112007.22465-1-johannes.goede@oss.qualcomm.com>
 <azOjLMGTCGFqm2Zi@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <azOjLMGTCGFqm2Zi@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2NiBTYWx0ZWRfX2JyvimnwbDRo
 X0B1/ved5p8r/i45w0uQfOtQmDz4X/ps3lsOJV1sJsv7xpS4zqRsdE0zzYiF7zCVy0G/gT7jA94
 BqCSAb1Jc1Ki+jQkWz2jhWHUm9MWX2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2NiBTYWx0ZWRfXzhjx0W/7BDIi
 AoL9RmNwdcm+L3rw0ufuJ5Kwqyka9ieig8mPyPihsj7Ym9jxQ0NZWjT/zc28OUPZjjO43oKqzxk
 y2qlYw/zhoTFZgi0xJAGahGvLNpSacIMdGd444D/XHQxgSoaoJW+m0kKTjAmFvaxBV/taFeln/n
 OygSYUCyXTIeS/5CYbf64WsjVXJeegSuqw1/87T8ioZga1I76MtHnTMDsTyRlQAr81nizzb2iUV
 BBa0ZfkH2RiYUvYjY7FSYD90NRhwZmW9wVEsYAnvhEmYa5nynkOzf0e+Yj1RVMJc5KMKbQ75aZl
 B0Voq96ObXle9mW0KABYTtxF+d7kjkLQcMjsYH3ElVSXKeNKhCsqpY3Y1xmyQM+br+MUiS3Ll4b
 AAEaUnJEX7FxTram7SiakBU+/folALNJG8p0xkOHCxZOuWFHtuNaDZocmPc7h9EQY00o3WLaPpQ
 7MiqmP16na0Cud956PA==
X-Proofpoint-GUID: bbn14Pxe6nfOubyTbFzQTRzrpKCrtGLC
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33e4d6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=QyXUC8HyAAAA:8
 a=d11ApECmp5P_1aDO7z8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: bbn14Pxe6nfOubyTbFzQTRzrpKCrtGLC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290066

Hi,

On 29-Dec-26 13:10, Andy Shevchenko wrote:
> On Sun, Dec 27, 2026 at 12:20:07PM +0100, Hans de Goede wrote:
>> If i2c_acpi_find_bus_speed() returns 0, then there are no I2C clients
>> described in the ACPI tables. But the I2C bus might still be directly
>> accessed from ACPI AML code through I2C Opregion calls, this typically is
>> done for EC, charger-chip and fuel-gauge accesses and these chips are not
>> guaranteed to be able to handle 400 KHz bus speeds. So 400 KHz is not
>> a good default for ACPI busses.
>>
>> Specifically on an Acer Iconia W4-820 defaulting to 400 KHz is causing
>> dmesg to flood with these errors:
>>
>> [ 4277.235405] i2c_designware 80860F41:00: timeout waiting for bus ready
>> [ 4277.256231] i2c_designware 80860F41:00: timeout waiting for bus ready
>> [ 4278.396249] i2c_designware 80860F41:00: timeout in disabling adapter
>> [ 4282.313900] i2c_designware 80860F41:00: timeout in disabling adapter
>> [ 4282.335598] i2c_designware 80860F41:00: timeout waiting for bus ready
>> [ 4282.357220] i2c_designware 80860F41:00: timeout waiting for bus ready
>> etc.
>>
>> And battery monitoring and charger detection to not work.
>>
>> Default dw I2C controllers with an ACPI companion to 100 KHz to avoid
>> these issues.
>>
>> ACPI_COMPANION() is provided as a stub which always returns NULL when
>> ACPI is not enabled in the kernel configuration.
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> 
> (Or maybe even set 100kHz as main default for all?)

That is fine by me, but I did not want to impact DT based systems which
might rely on the 400KHz default.

Regards,

Hans



