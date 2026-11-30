Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042463;
	b=BgpBHXytJAnPVY0QIu87AsRNXH4eqsmVZT+/rIDHlhNjWUPuZNylNJpOEuoN5/K1IKQj
	 OPWeO4SGwOAOVG4sLoEjTJItKhUx/UZXFxdIJflz5KuYRy8daV/100xs0U9Ivxuyuomys
	 /D/IqZRP5RJxo/K/2LiKr6V8n1YLRExVaJ5R0XiD1/+3QSDUdUur4YujadfO9raJf7gaF
	 XrUX7Z7Hg0x/uIz8X2X1L0+hJALbYGznZ5wcN3pCZfLGXzDeoPs86fAA6rv6LwVf+zGyO
	 tXQpL816nlI1nz1tTv1hnz4Eo+CfaKmP47YIi2ovdkT8M3sTlVJbdKjkFTIlVAbNeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
	b=ylk2S3+sqqkCn5hlmSoQOydI6R5T/lQBEnhTb6Aax5WMZuDhqTwvR3JvWX/kblMsOU6p
	 bzViOijITepubMcXpvVui5ANL6I0B6eVG49KOkA/21xZAwO91BCKpQgjDI7kuOAMs0Y/N
	 YcUoNkH4GHks4RgDp2YIMzWQR2KS9Gg+LGbeXf1p7zCi5TlzuUPDIqHTZJUY+U5ThRlux
	 Jt4asahM04bJTY31WqyWg7W6G2KjT3oDPW39I4ZtezEc43s+YyNjQnUGr1Fv/jQ16N+lu
	 J8Dp1ShOKLG0Q+QETcmPV9KYNRFmPzz063w2+L8qaVa1uG5+H3ktUQyV3szkwW6AXlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XmTO4/Gu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F40D606A325
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F40D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmTO4/Gu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uskj576009
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=; b=XmTO4/Guta1u1bc7
	QCWVBrA4Z64htft2OfoRSffWa8CaCkfBIYPjC0hAEHWPX84QecsPTrHSYD1550EO
	XNMfbp0lHunk1MARyZ+ObyfX4J6vlPJ0dy3HPg/clq96GscMfzYd0z/7MBdFvSgP
	Ma36yLUbW/AkxI6FMbESanQLP9LImOyz7uVqTZ0s9VIVWEkRoxq21P7gzXr4N2g+
	PmDO041GCiUhOlVlbSFNApYTaPSHf+Kv26ATky1aQbOxSUjs0/vvy5GJkqlJcLzH
	z/2GEwY9x9+FomQkVdwW8d545+X4+6cnmvr8VzShvJsrPaYqilD0NF6PedBRWZa7
	ld+lMQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh90b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23650701cf.0
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042460; x=1796647260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=YSmADzzy7X3vijiQA4r4wCOt7e0ZiEQW/kVKQRDKRiPT+p1vo0hqOf14WgvrEGRKoW
         GhaWjaCm7FsxYIeMHPxyDQo4iYLO/czzYWCxmk/7zht9bU6TsF0/dmKz2157fzCz0p95
         COEdWTFYowoy19Wog5mNmWXPjmWTDCSyAE794PQQwkH4Z/dfu3hbrp0SmtJtWYQeeS9L
         rwchWDO4lLd1ksl7jS5ht0zUIN7n9KUeLNiU5VNshyclt60VCHvcmgh5XUqju9jbSJ4J
         v+MHdIhJZ5nYtofI6N5Xgz6fhGHDGyBu2JLwrTXQXjht5ifSJdGr/iiTw2mYuRTdhHLQ
         2ORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042460; x=1796647260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=qJq0YDjkP7AEbhHs74qoz5Z2fAiTi9W6TFhl44GSRizf9Edg8TC3q9rNE/JjMm1lpa
         D8LprRpl9mfzxGHd0iTrne3+8f6j4mjqMSyPXzUbgK3c1IKqmgZwcoLNA6it/ERVDjAF
         JcDFWpRngl+reDHch5US75Vb5HIUxHxfdUYlZjSWN3GZ2JqD0me/YEpvYj1OKa/uKZoA
         u0bpD2ePk1fCmiYjkUJttFI0X1JkaTpMvYfqmaeFgLqpv2UjzdBNZcKOsN9Otfmyfj7n
         KbqUxyjTbjeUk8Jl2tHIGSVX2N7JQFroiFWxR7tx/Rq6xMOtiMC6YHFECktLb5Nx3m1V
         WJYw==
