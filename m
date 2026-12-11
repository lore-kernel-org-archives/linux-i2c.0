Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999667;
	b=SIkvWAe1T1n3t6wBDhMLHBXDp3ACmKVsp38nqaLviCXZ7GBCnA8v6RXkhAVX5fpVBnys
	 rDYP6RnUfjwi6pJrWAKFCc+xGB1I3KgdR9Ck/MtIyhs0SjS69DY1uy3vAh3SmsTdatxan
	 O2O3FCgnfJvIL2z92S5FJ4eX1OcnnncdhNJqE/mesKoGKN32QV9ZUywQUSc8PB2V0+Z+Y
	 kVQuVN/PdJk+Pj0c3a1VLbQK0f8Kw4gpsT3QW0hckIAqOYx1cr0JfLy2HH4m79vmeSBiM
	 5116dUIjV8GFjdgg0Rw/x4edXFAJQDhppylEdh76H7jIADzcb7K+vmwcSr5uEij1mlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
	b=jJJTGpE2/bV/mAMVVvWCU3j4BZ9akgywHCaNgDrGvn3iC/2rIqEodazAu/9A50MrGV33
	 Zj/ta9urSDntKayF1QPft5QCChFuXeLqEQ3V6oxPzGUPZJ/F+EELKT8ydNRv/+YslyqQV
	 qAoYUepvifdUbr8wP+qtHY5BmYpwKpMaOa9lsgmlCHEj/DlnkxSfE/YIwOOQN3TXz6lnc
	 Vhf+tKzH9yXIkZ7neQxXfmpBIBXivZ7/aVvG7JEqI52uX/v+zKUwqArJCxvcCmN7YJj3Y
	 aAVjz+ZZkarzpzljUI4Dtb2DrFj7RdOmmxzdXFbyXE+YpETFKSJ/lu3orIgkCnt7OBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfaCwxiq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0A4606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfaCwxiq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pdEA2019862
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=; b=aGFKzSsjBv9p0zyi
	9NKQpIyvrvs0xvzeDM6Vw7UQOyJiqKryRODTi5cc35nAR4kJGD7C0EGhdiQ0GouX
	6d7Q/+RFAR9HLOvbHWkXgz052ehSSaFHYKVTe3jM65JWqfibcaTm/SZv1Eygg4Yw
	01HRkc3yc2vZ+Tr0ZK0ZXDeCtSw/1T1Vpt13gO/qcL9Sr/XGX4kDk52f5tBlllDx
	ZRVrDrSBj4RK5ia15wM2YCBxju6iQTA0jxRkewkEZ3i2X0jB7ouXFzLDI+0kYwYg
	CSLGbdpl14djofQdyxzuevCdEYg/vF7ykH/MCheYtu+imvrXs5CaPsQNdUM+6tBs
	vt36Kg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1unw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0636d859so31036137.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999665; x=1797604465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=FfaCwxiq9KSi89mA7Z6z+GpQRN/h5KzTbj73XxwEW7heQ1YunrePaccmr0pX8t9h7d
         hwG8SpxGz5kklvBAmE/FGzRBWS4zY7pZp167h7yunLfrcO7rm+uPsFJMGseGZkhdh0Yt
         8FihB/cmrvTCv0vma/xEeYcMH3mw6FJ+IjVPfjAUu4k2CckWsKHaFoL/pBuG5/BJc7R6
         Lif2li2jTmJWwuYFe01Ja7r46unVW4Y72FxwobVvlQJJX0kuaW9clPrSMBz7RHfrDXN0
         4CYF7TtWuR+dFoKynCkCshRQM2F1CIIT1NJDiOP/iF1XpD1G5jHs7ag7Pr3ZbVm3L2+/
         eolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999665; x=1797604465;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=iTxVHkB3g0xXQgpZQjvdC6Tror6bZiQaIlxhRDLtMipylN1+xFVDzb2EM4qMuXkGDr
         EY75++IBSzsxksUS/11b+IleQWP+/LJt4x3umG2eo+ilHUX8FdfsyWkAd5ZLPeYXseDV
         TAnep5SONPfgU5adSgOrCPBYUiiMznuprKaPec6GtfzkNS3gBzDZF29GmuwGu5R6Wy+c
         DBe/nE6q43MBL+3DZmfNDIxwl22DAk6M5NPC7vcBnFHi7UDBlOy8Sv00kIaVSM1hBONv
         FButiv1I9lfQlRpgHH6gPysbzfqe2STdDoz+GZ9w90OBRbVmaOAAVDjLRNd12RgOmDt+
         eNYw==
