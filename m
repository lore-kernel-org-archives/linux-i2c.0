Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016656;
	b=X+8M6VyrGKglJAwUVF6BF0bgkka0l/zjOEYgePKBNbGGnnDAzKSl/ixbiGwLtwSZg05y
	 4raZecVr2/JsF9IA0mPhlruqNK+C4ABVAJNK2S1Lll/nDfQEOD0mhZ9XcxwfYBOhwRaW8
	 HgR1eXr7J0t7XOGgHkAoAUKW8PzWfWX2WGmjVX7dbSaaDgTGKGA1PUcHwZ6tKZGpbrb5+
	 JB957bLlokwTUcSe/szUEpJWE8gFYuzB9xipW56CegcOS80BzuUYJyhG+SBpIINiOh2LT
	 abWmExMRFaw6Lcy7Oo3k5qGQvusz3U8fxZPRLxQQAw7SU/MLg4/j+EJli0czqknHSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
	b=XD09uh1D6k3/hJBl4m91W/AIEUT3XIok0iXIGVOkVO0SF5dAl90sZDcclHZOFSbjaFrc
	 MTcrASeZfmv4y+lKXlJEhTNftG7E39Dq1EiemZyvgDWSONCcA+cn5CYvyHFL5leGWPUGH
	 k2PRhlL1hD0BUjI1ZAAMODNxn8VkWBePOBFn004OsOu1w61Cm+w6wn6Ya/EzmpvPnThbA
	 3cwl+RTg7G1pL4dHiGvWvvvAmmwfcVbQ+SPd6prWqVl5HoFp8e+YJ1dt+joUBUz6Rxcae
	 8vJjQpQrqFKQyGDM6op5N9M1lIs/oUx9V153J9YABqYVISl2nMlod14OIlFq9xpOPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jW6x1SWO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kV94jdCY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CDC606A325
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CDC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jW6x1SWO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kV94jdCY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH47494070970
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=; b=jW6x1SWOfJseSnVZ
	gQjcJXTT29CpTBhaoPkuDTP0JIEGpAnfx41GMyXopt65zTmXAWxpcIVokfmQcIih
	0wxN/g6XgpWYW4iZHD1juorQl0TIZvOvwhIAP7clp40K+GrYVb4V1tRWrSrmNqyL
	/3vTq6qgw4U6L6jA8H7MfwgG/X8OfuuxEGvscIK4X8rxSdxv2OOVogsjsf4Jt60F
	s+vSwoGe5Zdwj7EF+6pV0IOR7tRNL1AO6H9Vtn/e5j4oHSK6J3eX8z6YO3TuVFE+
	jyyk8JjvU064tmrEDii/lbm+MHoEWGM3XH5lvjpsf5e+B/bXYwanfuFgtfyRQJLV
	6Hrvcg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h0fy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:17:33 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso46902461cf.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 11:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797016653; x=1797621453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
        b=kV94jdCYg+kwVr0v4C+XOmwnh8hWoC+8ykRL96egk+AEp1DeQ3L0b3gxkKFhFbvLcJ
         SoGyQoSfE09MQHPxU9LK7aNPr4s1WGGapAjkIlZX6IxwutT2tBlC1IKqhlI96TTOkoVM
         BFvSIcbVkTa/uDywv4wAmH4dgu9LOfYc1xlJbH0YYOqfANt+Rb6xLt0q2jgs9PZdUHV9
         Ow0Bs7G1RxlvnmgksLh3bRLBrLKfNco5Fo+2PyGMhCvFpK6EthqOphqe0ypxFnryS0Ag
         C7QxNYRgByH7HPmRxhT6irHmHkI9uOQFRk5vHwi6sIrJvM7vnmLgUm3XjkVT53EnF/qP
         bphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016653; x=1797621453;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
        b=zSSuZOH0DidJYmsQz8IEmbEGQQUBNNhjxHLRiG8br/Jet3DL/IJru3H7AbO97wMNvk
         vVFfT1bP8TVSf7dSfhBW2hzQoH3/jT+pWdWJ+mCCP7e2wVW/681v67w82njH6lJNS4fx
         hwv1GJ7E32DnMPEHqwTDjGrMy7z7+rZoH+6pOU/jcNK6pqQsZngpq76NawMQr5geq2e1
         C7VeBJgu1vkV0S8gBeQpp5CWFN+5XNoOnHaoUdzu0c3NyX/mhbD6at4pJcLZftRPZLiS
         Sw6RFHnykWwbhDCBNHRVWnOkvBnUREXHF1yLz5b53rvXjFLTuPT/Sbqwbhr1+K8C8zXV
         V75A==