X-Gm-Message-State: APuU4Z9dgeBr0AWB70A1keBToaVkxciw4Bd7/LgKiDqPwnYMCO60z8MD
	jD89V+qZDKuGS25Ec7cct2Qbci2HI/whEDspoCmkjQmX280OK+H/sPhs7Gun+JcZnXP3p3LCHet
	9AcWoDGJn+nYm7cWwWa4K/tx2+z5mfYXuB+/ANMTwnZ1x5sAgFN/pcb/0j02DSn4=
X-Gm-Gg: AZFdTZcNrV1XJWbjuwLoa6CriAWFjEpLC74462eFLrs1XwqCXx3NeIXwMdbuwGbOWf2
	L+76ZZNTnsvX1yltIt+l3SWf4H1KQT/Q7QfTc6CpclhosiE3CJDLjM8kikbpdxH8WhJfrQXt4v4
	LiogsiNuE9ZocH1XaAGV6BYxGhHgeFjwZggFWI5xBwoo0a1ZSsZSJ8azV62PJGxgH7TEsGniQ8G
	rmIEtvtcJOUmC1Mzl1J43BTiabpfi7E6s78Buz1Evkc3NqCvySdIFk+ow409O520p421fath1KV
	Am2+X8qYVIj01eTFAjJE8JIU6TNRzTcRwSwTF/ckEXXTOee/6kQGlznjglZ1FfJYf/kdXDKNEkj
	AHNSKkxZZrIxjX/Ga5Oj0qFUNSVK8uhe1uUuXA+TYBqWach9UqM9twfzMAsMBzM6GO7k0pvw=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665308621cf.5.1796042460299;
        Mon, 30 Nov 2026 04:41:00 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665307981cf.5.1796042459720;
        Mon, 30 Nov 2026 04:40:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd07b242sm8076534e87.79.2026.11.30.04.40.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:40:58 -0800 (PST)
Message-ID: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:56 +0100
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
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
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
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXxWfBND2IR8OG
 ofZqnOgp1Ndyikb+FuvyCI1wpxV5OJwixd/UH3wOADxhzee5+Tea4GLqo4EfpNMBOVleUa1KPK5
 SjY58iZxwkjcBYRSQMDCfGPGoG/qc0uMVkD/nHTLwC3FFLx+oWPmhjmEwsDY1a085S8dgrNdv5o
 Ib0a1dyKDp920er/XflRveecJwJiU6Gn9twSzELDdngc6aJA4mHJCiGjtc8jkyB75O8LGaXQWrj
 vnXM9LgpvNf1ALybV2HI5ysG8tH+DedTriqzYViKXUounHoLlYNkRjDY5cNruYP4jgcXb/Eeamv
 mpDeB7GngXG5/ghl/lPKPVnJ4wroeO7xmfxUVu6Z1QU7BmeyXsmrpplxetFTDY7dAle35J0NkMg
 NSH5WcUBAURgBcu/REqo7JiOFKrtCMFzB0EFRF0+TjVBeKKU8inQdo4guHWX8ZSUGaW0tpTwpMb
 l0OMNIKk3Ra5xKUiyHw==
X-Proofpoint-ORIG-GUID: l35_uiAA6ACMgh80eFVDMOULgdHEZ4e9
X-Proofpoint-GUID: l35_uiAA6ACMgh80eFVDMOULgdHEZ4e9
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6edd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qs5JWBi5AS5GbOw7t0EA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXwbGI3tcUJxdG
 XADnWqcl895oZExzy7z0MnUotRtNYbpI2+Koo5ZX1INqaNSAZouTuxDtRmD1YqaqidavS52JbzA
 GIllb6Mxq5j8AOYsHIz2XRvy2JX6P5Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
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
>  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>  static void cci_remove(struct platform_device *pdev)
>  {
>  	struct cci *cci = platform_get_drvdata(pdev);
> -	int i;
> +	int i, ret;
> +
> +	/* Ensure the device is clocked before issuing the halt requests */
> +	ret = pm_runtime_get_sync(cci->dev);

You may want to call resume_and_get() instead to make sure the
device is accessible and bail out if it can't be. If you want to
be hyper-modern, there's even cleanup.h macros for runpm now

Konrad
>  
>  	for (i = 0; i < cci->data->num_masters; i++) {
>  		if (cci->master[i].cci) {
>  			i2c_del_adapter(&cci->master[i].adap);
> -			cci_halt(cci, i);
> +			if (ret >= 0)
> +				cci_halt(cci, i);
>  		}
>  	}
> +
> +	pm_runtime_put_sync(cci->dev);
>  }
>  
>  static const struct cci_data cci_v1_data = {
> 
