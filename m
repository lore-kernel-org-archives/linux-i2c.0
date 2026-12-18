Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588674;
	b=QvkgW8L74m7G20wG3oo59o8WBHTJM5WPfPbk7dpO1Gw4bg9HAQgrfIHtFKyHeihY5ww8
	 b8JypM+nudGjRco/oniuCJH+p6Ttx+cInkv5LMU6C1lCRTV3hIqtafvS+l+KrRTVN6nwD
	 PkNfmhiX6tLVqmIlAqlztJ3bFFWqnBvKKa/jXM0G2fV4oe/JKPd9Wa0y/UvQVtGK5Nlgy
	 rJ+685W4v48Gxkjl83CIYjLKFr9aA2ppk/4liqy/6pzZMxsx2rAdPQV5GrxhaRvTyhi5U
	 zhB/O1DOfp2eIqg00SIrxDnCEi9tSjWQIqVT3qzTMlXvpG2gwihObw9oZvYPn/uoF8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
	b=Rcj6JgYd3PVozD3xueZVELCeeh85hJdMejNsadL8Ew0bw3zl+czBeqvJzcRovsPEjKHq
	 VZR+YFoGLh6fdZZJmZVFUALti0iO5Vfcr7y8CXTkvQeaVtJ/yLaCeLI4Gz4XzCc5I0BNA
	 BWuGr8QPp99RE2LT1k//0k6Bh4aSq3TVtstGlsYqoGXHPuBTCIGYd7qqG9TnBvSh8F60c
	 zMCJDeonLG/qTfmwNpTx001vLp62l9O1hSUHHllZuY0nIFJdzpMDNtxzXLqwNmCg5YvSK
	 3R+AwUf6Uhrc+DZu6C+xTNOOUU/AlBe6Q3USEpat5sF8CRNY8PwpqAC5mWXdxZGhUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CF0606A6A5
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CF0606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6NR479447
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=; b=f0A0E+PZI2FaAO2q
	c8lEaE7ev/HorTRZTjxefm9cWjqEHp1RbA9ry2pfPzeqS6WVYHdXy5gM/bzoNe7W
	aGRtEfk/0oKW5INh/uu/YIB8+4xV5lpQ0P/gjKUd1t0McuXNV+Zit8OCg+QJkTUZ
	110ipKokyWKgjnA6h14wn5pwBRXZJeIU/voBuoNKE0fUf0nFSO9nU9hFfLq8Isjl
	BJ40xOZIJcHR7IW0P+aeBULSkqi5vd142WdOzwK9+1dRfeJDnCIwKr24PrgFLklP
	kEowZ52Fuk0PI3DKHorlIMDzo9xf65InW935lMYAKkvB0uzYXI0s5r6ui0u4Iv6o
	OrTrPw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so373053585a.0
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588671; x=1798193471; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=kjKQFLZy5im5ENcNAtb5jf+tiPSHprzQtoSUc5/yaVqfD2vItZXEXIpr8vhFZMpsOv
         FScf3SouoqZru77i/rdxbcmmnX/Y75EtTR4w3JklDUb0cmF/WUUNbemdnI1eEzM1ju4a
         dcOQi5udvt0iGW6mFUWb4ILE4SjfSlXBXnmxLaHRwy73KaZMKbk5jZWxokBR/6P/CuAx
         +rptU5Jr6eURsMwGEefOaVp1aNzMXi3rOPSlxY4kXrMUbaXADbbbcQwTSpgwKdSkd/aa
         YgxuTV3VHkAMMo0ZLSVAdYhDPeKxWnfI3mN9lbpEdilTJwJdhmnvS6JDAtv5q4+O8dpU
         JgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588671; x=1798193471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=lyCLxDiAledzxVYN736MACWyEUeFHovE/59PbCtFqQ1pYedubX67i+fO/m5gr1ZQm6
         YJJfc6goU3yVkm6xf0Bgjw/wTrh1Zoq4JixLGnRafFIcSGTK7NhZvXROI9kCI7K59596
         ped0lk98n84A7M8cyx16d56fuQA6LRx5iUGFKt7QlD77tbWEW9IrJtmg9HqF1AFs10aN
         P2B09Paqghrolzn9icSYRAbgc9cv9cIT9r9WZ9ISn7h5Tk8VpfMtTLO/7O/5g3E42srs
         SbSZIopFisBGwB9TQWIGVh7Q+c62Qpb5mpHNfR/v7rIzdeLDANdYB13v8cOS40g57cXZ
         4sUg==
