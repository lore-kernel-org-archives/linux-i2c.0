Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588670;
	b=VpotGritjwisE0eHJxna0gcplKjKEjtXTSLuJk4/klYHQxdDqMxonBdwEW6tiqRVCUoe
	 C80PVyJr4XADlaBwXfYF3Ai1WyD0vICZ57LB9RrUSzA9C73N9jardKyww5M81ilZklZE5
	 BUuZUsXP9W2ljKN4OE0KpvLdig+dZFoZ9nv+27Kx90fu2k9YrOaT4aiBHG90gPKjIf+cV
	 4HCUjrHkIlT6DDzwuc7TH+alonXzZMjvwYO3Eis2FCyoZnW+PStytw8rEGPviTSECob6h
	 DWfjvH7au0KPqEYsC7jCirlMt5+8BmEKJeHgonqI5feI4x540g46XKQFJrFvZCnnmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
	b=fy6/tvZo405AxpJvhYW12pTWJeogRGc9We+Cthb6LRRuB8fIcAUWNFI8XjItmM6bB+I+
	 LiTnIC8l+PvW7pcY3vdRiQxpcCD+Qj+jzXTX72q6WNMMbe9mfqf5DAlcL/jpJKD0KFPFa
	 egE14Q5e0X0T5YJc3R8TrOcg1rP6IdHFxL9662XlDXZH6lWqsexPp4XptwX2RvJQixnSh
	 nP9Ls18YolGXhuHjbmy9+Brk3ipPwcNqLKHvWdh9vxle9b7KhNT0nnLyOMqZjhN6PYnaq
	 jQAG65hK93ivh65ZXBo75tO4pi2GtATXNiKXY/vIw4X4acXuxYsI5XgadM6r7Hd0VwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WmLf/OMy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459BF606A688
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459BF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLf/OMy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7M1479530
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=; b=QeLNLfiY8wwdDJuP
	8mKJUZQW3zEN/0J8ETAJqXT9uwKozm+IKU17EbLNoSDpdbSTTQQI+UYAL5zbzE5v
	+HOz51Hsd4eB0lkdB0N3n2bFTFug0k5N+jzDKEQR6EEQwLYf7M4l928q03c9xJwu
	3iEEbVLwagYPt90wVAx3Gqzeg5F7L9u5g+U2S50X+f1yrbPX0K8+yLpAgjYYWMad
	v7QEGgph8iDoxvmcfw9AC6ne8GD0vKe24ZwCLOprwmluw0+6B71a4OFniiWqITMH
	eraNHEAI2x1YrQpzgpdGyW+vcm/syu/MshvFm+RxoYlNLEE0OPydLIutt33rNc9T
	AsNfNA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4xv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso154426985a.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588668; x=1798193468; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=WmLf/OMyR7Dmk+NYEv4pnRq7SjGz988F8akCDNOf1iuEgtg5foP+3fc3ZNvxmOxUbU
         xdAgYQIGY3FppnukxqawqYCVzD2brTdDMxSwMyXFnT/yMv7gufk7Xeb5XekB8EQjFrka
         m2sJin9UkmkwbHfDyj+ryYTFYq0ZcsdfK8mdD71Uf3hNJNCPxkkp7eR+R+H5ClSYZP6H
         jUaketMD4FSZvQ6KpCFdFxDIZeuB0Klpx+AMPF65cYvouEZo041OX0eof2fxsb5qugjn
         o8Or0i2LdehY7WcvU1uC2SborvIfajj/XkkCm8z2JsOmXwsRweE6YHa+UTe9RnghC/YV
         YbBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588668; x=1798193468;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=fj+RZ0WCQ1rJMbG7KppahKarisyd/aYWXL4mloVFtUkAkruPo+KvasDAnQ/Kz8VC9m
         phW7TQ+u0JAsXThn+oTFU3DOBiudRStJP5wCQRVQA9O4+PvJIy29ixN3hgjouvp6vaSE
         0xTEyjqJ76V9cVp/XqEJAAdB3YXq3Wz90mVbBDSVBYIIE8Z1Gl1i4CY9+u9bBPWdNZWS
         3sSn1NBAkSTdjGadmKTPxYbk7f6E8vHLhTBYtxaOd7JN34chvuo3+qZo6kHkSDMd4xsR
         +sEwcE1l4BvO64rVQoa9gqzmot6C2qr5Omii4vN9K3iYCKLIRM8ty8jtrzpjmGuFyMWO
         WNVQ==
