Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121306;
	b=S12UxfVC74SQil16L8kGpqrPl3ldOZ8bkKgBjJEoTQl6YnzBPnkySFAYIxA8E02uwDjD
	 /DTA3in0v3e2B2pKB6jeexPTa0wjaykfDHK/a1/OXDcSmsFCcfPnXAqVWXEh7QZSuMUHA
	 3O+G42LBxRd347+Si0xkNg6/QPelTdQzTnPNYv9CKzspOIICSOJf2H7/SMjxy2ROFeKR9
	 3pn07Bt2Y1HVtHsKPqmpEzjuD5HoQPuQK/Q4V2QRooqBxzPbKz5TtasXRswPHfwGzd2vT
	 wmN90oThZJndvUiFgktE39UJHfzZHTh2aURHfEev+fGruTseg2VmonqdkEwNx3ESBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
	b=EEMfy9dgqnOOdb+INyWQF5LAsKhLipbtcyqgBY2kCqwLB6QOxBh/ZmNNoYFWUdQHSVnu
	 Z0cvpvFzYGRzKhBpY4EZqnVhZtq0B1z3h5eZUF3jFQXOxu/cgXv1iuoUZZjkBzEZWbNMm
	 o0QRAFwC158yvqRMbkmfKencyz74x3LIlrWBk60BJ18+Yk0dOLeJydcUFtGv2vvjcHyWq
	 n/AwOu77aa6PDnGyx9jJjsG8hb2ZTAictCMY4phLfGWUnNT+dpiYKXGYis5autVdjxY0F
	 BZgyhIrauHjfiy4cLtgfDxlm0kENOoK2JYKAUBvAxpJ2KUqf5HgKA5x8zvMv+ubog5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D718D606A31F
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D718D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3TRu1528168
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PRK3mmVUUS/znVl/waWgxjmI
	9h7/B/YbSd3390pSIc4=; b=AuMU2xovzJw8v4ZkEbj7ZWbPVWOzUz+enmKoKGOa
	JSkTs3Z7y26loVnT0wGdIWcqD7SNxcG3Xa+igccsuIgeNkDT9bBt3rZeoCXTGlNn
	ekolobsTTC0HVWoPan76f6V7xpiw51sHyWrPct0Y1O2o+qs7f8auo3IO51YbFvxm
	xjyNABWEtlZ6C/c04nft65JVCnyJ2LA+WBIs1v99hQrF1GXekl9Ox0YHR6iBnS0k
	3mRzm1yWchAbZYcZFOrxqmBXiCE2BDw+wVkxR7MB+qXdLv7u6t6oFT89768IAqqK
	D6VOhZ5hSa7l9C3zvn6rQhDTEtsuHY0X744bQIgZ8AjvBg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtyvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 14:08:23 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99082f450bfso1548329241.2
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 06:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121303; x=1798726103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=BLh7n+eH8/04MwBeVxKxYOcucNamqoKzHZnuAe2OeRszR2u6HTXA8Ai/Jhu8Ih/rTr
         vBa6A6AVHfDGQtB1/bZnQMc3SgWpqZzTCsJy+InAAIOXWJyQ2k7RmCn+A6MtkP7Kjr7G
         /SaJOTYXuG64e++gLKREmvRugKxAS7uZoy2rWR5HnXQK31askeSlrlcFbX8Rk4a6Dsw8
         clqatmn3Baexpel4F1xKFIsc4BSjxM1ai/A1QwJ4m00yaFCZFivH20yWrqGnTb6Bz9dq
         PQh4KAzC1rCjhLq8GTAPmiJLODNL95m5c39qZ2IVgquV4a3KTKSoRJoB1GKn1eKBk+qS
         bFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121303; x=1798726103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=mffeS6XARZ7rx3WK94zIHXqCMlngHwjOBtiv5FS3rj3axyuQz6rJdd5k/5+C7z4Q5y
         eA+Dd1R4xQ2hWPYVvLt1jvuC8U71QwGuh21q5PGA1EtgV6+b5QrYjS00k35qRvwD/kMx
         lwyWXDRgRe5MwjfdYSnYPqO/HsLW3Z+dWX5HaGsXUQI0gQ3V67C9AsJfQi4m6SMVduxR
         T8JK5Enkhf2R0nS42r5VRUXhCtpaxlDg9LqTYhsp3ximTQrsF9QyVzULPe7/wTWt7zAF
         c8E/ItcjBOEiCW8wIu7JCQOrNq4k4aCbJmxKMkjMomBMBURLIJgUhzWxuZHSIERLmWiu
         DnvQ==
