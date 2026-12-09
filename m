Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791399;
	b=aRHPb6wLf9Dz8i1QIEwQJhQ7CplgIRxPLTPcytjjzIyFSN/GIosiM9UslyGTBy95aEhc
	 Blznx4thxSdLVIjwq5bNIpL/CWUIgfRoWGBC4wzfkAC6rtQRvJUbGFsT6zHiW+dZMV7sX
	 2k6azllwfQvgyXwFk4OaNTVA0MShpFngQkF/Zyy5ZD74MC2ZmB+C0uWgkI/sdUmpEom4Y
	 teQ4b6BTQ/nVAeMqNzFWc2jU0Mrn5Lgm7t7LH2pBhFx5f5/G8mr1NuszpnF+tKmk6PyHW
	 NPfgd/r6MZXhpY1MknpGv7jSwHNd4+rj3c8miS5lBxMJDEk6gmUNomvIyOTHgD81cQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
	b=DXHVTGeNSxJZB9NRMYUaCmYDPA7N6O1RwYVpHvhjGVvvriFlRfn01Jkm6CE6TN73YrQC
	 8TDlwVCO/01EQl9qk/4pjHAWLCPx6XJkX2CipuXGJQuJPXoqAQ6QizEhb5nxW2hsZ0xGM
	 ZVSin2nJcnn7vHevLwG/wizSHgUDeHRrMPIdHp9Wyq0K8sDBZOr5aPW2+Z/4zUKr1ws6g
	 HODlVjjVb9JH+epF6ky5YAnJREx29ttEhE21i+qvzOYhRJrEZfL0pgtG/FqVxX4z8BSok
	 T8yeqkAicUxA0rB7XM6XRtrbxSoiQqWaR9jBXwyc0Ik9JbOhA9C4FK1KuBByClpxvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE42606A31D
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 04:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94WAmL495289
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 04:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
	VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
	Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
	sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
	MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
	UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
	bEp05g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3fpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so296018a91.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791397; x=1797396197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=T9Gf4w44v+sZyhVwQvyGFFrEC8N4/3l9p8c7tQfFn8jY5J0DnFr2mgdaSlOhlOCTK+
         mgrAxfJN84lxA1aK03aOjabQShZ5MS8+920SHLVaFp/NqAgoOAaqDuu0YsrDtN1ImD/H
         2vpp/VrTDHBPHtUvZ4HTdugGrEzHZpgtAGkYeV9uXZNfXcuZ/HX4ZiIn9CDjsziqFFbH
         /0mB9NN4hh9C0p/vixyoqQx5osJ8iOMsmk2x04BhJ6YQ0MSd7eQg4nbkIuRgOT8kY5bI
         smcDwWzaMdTGzt8lIT774Oku4HmUBVYSUpPEFS1EY4HV9vX9UJCryIYpjMO26bI9DWKY
         6bOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791397; x=1797396197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=kya7f0RCNvlfqNgkoyxxYHp86vsrhxK1RUgenbihqc5BGKotbQ6RGwz2wDvhcWBnV3
         UPtce87Cugzt3gACmAKhCJdjvTS4T126MSYSZVapSSVNl4xjknJ8aT2Qdil8t6X0b/BR
         f9WsZ0FixNFvFvEdRk8be08wUwA0YUEtZPxYXIxDG2+o0L83iuj3/KDwoi6HnDAovE5M
         oFTT4m9rFqCbUAo/AAEVk7JHYfHWdvD3Idw4U9FzAGZHMCdWXHKy58KgkRy6UMVOE6kt
         lkXZvsRNgEdAZ0PCz7Zzyav27Ada0c3kEe13qo06QfC9fQ2z2Bne+UEsnqZMDUF/tgGY
         WGzQ==
X-Forwarded-Encrypted: i=1; AL+hErFdhU2UcrFv0X3X4es4hj7DmuevZ9m2x6NK0PaP+4jwqFX1AQmuaDwIrXE7L9/wcRdfS7RxItgXAUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqIruy6zts/oGskrJUhr/7aCN6iecUQV9Q6Z+Kg+lXFpF2dWs
	yz+j6fPX1cA6RZjTNs74RXeKUIDvB2L8XRdR/NlKmbiBTWasG6+hIRfpotKH+TI/MlvIJ+OVbvZ
	iwTJWyPtln+VZOagb67Co8Jx/PogZnEVSMpi4Mygmc7kH9DH/votl6slWfA4h9Yg=
X-Gm-Gg: AZFdTZennEU6GJmvoDFKcwhKVD6SdB89QIoOGIwwa6CnlOIuyJbS5ti1ufoY1bnrtZC
	73nlMIlFsivho3/botJzWbAY4s3n2P5HIjmbShUOgWjLK8KOt4XYPNJRoWlWnbin6PgOLwjBL3Q
	JC5g+O/8mc2P2j8NEhFJTlNvbyG2jtM7CdZaEm/tQX7SrAl0A5e6C9shQW7zBZDnwOU9ASqwTMy
	2RJKBpk3u3KM/fHcGxScckDprJxH26Y8g+nrHYRmdrhdCH27+Y2UpwmIW/T68Au1eLJbqfZwEbp
	iHXtNHTTNJtTDr76EiGvcK4BMX1wtwQs1eexxvaoY2NBEkUnM4mH+sAnmRk3PCYXnJ4IZ+uC5af
	6wQvj6wFCS/QgcVsX0JUmNPKg3mqWULiZs9p6p32Rjtf+Wavg30h01ywx6IMRfKkqV9FMYV64+o
	n3uPQ=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984692a91.32.1796791397525;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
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
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Roja Rani Yarubandi <rojay@codeaurora.org>,
        Akash Asthana <akashast@codeaurora.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MoFBtinCnbIZyEL_scpoBpjlbcVdXses
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfXzaIP03sgUncq
 YtvXclp46QXNAPvuv9MLoef/tAVlAgfO6Bb8WAlN+tRxSLioxvzshPlPUdLtKrKkflfftJKRvUf
 t8RAi5zRwKnKT72F/AksMHC8R5O9kUmF3SDRCmaw1oMPzp52J2f+vO22OhQWOgzSpWQCzYwshUX
 wdxaSxFPO/ItW06KES4aotLVvqgIQgLUup1/7vD9ozVUF+WdlyXB9LG4KuSR6HYBZSi1AJL2yYC
 oVaJur4OtIX0xpI2SWH4AVJinZ+Zgnh9hYJ72Eu80X1odV+OFDt0ND0BHRhVkgt7+WB2ZOngbHL
 AsyNCtglklqS4mxuW95+O0MXXLgV7WBBY0R7VQTYGQuDCkYuiTQAFCRsmg2CNu9vGMlySQYME0W
 E0RkdvVfSgWKxOt0mYRbGxRToJ3WEVYywTvjOZQ0Cay3G0OMgPvZgGSfYC1GKU1/acKSycQ6Uz2
 tKZVYnSuRJVp16bzNUg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: MoFBtinCnbIZyEL_scpoBpjlbcVdXses
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX0Ugkqad6aM7/
 qHHLLOr/6PF9ygQftKkPaoqWEtEUAvi/Bwb/GcDRiEMT+BysnRiRfjcvUfDDygd0OVsUxyxHo0u
 k/hszdDAv1876AMkVckFjOznGMrd7z8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
