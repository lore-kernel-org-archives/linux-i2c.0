Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015382;
	b=RfUYR3YLSUW627yZXNawlIqSZ+z+fZj6E8Tqs/x/hhHc+UiI3hSlzAWJDsVj0WKSWsrq
	 bOQSdFCxf4Gjscmliyw5+I3r77FqVzvF+d3bbPXX4LeSeUZ/PbXNBUHTG/d6fgfgXotXk
	 zzA1HaTq+0tuVfpRhf59YCwC7fWNG4r4gWw1lsvY0/dTz3tjBTXZToYkyU+CQYn6sQZB0
	 6FCgXhKNk6ka9GT6zfmQsxhBOvyd8vgAEAxo6x3umi6HadLGtprepfBZ32whX00Eoy2A/
	 833vFj5TJGz0hGPc+c4t0+GoqvSv/7Vksk5FZf1XN552i1IODNDkYTpVb4ApTn55BTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
	b=h7n06x77VtOxvn9AuGRIpd1knKGgRz1WW8hlu9a4uTTi/5OH8EkcyxAWO+GoJJWc8AV7
	 ltZdDCgswOPdOBPAgpACSty67m8iJc2dg2U6WUWX0wwrsh9KlnTeQDFdFlk31Upch9JRc
	 WMhBQI11F6hC4pgKvnfwmF/ZN4mATJRQomW0qANv3NRxI33Nm4SVmyXd5EZh6T7y2dzAr
	 AdFvJ4SbMNnsJ3FmCQ9nvTMhpE3M1aDuKeE+Y4184evpMYlYwlO21l7rhu8OF1Cq8QGAa
	 DxJCK5haPR3SGBRehzPyBSruoLV2Kq1G6XjZbrZ3tKVBfy1SKxf4/DgHORmtxsAFtJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7700D606A31A
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 18:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7700D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuOkT787675
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=; b=NGqs2s9hixJhWKAD
	hOb1VBmwFlIzkQ+5184qmgKoz5oX8M0GWCIWD1VTV8pBgkmuNSNpZCiJeCaS25NJ
	GMKW36qrVX+cMhqIi2PnhwiNfJHTNS06rkoaekmU+cgBGcO3gcQ39oTTaFRTAKqG
	Fu8Vc9W8ZJCrk8fSjSIIP5CyEz/vROTZpRJzifzhYQLsAgYLadsQo4udj+Hk/y/5
	sOz5vp1rKX5y2GmiMXDDEU/3lS3v698rFOawdn8i3VmG6o4uaRqv/UtggElg+evM
	r8Wzdg/w+KtQ2GFHpUqPZnHpJbycj4jygeksJkRG5UNN/qmHwkOJZN9CkYCDa1d1
	AZNImw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2w3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so23301351cf.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 10:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015381; x=1797620181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=SdM+U5dmM7Qjz+hIKnc3KcPhZrJBECn9vexPTr8GSwBKDXD52TTmaEMDM16nv9z911
         ZvOQHIAT0QK3i9hicP5Du5ggI2HnvTDYJBgnscwJCbccRNgKVx4UqZryaO317g8rJx2R
         9Mn+IPfUJNeVROlRxtiTf7381HWT2HKK71VGTfEKWrqJpFxpdTUTiK0gdM/eoCWays2z
         ePTK6FTvuAtBtRxfidCBuEkj265D8SMRZmC3ASS+yEbm/IgaF6VBpODY6W1X1WpPGSPg
         UP/tqjimLOnBHfk2mTfG2yT+uX9JNgyWaz/95jNE0nVNT3LeaSAvQGDgyZP+xR9Dyj9g
         O/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015381; x=1797620181;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=JdAHj8stk80bGbH3o+j3etKMkHZM4aZsm4wZgM+UGE4SzPzmjh9BPGd1A8/hyCyCQC
         wrNCL0x/0l81iG1awSOwloIjR8UkXNoBWtm+swPf71mnn92kNnHi5FR+bVjVUtXA/ECl
         TYkzyHEUVyO43qSNsS2j2GT6TkyycwGPKPRnHez2xNaI0pIYgVKcZZN4qefLglKnV8/Q
         yfeZVwt/MvTA76hMqVy9QWWBYnKdDuxPkEncV6nwmO5e997wOT7USeXS89S7R5sntwBQ
         4bK2sq6/R0yKVnrTlYnPlkM14TC9eg6EK9K5qbeP1nwJCamcYn/hrCg4p5Pa/HMHEKzf
         qfxg==
X-Forwarded-Encrypted: i=1; AL+hErEADQbvXKuYD7tSCf5PtieeH2A0FJKXBZXPpCuN1pSY7NrG1jhAvCgtU37JbL2Qm2y15BwWo6NwaSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BfSyhdxuJSqkOJUOqHj1fUhQKHJ/duEdzal/mEvTb48wTcPmh
	MRAWrFyOrT0n7eLrXS5K/V9LSyH1x9U82y3cERVXkrNBYspIEjqeqO317LaFxsWJX6uolVJHb5t
	eQslQ/SYzoZkPxUT/4j7A1e7oPpdtfaFw6WuN0w3hJZkvoU4UiRKMHwPFO0x/QWE=
