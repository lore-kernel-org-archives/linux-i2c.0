Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439123;
	b=nY2UXSsgejTBBI1Stp1YblbO2JOOdBhT6pJrm9FQajRUBh4wljTUFA+aII8SZ2g1F5+S
	 s+AGQTMQM5nx7g8hwvhIzyqQpkMAOLj3BY/OP4UxzRVZPSCFdyYynsBgkWp/Z8kseLo6o
	 h187dbWr6bSey/gDAvwR/3lJ4UDz90DvFDbhfOQlvZUou27wK7PlBe2ftAYYaQq58FZsn
	 m6/3VfnY6ijFLVQVXWVvV2Vcuq2qWOPrKieROChodIfhD3Ti1UnMYLRNHIhdAJeQSGvqs
	 z7K4uHS7qpFyGOcefC1EjgXK+VfFPRjylDZfBMpRI1iYtUEP3O2ctWYdKu3z+mZQZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
	b=bOecIQce8nwbvSe0ShgI4XPXbFhE5sNJomXCwBVz7UASbeWW5Ue568llXDrlIIo2wyRQ
	 RDcsxTP7FRIkmxR1AkwSHjM6XyScSfnk6yFWolQFijhGuY5v6wNR/UirZbL/tuiP6Nupg
	 hmmAnKjZSiq0HVOL1SVwTbT6uzApQxHBU5XSgP7xKi8fj3vcC57cGbodkVWWYKPuXFWXB
	 yP2B6M0fC3sRgtecoJQtEUaQCVoVOnQ7MY3kYyhKYunlfPCqKBzwpFb8/J8YU5sAdv108
	 OMnG5GwYsKG628BNmPemNnIM4TACQx55D7tasePpKuOgK9rHx2eezE/OkA+eHiOQcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0007606A32C
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0007606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp54F660688
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=; b=b+moeczFy4NVKO3K
	D/DOt1gOuRdh2kB1Wp0uLgEoLIUQOVoIbJz1uklpUt0LDHpYaCc0V0EDYqsZvsdH
	kn8STDUb8sM2fMomw2LHd4Z6CORjJZfH1U01z0r0jnk59Utne1mCB/nKCeGdUi0V
	X1v0FsbxzG6gHGCuZ+swJ+nPSYLPdyU7MggDLLqL94wzRuqHHSs+PpQe3RTucuMO
	Umh8JTNdvPFwcoLN2Fo1FcC6PxeQJC6Uld8bcb3tTtlr88cay+lm0SFt8DU7cEha
	VaFQRZFO0Im8FtQ9AIinOhZ3xMz6VZAQ67nMOVMoIKctW5BEGxYNjl65UVsFMB5D
	3Giz3Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3nvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56025714867so8343231cf.2
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 08:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439121; x=1798043921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=EakRlJuY9auQztgJ1yi58nAlJZzj4yvrlKXFhQqQadWi6a+UND3sYJbgFg/N40VGWl
         vTX8wvF22/NToCz+k77+sbQbkZooU+kKA20by4SVjNo22Uh9BoV0Gb8YJ+yG9AXHJY6N
         fY7Hp62lJihtKCCBAOFFvYHfa+eA2+u4nNyhvXVpguPXXZZQ3mEW1PVSTbi1mE+tSVr8
         3wqVskozpX3DeG3dXNJKEQ3KlU4ZY7anXb7Zr0Ez6NyJuzr2zraoYeQuGumO5tbXgEHU
         gvxYDqvCu6/8pGm54AbewGi34NKVZqKHxQLdPHE8QKvOdKO1QJirmoKpSODXLKei1yMT
         QEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439121; x=1798043921;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=lWMXX/6eW67vx6JmO4T0bp1eY0UCdQusr9VxztUq8P37MV04Ka8mPrNXYfN3k6HtFQ
         GJLL2r4I5QLI97ib/yaW7/FYEErNVvubTscn6MkbDfodKtzZks5cXocOHEOQmOK2HHAV
         dt0gCq9+BULfRQUfZrMy/d+pUTZDXbCRcWvH3KbZ/v1NcO5MhaMmjDvSn60HHeq5NLWm
         GxybLJrBUUUkMeR7Ee6AkV7dttlzF3yoAy0MIK/clURX4nXs9V07MD9M/WnE02SkMl46
         3HR02ULjn5IAsTqDiuab48CmWAjsEigqResiyN9ooZwyOE/+jxHEwL3851wuJBwqg7+4
         dLlQ==
X-Forwarded-Encrypted: i=1; AL+hErEPdiw29hQ5rASzwQUETNSGn1uIgR5oGGNlzbBUFU2HMaJYyV7hncxj4qpXO9ApJjGm4k0GHVoJ+1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI9gke3t8I99KVhB0kZcYxu4wrvAmz+Y4Hoj9tOcwYMAmAY9wn
	05wXSsixtqkY6GWo7bMMcVhKVFDkXZYYtTj4Ulh56+f50aIm13JcpUTKX2IhI8EpXYiMfn+POYa
	ioPsT1Q6yBdJa72OM57W6B/+lixuZN80rr7kVhYy9Go8QSwLamzMZwjH0djaOFzs=
