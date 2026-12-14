Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248126;
	b=Zn27b6doHqSMts/VkDarTWnXIhKLCOzEJZ4jjix5759OGP2szs222jnrY38hjUjIn9cp
	 OBO3PO9j731OJ2yUHHfFOw0SDeQhfVb8R0eKzHUNnLDmIBJzI60/fP3TGkdGzEfbqbEah
	 V9BSLmHl2s3SaqKtUOB64SpuegW2D7FuISMARAaQelSZ/v3a1r3b7s5x49ehN+7NusgxP
	 sWEdkDFz05J0iFJDRAui12n79lR8KcGOv7jy6cZWdAp7wxGKiaU7qroKe9YqIm2kfdlWZ
	 ChkCWeZHcxQrtD5DZU17/bDrygpYbTunNQBW1+cEA0oaIgxS2pqtFkULi9Wx2zUd09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
	b=TYQFtegbBK+yI7GYJR7LPi8WPPs1eOi5l2g9rWcSVsaaTNxpxD3Easyoqc6zl7DMgwL+
	 3q94BJ5/6LKPVlU2/4jJm23PBCCOsaC8B5/ncbC4itxrFU9VL69XTNV8YQFDowPJg59od
	 Sgzte5MNqYwzwldJnVGztqX2eXXV63RNI/QYNtJGPgqxXyjBSzHUA6USiex+Qu/lKSN2p
	 hDVbosfZ+6RUe2ozmunRkSsvEKsRTK7shlfpEDDcjHsQeVS9x6ek4vNJAF9AMpKLayWBD
	 Cp4/0mHvlXKHgKP0wrx4TeAJE4WyxCoIO1OQmJyISVVZArYIcVTVKYT1Jo4WWrz2xjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56F5606A69A
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56F5606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHZ7o3307833
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=; b=kvcFOOcjQOXihgdg
	vYvD2Ktn4qAIK9NZMDtcAOjBu6DKmtEgSt2MtE8QOf2VLNYHH0x2m3hsLeBerkOD
	r/8+mI2CTsgyyHTQuVpC2oXrmiQL4BmgxRdLaa6hRRBZHyQTWN44QrEbFxK/YaHo
	PTGmSejoTeQmPqzlPKinMLmt3lW/36+PngmjAo7fJmSVAm7kx244vY0riq3PiORx
	p5uAFSRqw2vyiW406oXY4yGmoSs3Vs9Xkv0vqIy+Hv2jbvbc2YsDZKAcymY6Y9YK
	8QWbyC55YU5WXBsvu6k1NJZBIyFdFWm61qkEQbu8RbcHT0kBitxJBGgCDm38aQ6i
	u1xRdA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98m1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 11:35:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac84f7b7so2141761cf.1
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 03:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248124; x=1797852924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=NirYMlTZcc8e9Spt6B3s1MKphK6EhJSVdcUA3NK8OxcVzESdPWsITFZSyPL3a+coQ6
         2MqxKnBaVrqZQgk9jHPDfqdZmq9jJQNZn/fOaliYEMu+l43ok45/9s3DkDk94CDtIONj
         Kn1XXc4MPpkVQurSO9gLKRYbGA8hZShlmmrblyPgrI4WXVhYCKgzdf+Q59fyNkcnMYIm
         BmfikiEWU/k8ecfjnIjNsoXVDfJVNEh++nQpyv/WKNKzqvwP1JPNq2t8RCNbsjwexEuP
         joisjp2EM2jx2A1Sdf1+K08xjPYw6PjbXb1bYTMCHAFiOBRG05LewekGfiITWotJBxSf
         l3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248124; x=1797852924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=zfH85HdgNfAa4icrKJ+GmVV1d3/OW1jQeNBAyy/h0bGRuoCJflOoXWPBMEEE9ArPJY
         x463MgvR4MQyUhFJhrS+PdLQTTbHXgERMF3dsxzBFJ5SwI8UkLr1UG0jTqHfYbvECLyd
         tXwhIh0BALqyqghwF+h7fHRsf2xTiLRAohE8kqL0BWBg8pweRE3N7EIHbYFIWCy/OdmR
         fRGWUuPFVDluDVd+SwTZJwsIROSHUd/mfDJcWOJCG2Uxv9FDHuQp/X8jo764i0vdFA3d
         ch1sNroPIidjM390qvh4W6EHOER54Fyx5DjLaw22JgzdA5bFV2HpNHW98BCGv3LLy36g
         WPDw==
X-Forwarded-Encrypted: i=1; AL+hErFQAGOd+TGPJinWAiEWqVKWKnvHktZUsPL1hEzGGjfkw6dhO3ePIRMnrYgqO67rRFUZbgfB2/G7Aqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W3E/jiUtHSBlSAKIgC2KCMbPILBwmpxe47+BvM2a2Gjfc3Dnr
	EDu5vfWkzJ3sw9uNtzzR5E8Tu+u4Dbq/6KW5vZf14xxbuDO3ku6yGdmVTo4xqgiF+KP0jvTgaQ4
	FBjTwfuofrVWgmGmnbopgyWvnFRWRbwqmqfMs2SDmkcz9ph+z2EkZWzQIJN3SHOs=