X-Gm-Message-State: AB4q+uG9BiY4wqbPsDeZbV3t8cBxPPqpKsV8wE2z/FSOZx9y1Vfh8Gp8
	5ai+l4ysOoEC/X2ezvjXaTZHB08FRbVSEpVa/USjsIV2CyNz37LFJDSFRUFca+vYnrSFDfUucm5
	sPZqm9ZIdiashme5XWcandhTZG3s+G5buXyDg/7Eh67q9GDj5xPaDYnG70OGFlk4=
X-Gm-Gg: AZFdTZdKR73m8xEeyZI7uPnNgyhK62HdBwX7/MklMV84PoArKg9DkPdXMaDJxlD+s/o
	qLX+21qVuPAbFsIfhCUONlOraCNwMz2/iCu2GwHL/gqjGEHpSEQSjnAhqgSdcha+XBriaiqcOE7
	bsnwirR6A4zunBXu4RoJrdTmx8i+ZiMO1LBMjaQZdLpKP5mw/kdbn8BDs2ystdZIRy5dUwkyoUa
	sfR2CrDz0bX2GLPysRhWDOc391OO7jNqHTXqgY+TYnyTrPPPMaFK5W+WFdQlDPbrwPfjqi4vn6b
	KU1xokk7oZ8f0LNp11x00k69sENG3FhR2i2K2bFzBuHYly8obX1USei6+JIFkSPRNO0qgI7TaH8
	ZUvAglpP01TjjLVDRuLZqkrgqV7TuS4YQ+e/XJmwWhI8pkC2AKYqDzbdmLM01gkR0Va/fqCuKCL
	0ljaYWFGkmz8TIc0DvBgReIQQeTvvGkH2RYxwPYiVH1m3Ev1UFw6dSKfJs0r/Y4Gso8jxGvnXDv
	SBHFKXJ1spOGRuWYTa3rERW+oYwyZdMHt2901k=
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636646285a.59.1797588671119;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636642985a.59.1797588670530;
        Fri, 18 Dec 2026 02:11:10 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:06 +0100
Subject: [PATCH v10 3/9] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxfT8bLay3y6Q
 CSfF0ydHdf4wCiMGtvIxd70F7+hloYnSXYCx28qUcHNf7uLC6ObPStxQDNwVf4S9Z1+8nmqCDq2
 v1/KOIXC4SyDhP6/xn5c6Rg/CC2hVQPZOxcR3ZlUjeVX2ciwhEerbl+NPQjwLmgF6UO9jnkg4ZI
 Jxs/WewBp5tb2WejNJyLkzKm5gsj3frmlrqx3iul7s0oC4/UhQ0GvOnXlx3xQrbyeOjuOSdV+bI
 7nLc3TFHMQ5sBiBsTQDeyKtsF5FR+6jVIesWVb2opg4FI8vPWpqgZ3DlyE08mxh+maQERFqSyYq
 +QJK7HWolEIhlMppfQimgLWuQLDmibRGbmFUFxYfnWvFZ7EkVebqN1sFScboJpFiF+E1WxPp8lO
 p/emrYFIAj5Ev/aUzsSD6H69nZCfNp7D8Wa4Y1qs4gyVhRNJ65sQkpbX+QaC+5836/BC2NBVgdx
 59Vfr29SAsh+Emmdg9Q==
X-Proofpoint-ORIG-GUID: yw9Hqa25JG28Df-dli1m6UZs6EPBsaYy
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506bf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7nlEBIxYUAhv
 R8Lo3gYg5yFoTgvt8aVgyYHw4X4Nr4P++U/IM2v4MJ1FB/pT6oblAOIfOcyvUNgDBFOPPtvWXpx
 A/J0VDhNfPJwynGCIfnNDJYb+gjC74k=
X-Proofpoint-GUID: yw9Hqa25JG28Df-dli1m6UZs6EPBsaYy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. An error unwind that
runs after that point has nothing left to undo and must not disable them
again.

Only call cci_disable_clocks() while runtime PM has not taken over yet.
pm_runtime_enabled() covers both the error paths taken before
devm_pm_runtime_set_active_enabled() has succeeded and a CONFIG_PM=n
build, where devm_pm_runtime_set_active_enabled() is a no-op stub, no
devres cleanup runs and the clocks stay on for the lifetime of the
device.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 8e1b669cae6458f93b8a4512823a6325e3d01c94..ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -809,7 +809,12 @@ static int cci_probe(struct platform_device *pdev)
 	/* Keep the handler off the hardware once the clocks are gone */
 	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
-	cci_disable_clocks(cci);
+	/*
+	 * Once runtime PM is enabled it owns the clocks and its devres cleanup
+	 * suspends the device, which disables them.
+	 */
+	if (!pm_runtime_enabled(dev))
+		cci_disable_clocks(cci);
 
 	return ret;
 }

-- 
2.34.1