X-Forwarded-Encrypted: i=1; AL+hErHQ57f8OKJrsqCwagLS/P0959JpSStOp8vSWSjI4JAnPW7OClYSjLuFE96rsjEJUQJPBzVSqE37uvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHTFPhTY8FNCrqmqj4amnWJdp0tqWCwtT/AzlRETviLlYhJVZe
	w4Bzi8NB6eXlLsELZZvNH0BAzZgIgvrMojpVdtY+lB1qptEUQDekENQVMQ2rSfdINfbPDlU651+
	FMNkmqoDzR1/arXEKTJA404l59HKYyHDuumtIDkcyI11s3kWIfnXRCGFDOEeSlFTQhLiFLjI=
X-Gm-Gg: AZFdTZdy+JVM8cFZM7fT+ljz2DcBcN2jQgHhUEFUiRre7tjMLMO078VbBVtT2zNPLQp
	+buYi/+nwmsO16JgykcWnWDdew05+qK4KIEx+TUD+QdrckzIffzzoDypRZGeyvRXqIIN2DJMu0x
	YnUaCT7xAHKWeIBZGDyuFRP4ELz6HxNPqn5/ad+dejTahuCJZVMm6Pr/qWYJ4geYwnFG7sJnmkx
	5nMTyAjqKNcb5EAtsNphRucce4PpAXO/rjEpjZx2zNe4Yd2N14w1lqKvZARi4siq+U08z0/Dnd9
	nyc+mrF5T98SFwnzaJxKgbKQ1SKbUqVNXP0HaoLarqnyMQDJjY3fmpI27mT7mNMGhXgt5KDvj+K
	hys8blVmliClfABGI5hz/25DfZDSYM+cpj4OEL/8t2AkxqcdpHpq4jN4B6qtiMkn8UCostJ0=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538545137.1.1796999665594;
        Fri, 11 Dec 2026 06:34:25 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538515137.1.1796999664988;
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a389basm569968e87.48.2026.12.11.06.34.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Message-ID: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:20 +0100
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX8OXTKfvGGeaC
 6rARmBi2FBEraCgYbGdJy5vVltRuYXVSGZNnzuDkK8upjp0UA7DtN1pQcDW5GuAaRg/SD6GuKIU
 W4A46R4Mu53leEY5IMbZXQFF/9BEATWpeqNOzaTUwaMQYnVfF0rD0gLUuxDc3TWchDH/7UmnJZ3
 Pu3e/Azpcw2YosxOpcKcXAtgEiAqGkU8KKe18bVuWpBF/xclVFHr2MQLS5YHQI+N+teV2V+76ZZ
 vvnDa7NR9En5jqltMFM9YwacwvrBtadzBuFMzJg2Bp5Fq9K/5PwZaVUwUeCb70ORuMgvKK1vEdb
 6btCMSYPfRkEQKNKcZm7quOKRzNn92x8iKkvBwiEtYx9j7FGvkF6txzU9iK+fW5w4QiLx0nMDb1
 DXQWEgrv761Xgp3d++EnoallRKeaeesR6bBS8mtR3PmwM0QbjfUP9AhEkasx/7Dc/q3gQmsFkW1
 j44fy9zYs2ng32AvgJw==
X-Proofpoint-GUID: uK_ENdImme0AEU27nN0AG_IEGvLZ6C8e
X-Proofpoint-ORIG-GUID: uK_ENdImme0AEU27nN0AG_IEGvLZ6C8e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXzoPJt5njQfEm
 ZLLD7Nly0GgIDwXb9TIY2U7TP49Y8AqH/q+ngjaF+3t/BFChT3MZjWlj7kSNZSG9b2POFegS6IJ
 h5koHZH62FZoFmHN+rROalYayFTkB6Y=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c09f2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gNKNBjcraVyFTjPa_3kA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> and the CCU output mux must select the CCI before any transfer can
> take place.

[...]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,nord-cci
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Camera subsystem top AHB clock, needed by the CCI
> +                register interface and to access the CCU output mux
> +            - description: CCI core clock
> +            - description: AHB clock of the CCU wrapper the CCI sits in

It's sort of my fault for not paying more attention to this discussion
earlier, but I wasn't aware that skipping CCU impacts bindings.

I see there's 5 CCI hosts and a CCU next to it, all wrapped into
the "CCU wrapper".

Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
AFTER all the CCIs' address ranges..

Then, CCU and CCI are mutually exclusive, but in my reading of the
doc there is a usecase (gpio control) that the legacy CCI is still
useful for.. do we know if that is consumed anywhere in the real
world?

Konrad
