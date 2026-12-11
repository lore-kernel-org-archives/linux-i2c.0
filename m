Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998604;
	b=1DiL1tdu6fJDhIIlul0pC8CbgJ6n7ushtmSvqYBoshR3KRuM2QWG5H5UfZmsck8ylwdY
	 0tpFHikyHpKZQplaeogFPGALf5JbmWfwp0UuDRlthnDfGqaTeOFumiz/uZFh1MjW0/dUQ
	 UA7d+pMFZXYMHc95ovU4WqqfPWdhqUKymA1L0pHbHalwab8dmeaZMD4aU4OBgIhhOBLzW
	 Hx91NfROovDYBMWaA7NtXDlaRSR9bWvuzoO+DzXi/LglP2ReJR6ZlQIDWr21zm1oqS5FO
	 aR6xcNEuGLEhrCYq2lV3EpdpAf11t64KlRx+XvMc3opNHfTtlJwstPRtIWGI77snUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=YHVWgtCLDddOW/+KVOPKfyY55dD9jhGW6gxsTcTVLYN7m00zlGvWMlCWRNfsz0oqieIq
	 TO/DLU3KDnPjgyfzskFO34XfpDkM3CLzowcRcDq+89Zqa332lHr2Q/HdnkSXO3k9JMtoX
	 iV1CSlE/J8IY8lOZzrlFRl0E0Q/s/bijdBR+VC19xu5YBZu7+GaYXjPanZXr6A1QapTKo
	 4vgbfQGjfdcLaunZMUpoYRrVEwKqP5Y8E7rerwEcvIL7JEKIb293UHbtckT5pOrNLmu4V
	 RZ3CTLXqDIju4I7oBGcDRIR71VMb1awexO+fHvm4cA477IQ7RJRzILq0pD1aGHAl0MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DFE606A32F
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DFE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p331130684
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=TKmrrcG6A2zpmiae
	ye92U1xJEssIl97pyvl3iM5b6zyjBdzU9q6gSI7pSrjD/olTizz0N9s9lyzS+Wlk
	vvIijONRTmReb7gnXQzIq+QbDHY53AgOhENZRfIGJcGJniC33/74rnIrN+U3f02C
	x4Ci1+tFp30Rshxo+3t3Qo0thpJtWMrMFeitVLIA/1KG9isSGtmVPZDedLY+XvBb
	NRsTioIaujLPPYzBzfv4YETaPaDixnZmDVdgGRugrPGIJinkh9rL5ftxnyiKaWby
	klz56BvJa4pIPZKE4zylm1CbJO02yDH/M42ApVBuT2upieJptlg3NtJOr9KOsFH0
	B029iw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hk6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso54842137.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998602; x=1797603402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=SJxVEGkG0l3WfznCTebFx7ZAzj04xwgcEYPtR1NkdwR7ITZX2oUutT2JDnITkJLoUK
         TKA1I2q8EoxFMmb71a4aMq4sk2gOne1sgyFJoJB+oCWix3qSweDF62faO2x2lpPR3A39
         w0YM2p/9yuuSJZ+ECYxlGIldTzKqUWxvgd6wU6xWE4pnGD7wCOYge92ZeN35vC7YRhCa
         30vfFXB07/Pl2RLbFqUopuxgPhBGltOel5Ew6YwkZBwreQ8nMVS1YfPtxkTtMrnFy5H+
         AP+sU7zbHB/f8r6WdUARIbOjvw5cjMg9VKkATPzu2HUQVgSNSVHzD2nrxk+KjPVuNIRM
         KgNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998602; x=1797603402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=rEAoSNhTh2eYdUVwGGFOQwv+zr/2Zovzj3fxsuVGOsHYdORgbhfSgJKqIurESFOq/c
         8jZd1NO7s3LhIAdNVez8K1+d6J4JtFq7u7/ELmFZH0Ahc+t8QapUVF6OsWzxUUduJ4o0
         e/U99ov8YuuiOWZWGaGuQRPB3A3D3llUu5V57zp+/egjv3yGJY5NR9FyxWGIJbXpY0vd
         MD8PpeLaafiH+uGgTYXdAwtxJzYr/sMX0f+Ui3KincGQiWZY3ipfAqVp71bdaLoCpASX
         5S464oSTstYIoUHx68U+hOkVnz2hBUwX8lkifNJvg4sLY4VlMVK2WMP7FaspyO3CytUX
         wqqg==
