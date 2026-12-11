Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015878;
	b=yBVESx8wM0XsCoIybxZph1grfvQ/xn8F8XwSFiV0qwHiVnXA4I9qoqQu5xcS289pnWTu
	 PJac8d8d4mGNHwCBWjl8xMNRd8pf4I9n0lDoWpUyjsRsXUqUP/mj2diBlxpa8+UqYGqHI
	 SvjdLnZ2apKEqj0ew0WpQoE4j+FGIXf2QzBGxnoNkNjBeZRdJW5LqJzdlAsVasmlKR1dR
	 G56KIP1ofjq6eiGceLG4YUTbVxuTyI660j42Uqj6yMp+ZwczwvIWfCC6cfYzJPMhuST1v
	 3pzXHu6ToxSs7OrKS/Ov0kQoj/8RCMTX9icvj42KH19kNuYAOjtz0YPVHJAJRVT0xRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
	b=W/M1Xq92ffoMDPTVwdTmFqriQocE9K70oPz+uJYecp2KS9h7Rtuw614PBjubBmhGc5x6
	 qm/XcbUCn18PJTinBlmy0mMzxZaCYh9BsnMKErcYZ7w0v0469yWrm4qnJJx0csAdh7ZJA
	 w79rXnO6OMnyc9esvbK4y14HK4yC54jv9tA8gcZZ5jVW14aKZRG0ahAP7FlzUMLu4UYL0
	 hYfTU5vp/itUZCiusRUcMyAHdXoqXv2YFwlmxXACZBCBLu1dzGdD7vyYJ59pMqlrw5Ziz
	 0rizwjfhToMJELUhd6faj4dGkGSv0MeEJSvDvZfAy5umH7y/qgR7RCMtfkGM4IEFLFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2EXkdd9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B76C606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B76C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2EXkdd9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4YWD2013911
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=; b=NR9VkKi63w07LOxY
	SnaX1t/04Psa1lzl57H+85seotn79IVvaNDrZN/FKcsp4uWa4yziOQZ4yxWyYhdB
	ZWe2ue/VhhmsfgZMvM13f3BbRpo0BqPFzki7JsENGx+uu/Pz8Pk34UWfNybJRvVA
	xeFpZRusXZwnk/74LapQ6BoRArGN5hAFQ3QhX39uZA6KnL+i5AleNXGZPY764fTd
	i/oiMuUC7/04bGtop//QFLANph8/txhBbiJnZ7olQEwBl6W2yELT4VFOVsFJsVWu
	G8H5iwIin7apYf4RmGLBvMgD5cAnRUc5W0L+eVKo6ePtXZQmBnNfuRcvy9rR7hfo
	IkQo6g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nrf5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso30769961cf.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 11:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015877; x=1797620677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=V2EXkdd9wORlRbVO+UUgYaJZOMa/EYVz5VnrZJqQd3Yhg8FjlyQW9O+9SHFq46F559
         ix5s6UNjdOFMk8MgT65qnXQLbGInh6sAKfZL0heYYgLcV88SJI87VXjeIxctYuFBIvyI
         Cnxe4g3ncn4ZXl8C6drtYfjgjgcith3Mx0na4R/3PB+30N1ZL0qUMQ/C6vD8F5fcrLbE
         0YMwkQlv+6DsMrpgAjnfSXchQTyIADfmSGdsm/N3eKyGHXRSX3IehOc0Q4yb9/1gDPHw
         aV0qhuN9JtjOHxjNRmnagrHfuyr03P/LadCU71vJ6prib1p3M7oi+eqUvPzZu+VR+zPY
         NohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015877; x=1797620677;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=jQYT1Gzvq4/nTbd1bpDOZmPcOqvDnNiASQSnJpI06sp3mEFB0lrxAjjtaOgZcdbmmY
         gaIzp9zwA+SfF9ZU4XNDJbFmcA8ZpqlRxvqOL/S0LCQ1tArSoYE0TcwV7hpQBt0iWVok
         XwwKdsxUyHffbpwXbul/Ka75vd38GwYptsABMREW7PKh+0cIvsoVfkoRp148YX145HC5
         iymJJlycxpayYqKDOqU8WvVN55mKtlErzNn4WA3YHsp7OZPMimXhDeq7wrHs67eEMJ4u
         BkQTUziGMidp4atno4bCOn/bZqXe+wz2UOAN+5+AMybb7Ric3ZlQkjhUrdEOea8ByxvA
         f4Pg==
X-Gm-Message-State: APuU4Z8IU/41llSpH9ZzdOgV10tcXZnWrhqA1dDEHDQwUQMtVOhz9zLC
	4ONrKSc7yO6Lbh3HCwFylvKjb8hzh1jU8WrNSj50DWvFD1a4EkzV9M3GfQh8wScUlNaE4b3kuUf
	3HkR74+kSoc9eHjs5Ez8Np6JrJLtPYI7+nYjwoG7ynt+i+1Zw3back0OAgsD2cF4=
