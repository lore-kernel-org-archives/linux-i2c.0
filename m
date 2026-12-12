Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650631;
	b=pxVV+QPyHh6YBM1i+zTYV2JGGCH6BlSatAmzqv7PDaU40NuxTw+v3xQVIQ7T5XZ/SqSY
	 hLQL+ZRmJ9+t+ac7r7vvcrD9X/g12dV0hXdpEcwcTo1miZ1VFgHmjc9qm7TmeyOHQvUDG
	 LvZWUKzP/Z//k27Vpd7Vl8A8WVj5180NkQj+axWJIxKFIomZW69oR4k4Q3zqYF9RggVwn
	 w6ZTsxKAyPBg2xr34F0DvgoNkFVF9SJAk0l01R59fH2PK/wsiPzQgg/AiKuu+E5SocPqk
	 lC4ZBtRzjPz4ABXisYRc3UkkK2VElK/YlNC4vnj/CQZ3IBBevsBpXu7tvEqBdVaDEWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
	b=VqEGjNNbK+OZxdZ0mDsn4d1adlnNsdhjPuJuoiJm8Xnm3zOGfEjaVoCLoFjSLP+QaoPn
	 K8HdBxD/ht2n2TLy3e16tWGRWKN7mcAFyKxpcJjhe/yYozLwtqGvlsH/n+XramuqxbQ/T
	 oevls6LUzagbuaO9jXeTORWx+mB8uvKnYlds4xEc+nnc4uwjPz4kfsdlLRVkizgoJaiKw
	 Czyc9ZmK3WxoPKE+/W50ZPLEMIS6YUx0OH+Jeqz2kJeFysDYPPmiKNq+ahZArqwChN2+B
	 oijx89SRcphRGPnQdD3Iue4abe76dDvEHgl9KoABDL3iSvp9Rcro93o7d8rocjppI6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F70606A321
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0GM1528302
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 13:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=; b=IP4Z3KWMMtd4lIEE
	cwzIFdzPYucJuy+AU5zVPoFguyvbTA+THXofYCfJfkIC6uYg29l3/rHAYV8EYpoG
	KsFxaXlf3no2n/F9uKwBnRMZ3Nl45H+HFP2Gtz4DHCCSolYjTqmcLTYUdrluT0I7
	SiKxdkl3t0WSEB87oJ9IWzkBIuLWrBvyRYMvOSY5VHwwP6JNNUQsNx2WYRddxCeT
	APvaaziZqGskcV9ZtLqj1JJhGIKq4Q3kQbaA6r0f+amGVQ0/vljJ5gwGJVJVgwti
	wQlbOJuj+ep2GywfB1fi8smjEOXficakSeMznNJ+xGWEov1Q+JbQXqz8IPconnn9
	rZuZOw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgqup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 13:37:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so511761285a.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 05:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650628; cv=none;
        d=google.com; s=arc-20260327;
        b=JTl0MAP4ShKsn4iPCwnk+y2IXEy5II6RXJvm07xxVKhLAFfjy8UP3vCZv83WaupzLz
         4UvS24Oknc2s0ydkX96LvAs58+DGpjX2zBkR+fR2MZ9pTXJZ44dHVHjEU7SWz5KmitjE
         Dmxebm+D7vLSbBemxOGOygaKHoSf8UNrzE0B9Ykea0P7HdEAXb0jtVsHdzklsG2iYOrG
         9Zob+D6rwtR6ag+BSOFsghU2wp0EV6x7+lf+Kw9TedEgo1KHgsGS2na0uoaU+GQVCo1A
         7M+1jxHfIYbEc+bi5hdTLeYUuRqzRUBp8LFXoO9LGe9KDmAlfohTMfcsovrV1F+QZzrU
         JrGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        fh=LUeETEK/1f3WPKF3BbLjq+ISc538mW1x5W6KJfsrm4s=;
        b=PiMUlXOsD9ajtKplE7AocxWpcqXLSNVsnD+hpu5Bl3yk3WU1o1xDLMgEztNmFwNBBT
         Z0zDzV1Z3S//CtsXfbe9W7Sc48FdD7ifqpJ7cINylmBQ+FeTahdqc6mTacQxLeaSSBr5
         D4itKu5izojxvF73KuzbhoMvSvLxNcj7ybVFDWYW6NZ5+tteji7qVCUJRfcbGeNDi/Gy
         38THN/sDCXhWCaTblFEVQXuEC1btSsCTmslLoRJqqM3Eq816tvUaGMbL/zYG+nSRrZCn
         kp6zNt3wox6p91LHo1VkqvcW1pEsyZ913FVddUqXcYvQ9d9HXdqBULbMlhCxWUmuMK8H
         GBWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650628; x=1797255428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=U8Du3lU84zyYP6I1K2ro5mlzHjCoKgob7xlck7Uo09K8RFptgpJrqYT1ZEtC3u7E/3
         aafwPHk/Ng4b59DX4Fi2TECpGE7G8+oQN8cHMnvcAxuceyiwl98Tf+UtD5Y6XBrbP4k8
         ylkBAtDpBupWRgzRcgymg68SM7cyj2UF5R19ePqA2TrU8KgyX4uvxB5FeTqWzAWT9DFX
         G6qfCziqcFWWZeA3p2FaeoQjT1yDAU+7CLColmV42AMTLUrZ8hDlzkAN86ivu2s4mKv5
         I2VuX7N3woNUV1U2UxB7M/ed3OqmIu0EO0cMbnk2WHWK9JA6FQWLd7bwFI3nhVh7OTlM
         mZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650628; x=1797255428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=jMB0w3DXJbr4Q8TSX02B3IIC1GE4xhpSbfOzUXOxKQt/ipQQ5iIOn0HySIK0Op4GdA
         XFwkB4R7NB5IHL3otMDRG1ac64H2VkUo3GtYzzgBcC1e2chQ7SaRO11Zp35LRmU7haWQ
         W4OdPDcPoKMcob5owuoqaDJzC/XVhU1LTYytEbNWZR4ngC8D3sPikNc7u1N4sMoYn1Iw
         NS6yriY+4e1xdq+DQKTRw9AnF1lNR2bjNC1h6sTgyHHgRhNJ64sibVOhYb5kaaqmftNX
         ZVkyXfA4Y2qraSjHc9xlzPA4qD/A0G/SvRvadG1lTwYuFqpbWbDT9o9j4QvaQThiPzUw
         Z3aA==