X-Gm-Message-State: AB4q+uEDpEyEW9Hua5xy1vS7lDRvWEojNid6b37p9s8q0rTZvxDJoEx2
	BwtNgDKdZyOJXKzdyHG8VgmRZ+XJsU7O3/jbA3cb14Ivs9OjxqY7qpB2q/U9PRq5tzrzqo8/7RJ
	7tCVfehnvbWY8ENHyckI/WT4TzSNGZWpn6Wz12V+38MLtnKR+11ZHRE7By0GAQCg=
X-Gm-Gg: AZFdTZdZY4jrhUZ9F5rGHFHbedKUtbPd7a1Fr0YUeNTS5BcK3pCjM06u+p8RvEb3lTr
	y1TkdQJh5HxfCNyLD2hOh6hSkL+TbI6vDaFshNZTial0WCEEs2rYN8vf5JIXPDh6gx9nyZlqNCg
	9ROOs9XvTNssphHYxFi4RGY9I0yIRvqpOY6ZCD9x8ityqRRJDbQfNgn0rzrzVESN5lOSbvFIqCs
	A63lZFFHT6n0EtNnJLPtYQ4cRiX7tFf4pVdJbATRERHXJmV8saxO1c+dEv3p85ZkE1sDorfc7u6
	2aFYBKfqBnR7YXN+ds5NQ9in0OMqUJOTs5Mc9Jb4ZGW6SjeZNttteg2hKGbbBp2b/sHmskj8GQX
	8OMrBY8R0nE5LFeYq443l7tL7LeeqdqO7u9PSj54WjqZJA4/nelSEpZHzcdMlpud5z8YvXexX8I
	LmE7YJ9UOBC2id3zyQP94K/W+I0jrpNmj3NCWzOFLRD6UWlOb3726kQefqBhobHPoZHgLbBN9w5
	dcivaFNz6WzpBDo5SSv46Ktc91KwpsyoFYzhAM=
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939232285a.29.1797588668325;
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939229885a.29.1797588667844;
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:04 +0100
Subject: [PATCH v10 1/9] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261218-cci-imp-v10-1-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX6+DVUF9qiOfA
 qS2vMB9NLULKfFW58GTPuESHzux8vprb1CT9Pdui+6jSqdAMjcHMrD1tREK3CD+75oL0CVPBgGB
 WGeAZ02+0mkvaSduvtSs6M43VOZtSqe52LL0A5nGDGhRf4f8eOkvpKeR0lRxBk99dIGAuslYXI9
 UEogPZImev3xjK+64AXwcawkSDEVMgQEXrxWlVH1KxbV7DPpdC2E7yGYTQkLXgk8BsyBbGD8H76
 7A2OGh32bAZMSY4q7KOp8O5LKg4uIY1X/vUXvLEsffI1aFtO7g4ewoHwpc0mTfNDSrFMT++Cp1n
 lUDoxOwQdryH4soH/81oBmFe1xHMb6jvakfuTA77u8axCOBrE/+7t9K6BbLiBVfBEIO/PUJba1e
 RvpKDqRSbOt9y+GJqWSPprhDJKjo+vdwt1Wi1or7Q0odUZ2mPfkgKq0sCmOIrQeQtpzW7/Xz80j
 xToX+gH0P27HDqeqAMw==
X-Proofpoint-ORIG-GUID: 1BUxR7aQS3wUnD_jkspVrhSW_q2khb1P
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506bc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2KNw/msgLhqB
 oouhkvGi1sVqzFY++Wy8xmBkejX0aU+4GN3NbvhqKU8BxKBn+eZvEzo7iraRMDLGLSQzyqWMxUd
 LcAasI/64bJ4tdpkG5TjLmgDu0dUeho=
X-Proofpoint-GUID: 1BUxR7aQS3wUnD_jkspVrhSW_q2khb1P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

An unclocked register access raises a NoC error, which hangs the platform
until the watchdog resets it. The one-second autosuspend delay usually
masks the window, so a plain unbind looks clean. But writing 0 to
power/autosuspend_delay_ms before unbinding hangs (tested on UnoQ).

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1