X-Forwarded-Encrypted: i=1; AL+hErHAKIT3XOU6GG39RXu8uGIv/wUG+ZiNwlOvibWD9xLvaJDYDLWJvxn/uew9fnuQNNbnGzWHmzQMLqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlixU1flljLKqHkqyPljUWnknXSGMukLFbZ63kgKLe/3aLcYAY
	gWTZWzrjxl7emY5JFCw5aK4l4CzdqVUVQWBafDktfwxCNbqMhj9BnNV80B5R/6zzGz30Z5SHIN6
	JtT9fc5ov+QKYEEUCPS4jrh5FdvRqaLsfT4mWpXgBQ4hEnTq1nPr5F4+WEI2ZTME=
X-Gm-Gg: AZFdTZdk7zIIZMOiStWHiPNsK3U1KkC2MXLsHjHlZnaYTWCudY7lVsb1QCbdPqAKT/q
	F5iHkjz5F+shYyADF5gbjx+7T7OAYKLs0REfcMS9zfk40QUgEwwTHgtydyiMbVWM82OG418rlhD
	OLAvOh7yQ23pM6BxM55tPPLcV88DhjRL2eMxne9q9mUIugwtMFo9rnksbG/vrM+r3GfJocbs09f
	cZNSJbtVn01TKeui31O5Iq+zE9Q87JuZJ4AN3ePG8ExBGMYwZwZhH3Diype5Kga3GUQGxoBLvjX
	XIJigzwipiF3TycALlikBz8Pm34IImnzffSWkjJ60J+SdwykO9uBNd6+ItWPtkA7zlZmhmarkw3
	N9ckLgQMoA511H5BE8aDVINLl5Or0la/ssuWBOWEH4C5fYtcBiHmvyIOWKYt7IdZMikt5r5Ow0A
	rF
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688718137.15.1798121303086;
        Thu, 24 Dec 2026 06:08:23 -0800 (PST)
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688705137.15.1798121302585;
        Thu, 24 Dec 2026 06:08:22 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm450144785e9.0.2026.12.24.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:21 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
Message-ID: <oe2fdsmxoj7lr4bmjers536g7qgvtjyzq3kmqwp4rhz5qjv7zu@sto26y5vk2vz>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXxuItBglWcXA6
 DKsE3cCC9BAv+ecvgm5iGTGvMBKR4o3/KfU6aTGo7o/EMb8ToLsMwC85oP4DOOQiEVwvsEiHKem
 PSrV0WRdiUaS1lpw7ffzDKjP0BW2K28=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d2757 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 2BPfAKXQm938tFQM29qeB3ydS074HME9
X-Proofpoint-ORIG-GUID: 2BPfAKXQm938tFQM29qeB3ydS074HME9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX+jDnsW4yfXet
 /YHUul/aiSYwjM5F0EV96FrLJvvhqkTqSl90AFmSOvFTR/aQqLneDXV28zq4NXWx1k4P79r98my
 d0qGJKULNyXMZPQirZXlR+iA9FWohcatkgefshkAXbe3BaiwHWh9wuNl1ocXFkijfMDd9s59m6W
 oKz0VFwS+QhUwj71674sVggdezVCuv2SxRupeI8U2gQ0WRBTCztWPmQ7yEUTzXg3/NyPlzQIuWP
 OiKe4G2sQJ+roJxM+vyxmyEypajAXpPNEQmuHHW6wTDD6XQ/k28d4/WLzlA0UkPLRiEqnpoGJXC
 EP+8oeiBIgvOG1faeHD3R+yJupynio3LH1mYB7AbjOL6p8BfWNpkmRk495zT6A8B+faDim5ZUpg
 aQUQXR2pVt9ID42DhFIxwYkC3YKIx7TRFHge791B/NzbimzUd2vB2425AACBxo+TI4rQZAs55Sc
 uetAzp9t2vvp4pS8Fwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-02 17:59:53, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