X-Gm-Message-State: AB4q+uGZnQcnSndw9Ed8adtz1ybNJIMMnUyCdXokz71yZCFr3QlM0AiH
	apDZ1ixDotEGsvUHFEMKyRDl9tCiEC9sUU6soEfKoH+R/BcigY5kVg5xiGQE/W5zWzcdPfJyYUR
	qV+qrD8uGkd4vjawG/ZqXLPd836usZbALmcLsJ8m5VnXQ90vFwK4+DFIVapa7BWE=
X-Gm-Gg: AZFdTZfW1Zy+KIzPifbUITLaZvE9mJYqexDVej2vQoX/d+w1sKXdpWgsqYPY+/MU9Er
	a8yPZTPD1WmoC/4SVV8a6k+gxj79hycm8Wio6iCHpN2SHBAQu+XDpbH8wrjmyQoEMH6a9PFQeOH
	JuXy5u8J+k8kgdXUEkLGiuBOc/8RcVogj6233nDJ5MB2eB0fy23rSOxdkbzkRcMcgkm1ewkOAOB
	w62429nXJ6HDrIDqGnKVFECB5XsdptbI0vJjRaQ3ue6Psqhl3N6euTYewFK7dQt7bQ04+nMVSO3
	MigxbKBdBUwQyH9D4DS6tGyLF3CaBniqiO5d2PAsdsA0aoeDM5/60ZCTO8s1b4sImR1PnTy6PrB
	UNeRGsGB7VIRSJr4LbbaXmgvgm2f1aoOj03LclecOgz7oxJS5B6kf0IWN1KFzED7g/ccM1Ebu/R
	o91QIoqLW7fNEbCsv5G7Kr4VwN0+9s3NzU/eWhJy12zpoHGkhRIqGYhUIPp7j8WhJI38U32T8c+
	+0MggksR5HEOqalpYbfQvnkQDntEJDc5baptPI=
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134960137.23.1796998602148;
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134927137.23.1796998601607;
        Fri, 11 Dec 2026 06:16:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:36 +0100
Subject: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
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
Message-Id: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/mwq1U/skMCE
 MK3hw3A9/CU0TSuKg4nT1ClJRHUNdQP9b+55Mji+xdlfeBvMcIKq9qqzHLsw2lfCa1PgoZO3V5+
 cZEQYkAklJBqjqMuqDQJm5Z41aMAczaaWwFjPsomkvl6SlF3f1uZs1beYg6z07MTb4iMetXF2j5
 IkJ9vD3HK3nvPPLvlEDhGtb9RgAMipIub5GbFlUpaArazt8LQgMUoM5ZTZQzklawnNqGzEmNSax
 2tl/MSiRMQ2w7NzTniz6mmEqE+W1m/tNp6voIQb6mHFnD4qoU7OE5n6VAbURKVehhP+DBfY47j8
 ygIKRU1nh1ZwoLki98qnpjTJ2L0viQNYBmg0Voo3ptMZqU+I7qu1Iz+MuHFCocQOkWVR0bqauN9
 nOrBB95yGNOaniHqTtNfdc4uUbMotWogRqcJ9vTj4TzwFP5sb8BJ7Ws1UrtzDeo5SSI6m+4FJnM
 xczbTDvXfUe5QB+iZ9w==
X-Proofpoint-ORIG-GUID: wqINyHMMuPd9wDwreFol_a3mnXgKinGU
X-Proofpoint-GUID: wqINyHMMuPd9wDwreFol_a3mnXgKinGU
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c05cb cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzV4SpXyyHOxj
 9s2A3k2W0xOFxOtXrNf5HWXy6c21J+Q6qyNcsKmxY6FPsbgSoQxEbDV34pIxWAfih1saE6CoNFR
 Qkjpls0ooBID8UC236+Teq8vazWKrCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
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

