Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041952;
	b=bftS9ZpFcIj+bh4eSsV5S3akkW+UZTg+LrkmVq/AeMLJVpp8oUgnNENKMoItUZKgxGrN
	 e2X841Y/ZUK0bW2IFYDm/FI4T0nsW4D5vcZsJngRm1V+1l/N3Dfc3EfVeCb/KXXkGZsEW
	 DmpH/sYv6TQ9KPh0OlCzuroIbxpruKZ7blAQhBDq43yh7sDEQ3R1auV8jSnAx+Rxp9Y43
	 2RFWt8n+13Mkd1V/H6aXAO759IF8zEoaWN50GLw4NokrHjzhCGDCC0V9z9Fy+WmFKVjfx
	 WbL/Bntv1dfSlW+DG6gdN1TBPtghnMJDeAjpHIc1oqp5mWne6cpA+/y9GncU3mi4gHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
	b=WVx3FiqGF01pX7Vkw2ZHq8q6JZT7enXb4Hc9Fft7/ouGwThwCfcf6LbAqAaMXUaQ8dQa
	 lodyxi065Kzi/Ead3625mm+qVKZmfvCheOjs63JpLGD6TjCFb++WrqCHNEDxj9fakmxZ6
	 yQmkLEwcNI5P1nI7FY9DP+xfcG6K7SpdU+WIg3P7y+HzqcWu0pzb2LRUgx0dOpWVIGIvk
	 8Q247D1Nrru+LoIGuozpjsep6mC4sHEF/3n9u53GA1v0QLVMBIqAHikx3hG8ZeA9oTt13
	 2YAELmiQizW1PXO/O7wJawEly5dhITjC/pk36je8Fc7mJzjtT+5jagw09v3KDzCfQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99D9606A335
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHtZx1969800
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=; b=eqQ0zT2i6GWZSipg
	i4y+ejd8Z74gupWJurITJUPFDS1h3L4DAe2moZjXqU56PHB6IXzKqJ6b9x9rYmqm
	Ue8+5/xsfXEXyvN4TVIJ/uaG3ZcHkfCsSJ1TmHBV1lVeETNgFHnPGjw1ImaLW289
	w57jX75qjhZSEI7ngSf3Tb0w+lLM8BnVOuxgrRZSnAmqZwps8x3uDwCkGD1vwrDf
	7wfKbv6skZQ2ljvxEEWagolMYyQ6wLUEhtuVKm5QAoLyfCgN88mxzCTjNzUxuqqO
	qpjfKB8AO1WlPuiX5zmFnv/pBe6vbQ0W0yAe/HRyb6bf6dr8664NR7/KUBPnWOpJ
	Zyleyw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ggrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:30 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5e93fab204bso8019506e0c.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041950; x=1796646750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=GkudjywSBUJNLQoQ1SO+coCGzzLhHYoQOi4oGzKxB+P3BplpO9IiazurgKUjFyW2I/
         pZ7dwUvkDXL4N3fdy2D42Zvx9ej80XJCw1M9A/dtsNAJ6OnLmMhm+5pKmGGuoy3TJwWC
         D0jF675E52TYeQuv83DzkWJNcDST0xN4hWS063Z+tjaAv1WscyGAgvzGrzlPki7tHBeB
         pSKcEG+0CVjf6+ZNSIOMxAns9QMm73bGC6BioyquEMYA5x9fLw3qJ+dOKihoC0v/daVN
         rsuxTPIhLZwTjz1YZ34GOsNBq0iI7Ti+ETRERvAwS7KDhO1AMsBZCgtJWMMzVOKof3ZK
         DUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041950; x=1796646750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=qI7OVqCXWgQscEQ1smWzbEhul02L0Yg5EubbULSoB9FtmXVavbFKkyiUbExRKo8muq
         GALfiikLIZogbNaH0PRTY+kk8D+0SRFuf09b4VYBfT4CRfMLXN+h0ek55Ar526Bfo6mQ
         jMvscKWffClagqq0W+IZlqrFHK+qcCH1MqcX7fT1v0b6iacHMvgoXiBSvFtfYP5NTYsv
         qzGHCuTOyYwo3uAXjXRMEKUYaFKF5sNu2ZsbrqqUQv84qx8bXrc0XICrwlT972O3U2fi
         +inJ05BsNbLGNAfnyzIh/4AXNxAXGnN7Vr8fYriB9s4ROI8ae3ir18pEXWqsIPvFf/yL
         vaMw==