X-Gm-Message-State: APuU4Z8BHHPDsdiN6HdNBphu+whXsttJV4GjOYQi/GZfNAaidd4Q/1ZI
	y4vRcp+2C6uv6b3sNHzGWNPWsvw1vJbj2VzLqCM4RZ/XNOpQ5rqi+nJTsFJYV71ejZO2vp8RyRH
	+wiHldM6/RmKupxbwNuwKJ5bwZtr97/yh8qK352QbWWxCTqflJRryZjzK7jVIlpY=
X-Gm-Gg: AZFdTZfD8MOOqVVMiDd6HIFJ7DnYinomFpS2MFsSPZHbr8muol/vUOrHClCfO8bu8An
	CBjFNSPPDoPekNC75cpeJjRgfcLx9PnwS+GoSHxGIrwTdtl/n9CoixW6+XQh1+O0SY7TpGr08Z4
	Razpvp8qCuOyQkqDXvR9RH4lHXWX5PELWVF2kAUOh+D7N+Ybk/nSqeMgN9k6PQp81ZA9C1SbjK6
	a5t19/6Vb/doAqC/0+4t7IhnvchFB4ehWRR22AbPNVZr3t5z1ufQm4Tnw6HmgG443J2ECouD/3x
	vRRGJZpFY6wNBJRmzesd7xtLYemvP/PhybNuKox8nz4/DuLlsGA5kjjh+ba1IaGwv67J96XfVeP
	EoNZJAXFszZ0nSpJ5VaHgBx6z2Hw5OuOqu5/p3AK1t7/WtdgxMVypmsjxzKzLgH+QpQNwfrUS8p
	EOIWmTzIOK/0g42T8YcYC/MXcDOqcAYOASHo10nq3yrTXVyryjlsa1zoXPAS+wK2m3X4vuoeyus
	2ihEbBD+QonfT67aGtMWczLIN92KN+0MPJMB6q8vka8rVlUFyJgAw==
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr65871341cf.42.1797016652710;
        Fri, 11 Dec 2026 11:17:32 -0800 (PST)
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr65870951cf.42.1797016652163;
        Fri, 11 Dec 2026 11:17:32 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm113567466b.1.2026.12.11.11.17.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:17:31 -0800 (PST)
Message-ID: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:17:30 +0100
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
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
 <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX5LUzUoMgHzpu
 ruyj0wCpR6X+EWYGw2hOMzMYCGjkWbCW49X/qT3ZgKygwa6yhkQ03kPHvMDVcv0YkPOK1632kdY
 V7fp766OSPW+K9c8nJiPybmEdYQnlBM=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c4c4d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=69EAbJreAAAA:8
 a=uMZEXute2yM29QK2yS0A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX8K2YZjI7GHTe
 d9RE6a4V34MM8pylzv9v29EeWFVbzaIqJhAovtDvFbCJfK0Gw/h60vSwu1o20HmLr+pJXCmyIx0
 2Ktc7Lc5ApXtcSHNfOa43xQtwVDh5gdvKrZPwHZDN+Mk/txg0m7TDzD19x5ch4NRJbwPvHMIUXb
 Yzgmf7oSwLoz2FZIgf2XwYCkvB3kk+A2ZBtTcvSeliKpNEbaIID6cQA0YILLVXdw4d7hDyHxYfC
 Fw+gcMTM/khebi/tx8vQt0K0pG4Jdx4AVrjCNB3asDczCt5sYfDTzM0a3Qr2dK53nbnYsmDmrYJ
 5JrgyL8QRaIMgC3NZHOVy/GYylkuT3DtbGB1hjDtpyKXeVx/7scRWf7rnayXrAex8kVocqMOwtj
 +/Ed8szacDuc13gJV0YmFAMCl5IobXFpnd0o8oqb0cN3KRkw5mAktqgSEIcZON691a6i7890V4k
 PM8m1BWCc9mOtd5Mfgg==