X-Gm-Gg: AZFdTZe4YJRmOIMHYvNWrfnrQJbVcNtgZReLs5cqKqeL5hC2NC3Y+INbfOKS4ecm2+e
	Ab3LITnitqHY81bK0NUnGWVUwzfAiqozSSEAet5t5ROSOKVaTmshNqY5/ToIo+gYUdWz7WSGN2m
	C15XErAQMH8Tks+IxiYkR7mg6vtH8Broa6GXZfp6su9jLfSyI9YT3vbyq2eC2QX5o1gEnfQVUVR
	JTS9MzA7W3yG2uE7G+PR3Lf2NKyUiA32NKk6t1ErLSi7TKYf/bO5f9nntfEdMcTCVRs9z6mnod9
	0OlRaT1LFg5NVWDvsqlbw/ADEPQWdhvZU0NyeEJ4lBChW5SqMMy4rJQbqxFbbkpCDN9rGsXa7ny
	gC6Ms/UIil2EyVnGCDqzt8thBFk2RU9/34OzQMN1t+GUQ2bRYnxRmIjDwxORqSqypBOvg8TI=
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18404101cf.4.1797248123764;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18403601cf.4.1797248123128;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm172065266b.52.2026.12.14.03.35.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <f6f805e0-26b8-4cac-8d43-073100a8e59c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:35:20 +0100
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-geni: Add shutdown callback to quiesce
 hardware on reboot
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd47c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KmKRiZ1fNQjtqsdnpMcA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: mbRku0WYO0IymUEy0-N_clfkivqQ9zEK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX98iTB8k7mQzK
 t5vJKYyoXt/ip3jqBLe32F+ztrqVn5UH7CasLUnQa5+Jow4g8KcuHzE3kCghbwUWCEgm95b8NQQ
 cavgdPYcVVExUDtIeuSwOz9wX7OKIvQP6Za35N1xV/06O1glzqYawgF4gkGuGmDg3VV4+NTcPYx
 4kgOkVfs5knl5kPe2FaVZPfWbvPotSLN9RAjwIKQA8d63yIHoDHiYpH4787mD0bq+NNFk2BFdXS
 fOzSk7BiVRLWRdiNcIKGaPj5EmxUZZ+QF3pimZtmEckpzPUF0glmb8Gwf8EpNK+gNb7QzM53YR3
 FUn3NvR/CyxMVQIzgryAKbG7lsnK70znjCS+5Vh7Xj31p12qqD/oL/IX6WtRJ1CPkQU7kTt6DPy
 92o8coGHitWAMOQ/NtoiznAlAXjNtGJ2w5jh/k93iKi4orkcK0owscBz4rtDilLkV06r3ch1Gua
 pLXio0Cy1K7j76S3B7w==
X-Proofpoint-ORIG-GUID: mbRku0WYO0IymUEy0-N_clfkivqQ9zEK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX9cqg8iZfslt1
 TuZZH3oAS9VOUqlxHI6SYkw+XXD8wlI5Y/P5/XCTJgc/Ga5YEDkTRgGZbg2pcV9wYe1fRKGOt6m
 TriLHMFXmZ/N0Un3kAKrYPz1iChFUZo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

On 11/6/26 3:29 PM, Praveen Talari wrote:
> During system reboot, an active I2C transfer can leave the GENI Serial
> Engine in an indeterminate state. On VM-based platforms, if a DMA
> transfer is in progress when the VM is shut down, the SMMU can raise
> context faults as the DMA engine continues to access IOVAs that have
> already been invalidated during VM teardown.

[...]



> +	if (!(readl_relaxed(base + SE_GENI_STATUS) & M_GENI_CMD_ACTIVE))
> +		return;
> +
> +	geni_se_cancel_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_CANCEL_EN, 10, 200000)) {
> +		writel_relaxed(M_CMD_CANCEL_EN, base + SE_GENI_M_IRQ_CLEAR);
> +		return;
> +	}
> +
> +	geni_se_abort_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_ABORT_EN, 10, 200000))
> +		writel_relaxed(M_CMD_ABORT_EN, base + SE_GENI_M_IRQ_CLEAR);
> +
> +	if (readl_relaxed(base + SE_GENI_DMA_MODE_EN)) {
> +		writel_relaxed(1, base + SE_DMA_TX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_TX_IRQ_STAT, val,
> +						val & TX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting TX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_TX_IRQ_CLR);
> +
> +		writel_relaxed(1, base + SE_DMA_RX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_RX_IRQ_STAT, val,
> +						val & RX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting RX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_RX_IRQ_CLR);
> +	}

We already have some helpers like geni_i2c_rx_fsm_rst(),
geni_i2c_tx_fsm_rst() and geni_i2c_cancel_xfer() that do this.
Interrupts should still be on at this point so their
completions should fire normally

Konrad