X-Gm-Message-State: APuU4Z9Hwy48XHc+A+N5QwdxSHYFcamS1uT9K/MA6czBqrS9tVCJqZy5
	MsuYpFNumgeSBQCv3DgLWxf9QbGHXuW3FrD1gRWGox4hqQmcDGWJKLhx2uVrPpC8CQaX37K2Isr
	u1kdKP59VZu7vI5jz0WrHRxwGWJG+02stjSfW+l1lOJMmNdUKNzVeupzlZq3TpVc=
X-Gm-Gg: AZFdTZdYPYmUtY9r2cBz6Do+hzuvMdmr/6hcWh9lFaUK9aLI4Mbbdje3G2TYOl1S5pr
	CXiBwfHcaeqjPkBjQaLlwrTAyQJEwgeC37ae+SfFc8eBVd5yALCT79GEgcd8A0caQkJznl5mB54
	ABbLinjRwwWMMcdEpiJywvn3j2KIl9fm8FNgaWCvK9JUO8geG+T/GUtkzkXFFH8xdEoWydOvHlX
	ObaLpgo6eP4ZbnAVzocz1zVNYWQWpM2x8yUevnObrl17dz4eCYFfS7EqKeEePvdRZZAPRjVZNfV
	mOd5XqjkGUIotIvJ9j5L8RgvbYWXCgZ6xLQeS0qUv2M7SqawinWtVBo7jm1Xn0J0XxhG6DkY+q4
	YtNGt2+JKhrOuqqip0Y0e8rsANBdrxYDf5eocTwfTPkPxGr6GssOpVOsI3zcfElFl5KO5Bo3H6M
	bJGOdAzepKezDYuggkN8kT6ixFjtv1tkkIjDT41fPvPEyUSrTvB5ZOeHIheF150pOwVgNZJO1b9
	pL2sBCgK5k6sDPyxrZCw7gbezEe
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686693e0c.0.1796041949979;
        Mon, 30 Nov 2026 04:32:29 -0800 (PST)
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686658e0c.0.1796041949539;
        Mon, 30 Nov 2026 04:32:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:25 +0100
Subject: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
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
Message-Id: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX5aA2fR6KQSbi
 6O9FOaD6pnQ32uYwDqrxM/JjflHUZxbHGD9SJMTotOlGlX5d5JLG4vvfQCa+QTYF4xXEZ489tx8
 7FZHBofm3j9ETiHE2lKKWcXa4nfd/dY=
X-Proofpoint-ORIG-GUID: CxT7aG1LRQ3Gh1JRmoD2wgywQEMNOSBo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2vuwEC0GYrD7
 c1fZ8MinBi5WBQ0tjWjQkBRpAjNqIq9C1ffXaZRcIGluJg79O4XKlXnjgAknvB/qR05wYkD3pmn
 SCt8Ff3pb2hnynkPKsT0ZPiH520u5/rwNREuG9ypv+lXpucitOyW7WFMt5VoiVJyiSJGa5nt+hI
 qLUAWnMFdyg2fT08BCosAz0VLcD9d00gGIVPoOEcEqhCy6xKXyFZqKv7X0oc/6ta2a5CgpxgrbE
 KkK0wOT2g77PqgmDIA751IEOfLyWT/ARXSBD5Kry/7A7Ggt99sGymfbSu/gQcKvG4skMm395Z9R
 VDX2nl7590gFv9H8iHp/c+fu2dDj9aXTRiYHzaZtGXrKgbtkIVa2+o99jb+A8i05ylA/PQWBGqy
 OU4vrbx1KDd9cOPRd4Lul7DiVcTS9q+kAnoPqB/9AvuWklI3CCgYQGFRfy0t9LedYYJcze/WmOe
 IgSrqNOlylpTsgxkR4w==
X-Proofpoint-GUID: CxT7aG1LRQ3Gh1JRmoD2wgywQEMNOSBo
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d6cde cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OsSjpMa2BLxMuuoWWBAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo, so return directly rather than
falling through an unbalanced clk disabling.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2ade1aec9ce5aacedd 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/* Runtime PM owns the clocks */
+	return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