X-Proofpoint-ORIG-GUID: eH5OwiRwHTr-i5SxaqixpDx8QPlMMM-O
X-Proofpoint-GUID: eH5OwiRwHTr-i5SxaqixpDx8QPlMMM-O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110076



On 11-Dec-26 20:04, Hans de Goede wrote:
> Hi,
> 
> On 30-Nov-26 11:08, Kennedy Cheskaki wrote:
>> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
>> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
>> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
> 
> Thank you for your work on this.
> 
>> ---
>>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
>> index 0f1701b..22bf83a 100644
>> --- a/drivers/i2c/busses/i2c-cht-wc.c
>> +++ b/drivers/i2c/busses/i2c-cht-wc.c
>> @@ -10,6 +10,7 @@
>>  #include <linux/acpi.h>
>>  #include <linux/completion.h>
>>  #include <linux/delay.h>
>> +#include <linux/dmi.h>
>>  #include <linux/i2c.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/irq.h>
>> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>>  	.platform_data = &bq2589x_pdata,
>>  };
>>  
>> +/********** Athesi RT80 charger IC settings **********/
>> +static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
>> +
>> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
>> +	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
>> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
>> +	PROPERTY_ENTRY_BOOL("disable-reset"),
>> +	{ }
>> +};
>> +
>> +static const struct software_node athesi_rt80_bq24192i_node = {
>> +	.properties = athesi_rt80_bq24192i_props,
>> +};
>> +
>> +static struct i2c_board_info athesi_rt80_board_info = {
>> +	.type = "bq24192i",
>> +	.addr = 0x6b,
>> +	.dev_name = "bq24192i",
>> +	.swnode = &athesi_rt80_bq24192i_node,
>> +};
>> +
>>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>>  {
>>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
>> @@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>>  		board_info = &lenovo_yoga_tab3_board_info;
>>  		break;
>>  	default:
>> -		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
>> +		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
>> +		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
>> +			board_info = &athesi_rt80_board_info;
>> +		else
>> +			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
> 
> Instead of adding a DMI match here, please add a new INTEL_CHT_WC_xxxx type for 
> this model to: include/linux/mfd/intel_soc_pmic.h
> 
> And do the DMI matching in drivers/mfd/intel_soc_pmic_chtwc.c like how it is
> done for the other boards with an Cherry Trail SoC + Whiskey Cove PMIC.
> 
> The reason this is done this way is that we often need the match in multiple
> places, like e.g. also:
> 
> drivers/extcon/extcon-intel-cht-wc.c
> drivers/leds/leds-cht-wcove.c
> 
> I'm not sure if there is a micro-USB or Type-C USB connector on the tablet,
> if there is you like need drivers/extcon/extcon-intel-cht-wc.c support
> to send 5V out when a micr-USB / Type-C to USB-A host/receptacle dongle
> is plugged in.

I actually see that you are setting:

static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };

	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),

for this to work you need to have an entry in drivers/extcon/extcon-intel-cht-wc.c
to actuall register the power-supply device.

I think you can just add a "INTEL_CHT_WC_ATHESI_RT80:" lavel to the existing
yogabook / yt3_x90 handling:

        case INTEL_CHT_WC_LENOVO_YOGABOOK1:
        case INTEL_CHT_WC_LENOVO_YT3_X90:
	case INTEL_CHT_WC_ATHESI_RT80:

this assumes there is a micro-usb connector. If not then you just will
want to set a property in athesi_rt80_bq24192i_props[] to harcode
the input-current-limit of the bq24192i to whatever it is the power-supply
which connects through some other connector (power-barrel?) can supply.

See the bq24190 driver for a property to specify the input-current-limit,
note maybe that driver needs to be extended to allow setting
the input-current-limit through a property.

If there is no micro-USB connector then you should also drop these 2 lines:

static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };

	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),

Regards,

Hans