X-Gm-Gg: AZFdTZeQ9L+W4/CZv+qAYsIwFGSB8cgMDx050nj5Qkc3jn1ohrJ95Rw/dcnQK9M7nMT
	QiR7nIilM0ijqTbTe3z23vHNR5Bh1TJttywexDZ1tGF857aV1LijBl8q2PkxfsZitp9LqRHS2N0
	9HajKu4K+jObogw/ghe9BRj6rk97V2DDUbN3RzxpBPGMrMYojBvSlCh5V+B9qdZl60UPEGYjVt8
	LHsNw2CKUcTQyd3Zl38TZMfFwPmoyEFegARDsbOW4a9hql7fp/T3GlvIUaCo0p6GfJrOB04Iy7C
	tXZegLNyoVKYVFc7EB2X6O7qIQszERI9u9zs+nxrjVnBQMC7Tf592CNneOHB5FVMCDj8l6fKzrZ
	br5BOMO8aiipxPBZpUMYqjnxtPLZvBmnRCUZKXwFvmyPKHJhf1iCrmnfpPd37HlXxKN1nrQxrgM
	KT+CBcR1XCb3pLuuemnJ08NBtcA5HPj539Sku/NkU2QZejM/nomzQ+U+q7NTzv7gU0HNIQHDDiW
	f5guZDef1CyAF/pioF7IeCHEGGDwledQKC8UrufX+7zeCIwmSq51Q==
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587511cf.71.1797015380701;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587181cf.71.1797015380240;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm110145566b.31.2026.12.11.10.56.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:56:18 -0800 (PST)
Message-ID: <56920106-65b8-445f-b94b-90fa906442ba@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:56:17 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
To: Andi Shyti <andi.shyti@kernel.org>, Kennedy Cheskaki <kkituyi@hotmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
 <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Language: en-US, nl
In-Reply-To: <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6PIKKU3n_027-HJfG3I5WU_TMkTe4dLx
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c4755 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=69EAbJreAAAA:8
 a=Vb95vKTBQuLr27NvtmkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX49i0k5MJlS5E
 bmFQoqhR93cRbzgbuLp6Kle+leOTxEKKzfacsTBUmZP8FY4Rrq6njIXeuF1Svr048MrAGA/BZwt
 6ZV8XS+SXTX1O4KvdALx0jeq9f1KoiPJscn6fweIQAUJGkjFa+fToueO4w1WmYkOm1+72qj+q1x
 3V9RNdHcBS09dz3t6m9UdwI7rus10mrkLxhPuHhxANrA6nHTd/xGLxRnYY0S77HkyvU/ywWQfuP
 9elcImmhZ7TSyB8rRvB/C7Mf3x+VdDPsN9CzMqg2IJ9Ib6azAvepaYLEFubqrONMH2nRBSSmut2
 az1z6ryLBHgZ8TfLJH7LoSGOfH3YOER1DCdLtbFZfSrNzYq1jC/XGrwdbXs2T6hYI7tPTge0K1i
 13XTg001DMZqu158FBNNByxnHgN07MkFDnoDo0kcdFFKMiMzVPSTat3GndcdFgWGye4M2ucvzF1
 LOcIQJABM00k7PYuzCQ==
X-Proofpoint-ORIG-GUID: 6PIKKU3n_027-HJfG3I5WU_TMkTe4dLx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX0dN89PfNGdYh
 BRCM6xaX0ZCfykDBtlwacYEnnIrMTAtAjROBXJO9dQU3HWyvfAdhRVqGFuSTaDcXcyGriUKaGas
 VfmMriPQEbYCGcEpszF6THYbdJDKIiw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110075

Hi Andi,

On 10-Dec-26 22:46, Andi Shyti wrote:
> Hi Kennedy,
> 
> Can you please resend this series so that all the patches are
> properly arranged in a single thread under 0/6? Something went
> wrong and I don't see the rest of the patches.
> 
> On Mon, Nov 30, 2026 at 01:08:22PM +0300, Kennedy Cheskaki wrote:
>> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
>> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> 
> Please leave a blank line here.
> 
>> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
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
> 
> Please use read the coding style documentation and use the proper
> commenting format.

The ACPI tables on these x86 devices are incomplete and lack
info on the charger chip.

So this driver has per board info to manually instantiate
the charger chip on the few boards which have this chip.

These lines are used as a marker to differentiate the
different blocks of code for each board.

There are already similar lines in the file for
the existing 4 supported boards. So this is consistent
with the existing practice.

Regards,

Hans