X-Gm-Gg: AZFdTZcApDT3eD0gXAbvHJLn0AsFO/5DN54eAx/4e1WurPA+7ZtFX8guVoLfEFWCGTU
	W4OWm/CPtZsyy/GyuTwa783n3TG9MyvNqwno5tlgeoiA/vbYRgJwjowRDBuDs74gzHcomWyGN+P
	kafrfweB0B247KKF2M/pqfAT4ZfhQ7JGu8N3fO9qh6st5Q0Gd5lzaEQO0/lCUhH0CVTGluL92cC
	UljfIuGBOJBHfoJEnYzBIut8nkrZbav6Y6TUlQkSsAradJ4gZqM9ICQHINpwNajfSoie1bAacPq
	pyuEqomcJJjrHSYgTQfiuhg7B3uuviQAyo1+VFWxCCwL4azzVNdyu9JLk71V+e/88LXDW7i3aJB
	CyAfQ/bo0Em9MWZ4W3az8g/HB8cuxPnE4YLaHmlGBG72pPKg/08LPdSm+X+Nj2FrAWe5yPiLSS4
	8V2srMI9aTK7J5Jf8RtfHd/PCurXil8062mgK2hE/o2swwRjXOBKuNYXLudgI0wQ71izTJeViAa
	Zo8eN/e5sP6FFzczR+ck3jJ37gcKBME9p68Ic1O9xVl3XmhMDtHug==
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572961cf.48.1797439120722;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572531cf.48.1797439120101;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm93543566b.17.2026.12.16.08.38.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:38:39 -0800 (PST)
Message-ID: <5d189db8-a7b7-49cd-a548-eb9e350184ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:38 +0100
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
Subject: Re: [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-kernel@vger.kernel.org
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22be91 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=69EAbJreAAAA:8
 a=EUspDBNiAAAA:8 a=bBKSI6PuS2ACXKguLicA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 03N2fHBK0CPZQdN6wxUvfDz_RLpiMXTB
X-Proofpoint-GUID: 03N2fHBK0CPZQdN6wxUvfDz_RLpiMXTB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX36HqvDwLBkJj
 jlPIwt4SITqT/uUG6Gb3UxBVj01B/hkls6Ey0CGIudYgpDD7bpMHXzyQkQw4wRgZUxBph1TU1yB
 4wqsbYCHbpC0FMgrf+YsUrPNYOmMtgY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX6mjdw2axOnKD
 zp0vbRSwl2fxeQTXlFYUBLrQQbZsqzXlvFWPeqEskmIJ8rr7WzqKJfOxwWp7Uy+SsDkC9GJhFeU
 8mVqEs8TgQ2Iw+LPHvLSZfaWpDumPE5/zPkdcg/UFkZwtcmqV2rFW7tU8vgI6wYvfPE+NlK1Hh/
 xUAYe+Od7mrIrfFMaHHNWMYX2LjKsrixeYtFF7WJIUdtASPnbzNwL/zBogyd6vUcQia23FKU8is
 +YaPWZ8q4bsE5uALMU23SBSBmXS9bY8MYdbSKv92QHfe62dSstvK7SDoMBWoy3SSEb6zFoNB1Lx
 BAeGkXjm853wb/Jwmt4tuluqAvYuG0ErUUkQDLTfMk8feEHAAUttuGftzy0yyf3pgHR4E+2I5+H
 LRxEXGevEQ/k83Wm+/krufDO/+xsjkpoQczqz+kQ0BjKyO28hrPbnf2pEXWLNiTLoK9PonNd8DV
 3xPoXSZznQ3k7qkbF4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160066

Hi,

On 15-Dec-26 22:13, Kennedy Cheskaki wrote:
> Add INTEL_CHT_WC_ATHESI_RT80 to enum intel_cht_wc_models and match the
> Athesi RT80 rugged tablet via DMI in cht_wc_model_dmi_ids[] so drivers
> such as i2c-cht-wc can identify the board without duplicating DMI checks.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> Changes in v2:
> - Split MFD model enum and DMI matching into a dedicated patch as
>   suggested by Hans de Goede.
> 
>  drivers/mfd/intel_soc_pmic_chtwc.c | 7 +++++++
>  include/linux/mfd/intel_soc_pmic.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/mfd/intel_soc_pmic_chtwc.c b/drivers/mfd/intel_soc_pmic_chtwc.c
> index 1111111..2222222 100644
> --- a/drivers/mfd/intel_soc_pmic_chtwc.c
> +++ b/drivers/mfd/intel_soc_pmic_chtwc.c
> @@ -180,6 +180,13 @@ static const struct dmi_system_id cht_wc_model_dmi_ids[] = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
>  			DMI_MATCH(DMI_PRODUCT_VERSION, "Blade3-10A-001"),
>  		},
> +	}, {
> +		/* Athesi RT80 */
> +		.driver_data = (void *)(long)INTEL_CHT_WC_ATHESI_RT80,
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ATHESI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "ATHESI RT80"),
> +		},
>  	},
>  	{ }
>  };
> diff --git a/include/linux/mfd/intel_soc_pmic.h b/include/linux/mfd/intel_soc_pmic.h
> index 1111111..2222222 100644
> --- a/include/linux/mfd/intel_soc_pmic.h
> +++ b/include/linux/mfd/intel_soc_pmic.h
> @@ -19,6 +19,7 @@ enum intel_cht_wc_models {
>  	INTEL_CHT_WC_XIAOMI_MIPAD2,
>  	INTEL_CHT_WC_LENOVO_YOGABOOK1,
>  	INTEL_CHT_WC_LENOVO_YT3_X90,
> +	INTEL_CHT_WC_ATHESI_RT80,
>  };
>  
>  /**