X-Forwarded-Encrypted: i=1; AL+hErErYZsW+x/tDMQ/Z37S675D4cX0joSo2NSWIIXQfpWK9QVDMIQjyp42DCPwJ9IOVAq+nKjgKouN3ZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pZWoFPwSCGJMkpJfO9SSe3g/fW9IlF+HU0gV7yhQQesfmfzdh
	A0PRFz8lIcaHjJDlePrfF3c6YgW/5ayAJ81LZP1VeSVM9a9Q2z2kK9gMgXdgRWW9s6hpnnW6bL1
	Nk81gTqK/M0gtCefbLtvYRXHdN1FlU4n0UJaQkUoBgRvKC4AbWWssiUC3N2drhp2OJq+60TwD1D
	87/Yb86wYAXejWHFn/Idiv9fVdU7ZqCB7XC7N0ZQ==
X-Gm-Gg: AZFdTZedj9fDjql+Q4CoEgNDXJq5ZHttFdNi6hb35enb7vM4X4f6Ybze81dQBr5R2r4
	lLlKxQuOnp/R7gs6W04IsCcgxQWffUYEInRZw9lXYTrJBTVwQvCvyHuRBqCNOMQ/exDJgmU2tBh
	x6gHS+BKE3K53rte6ooOEVGe/u9A7RGC0+k2MU+KzzZO0iQiXcI8SeKRCc/MV9Pxy1QunutHanA
	Yxq8HoXqUswqXXxfxhXjvqCMbejdwMuRHhwPTARyA27F1pH64lztU9CsaYbno0Jwmxyc0nuyfKz
	eMiZvIuV8/JhaEt6atSLRv1NbFpW
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id af79cd13be357-94a82dec972mr1562892585a.42.1796650628312;
        Mon, 07 Dec 2026 05:37:08 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id
 af79cd13be357-94a82dec972mr1562889485a.42.1796650627835; Mon, 07 Dec 2026
 05:37:07 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:13:00 +0100
X-Gm-Features: Aa3M54pU0cJcXtvTG8ZYqXTNcICAkSIeh2W3zPc_IxpZz_Izjs9y0LfigBb56Lg
Message-ID: <CAFEp6-2UrNHiH-H8X9fF44oAmifpjoKq5GCEKJ+W7c0ZM33nwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX0Rp8V+n8hcE6
 0p3FANpoetyTE6T61oWxpNct8Vaj/PErm8mEew+xQDJ5C+qs2O9M32U+YPvV1/xBongpBcz3IX6
 vmIgrd1UzIXc4xEasM7ThvnEXK/I8OA=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16b685 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=YzdV1Kk_kSow_s6W1ZoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 4ZZuAkvJQMBg8r8rLNp0LjIW8EBuXSlW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX4gxK/NlZ6PGA
 mKfG+5PIkxe7kR86XcaFCAvbTQ3lLqKKgzFPsWHphVNomHctUvn2NMZ8BASz74GOdUyS6hmN3pM
 b8Mvs6WhaxjVEyuHeqdJh4GFMpN5icPfgZYgOErRFIJIk7tyAjTUVwKkiuwftX8rNo8Wa48v55Q
 nw9/a0nhkIrtzVD9PAXA6r7dlQJb9gd+voE5zUz8tMU/ksFJIXXaBjqaZrMNZTqGZKwIbSivjTu
 /Ea/zM810b/xLq4HcoPmId3/I/cEFI90eYWNxza3te8GtR6KK1u3jXqon8x3dhdjQ9kVlV3DbAy
 E1qppnDvJWYKwV8sWceHAi2PKYCZyHfn0LbcsCI4LBaYl5bfO9Zrq96Uye4m+GYRoZG5FkZO4If
 GsdsGvelL3HT5FVU6CoQu9JXhSAwfmDgJti4NgDp3RRIGcGrDluWQHdV3pYDX8zu0RI96T33h4q
 WY6ih+EipYWKDwCkzeQ==
X-Proofpoint-GUID: 4ZZuAkvJQMBg8r8rLNp0LjIW8EBuXSlW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070044

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
>
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Do=
cumentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> index 1e8def25ec0e..f43623895dfa 100644
> --- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> +++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> @@ -33,6 +33,7 @@ properties:
>                - qcom,qcs8300-cci
>                - qcom,sa8775p-cci
>                - qcom,sc7280-cci
> +              - qcom,sc8180x-cci
>                - qcom,sc8280xp-cci
>                - qcom,sdm670-cci
>                - qcom,sdm845-cci
> @@ -257,6 +258,7 @@ allOf:
>            contains:
>              enum:
>                - qcom,sa8775p-cci
> +              - qcom,sc8180x-cci
>                - qcom,sm6150-cci
>                - qcom,sm8550-cci
>                - qcom,sm8650-cci
>
> --
> 2.56.1
>
>