X-Gm-Gg: AZFdTZdt6pI/DCzJS1n+O7FdZPnUeIWrv3wV7M6PcnXbKF49w3C02u695oVuxqyQsCF
	+w0stEFc7ujOXYh4or/01MsTRFipvPdnhrqKS0UYfM96c/XV7IHVi7os6SrGmYXXzBwJz93qalb
	KH+ZJPtgj01rd2h2Lt5Dh0kXlQGZqgZFXkJ7A9ETs0sadmcu5qme+QlwqLcu68q4Z8eT5k3EoQN
	MjgesXoAUU21pfRihb3gXbbbch0+BnqUqurTYi7sID75BfTPXJdqDMLqYpPAkb0ZqcHfYghUxNC
	7S0J0UC3Y2bX99ysanzOztTNhesQuQyieT0E41Tmjjq5VrXCw5832tPyvmCFIEOT2jFcReSvLuE
	JoAJDuk9AAttImkp5VCzT4Rrv1lLeV8DkmddrKSuVZ8nEwzHWlrQllhXGFyGFUsCfQMkfMkz6Lh
	QBPRe9GTCaXUegSsxacWwVHbbKQvikHQnrrZ0GWj9BoP9OQW2QTrKK+U7KwtAD6WvDnhbDkFEks
	47/c6/SqxCd00AV8ewpbAo2GNYROm4PTznVy/YCD75a8xGfeDFKcQ==
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62022411cf.22.1797015876448;
        Fri, 11 Dec 2026 11:04:36 -0800 (PST)
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62021791cf.22.1797015875773;
        Fri, 11 Dec 2026 11:04:35 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950877sm110080166b.28.2026.12.11.11.04.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:04:34 -0800 (PST)
Message-ID: <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:04:34 +0100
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
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX8mywcDbRALPd
 GZtCncHGNitcVPnNBSbYJsIGCJ+LbIiz0NLDl3KDwwcyUaFSnsq22n2sBgYnSEst+xTcIbB/wfE
 GQusJqp0iIArm9C80U3oUs3dC5lc2n8=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c4945 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=69EAbJreAAAA:8
 a=niv629CSO499cM3ztgUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: PG545Q2cFMP1bftRpnxNzN1LUTXgY7Nx
X-Proofpoint-ORIG-GUID: PG545Q2cFMP1bftRpnxNzN1LUTXgY7Nx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX9cIGvwPyE9iw
 2kuMfuFJd9TOd2ELGjy/yswVNO3joDKiC/IWFH+aKmVedjqI9X+oInB1G3iZBoal8pviuVp8H7r
 ESSRtpTgS7yjQfrn2oq7gSqzO7CqlPYcpB4DdFynjC2Q1U0TqVnYCC5f7zOPDwV0MMPcD4cShrB
 pcEhXJNpZmq01vpGnbsTST+in3H2wRIb3ehNC6yCsRbX50sF1F4M3hGmzh65zL5Vg9ODptRuHkX
 U1MPDCHELpf8vXboL7Alpfi9mXThfL5zwb8uWQn0dN67VdA7TR+S0HbHmXzxQZ0ExLw12RJJuWx
 4rTDi0Oahj/gFcLwb5ts45HzwFIunVu9M7QUOZYmGa8W67jTTz4B3LPLwFvluHb/XIWzpCp+0GA
 p8VBb1NcD1ZmG6oxQrhriyvcA56+a84MintJKnFS6SWoWpAYVYofuI2KdzKRcEfGI0ae/K2yQnB
 ZDHqUZumPWXrBrgrgrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110075

Hi,

On 30-Nov-26 11:08, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thank you for your work on this.

> ---
>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 0f1701b..22bf83a 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/completion.h>
>  #include <linux/delay.h>
> +#include <linux/dmi.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/irq.h>
> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +/********** Athesi RT80 charger IC settings **********/
> +static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
> +
> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
> +	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
> +	PROPERTY_ENTRY_BOOL("disable-reset"),
> +	{ }
> +};
> +
> +static const struct software_node athesi_rt80_bq24192i_node = {
> +	.properties = athesi_rt80_bq24192i_props,
> +};
> +
> +static struct i2c_board_info athesi_rt80_board_info = {
> +	.type = "bq24192i",
> +	.addr = 0x6b,
> +	.dev_name = "bq24192i",
> +	.swnode = &athesi_rt80_bq24192i_node,
> +};
> +
>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  {
>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
> @@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  		board_info = &lenovo_yoga_tab3_board_info;
>  		break;
>  	default:
> -		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
> +		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
> +		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
> +			board_info = &athesi_rt80_board_info;
> +		else
> +			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");

Instead of adding a DMI match here, please add a new INTEL_CHT_WC_xxxx type for 
this model to: include/linux/mfd/intel_soc_pmic.h

And do the DMI matching in drivers/mfd/intel_soc_pmic_chtwc.c like how it is
done for the other boards with an Cherry Trail SoC + Whiskey Cove PMIC.

The reason this is done this way is that we often need the match in multiple
places, like e.g. also:

drivers/extcon/extcon-intel-cht-wc.c
drivers/leds/leds-cht-wcove.c

I'm not sure if there is a micro-USB or Type-C USB connector on the tablet,
if there is you like need drivers/extcon/extcon-intel-cht-wc.c support
to send 5V out when a micr-USB / Type-C to USB-A host/receptacle dongle
is plugged in.

Regardless of if this is needed elsewhere, please handle this the same as
the other models for consistency.

Regards,

Hans


