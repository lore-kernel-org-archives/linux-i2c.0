Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041951;
	b=uIlg9mTrlHLj4OeYWzwynWqgQmTlaeTkdPgkEaYx/RI02w3OTDDNzITs1Wn+cGK4qqiw
	 FwZr1G472o8vA72HGGJXoGp3yGY9uLADrOEmNoGKexc5rVKN9MMPgQqxGdBmjA8lI0CHE
	 Dvg9ZV37NtT2iQylOh4kNOwcS/ffMNf4IezfvYMvPNVaebY3qhyoGxzubCviw0EZo45WS
	 owJ5vQoirATPKEItuGEn3mvmgU8pArdov29KDZ51/Om9f9BUEpIKXH15E9gJxdXufIm/U
	 zP05/eSISFMKqk/8opsoTDLT+c1ih+C2XDR69WhckgPbxfoMZ1TK7UB62Lp73Ick/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=1VMR4q+mo4owFUlcVEdG3c/xd9p1g6GEdQz4Y3+is7JXp2N9Zb8hQqcjjtaeJfZQS/Er
	 KLgUAGKMMUisPb6IhEItkv22a1vB2h3W3ycxoZkZv5/i+1YxEQZeo2JlUWGRVVeI/Gs6I
	 U6vB2B77C/kxi3RSM4rspw4pZ93tABL5lnWUBL8RmCbP/ErSphMVTB6QDNBmPWMRfu/Fq
	 o2ItYS86lzf4th2uoAghM2H5/quPY2Qe+DO3/riWoouY6Xm9WnjERARsnH4BaEvwnO9jA
	 bD4NKlsM4emHCc+Npj1Zti/vdDUIAp4xwXz5aN85ZViB9gKsiT66K8s0A8fyXmHR4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rm9a5tT4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB25606A32E
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB25606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rm9a5tT4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsKh1721322
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=ZbqSJuMhXyjxbaHg
	Vw/CO6DeQ+vgzn4j/HLVcj1FqwOOIYnXpf8MtLSFMZk3zLTuPdMvnOiZzgljM2Zx
	TSmmXHVwzH8KnteLxNZmZ0GlTlGkr3wagX1o0Nw3haV/Z1RR04r7Uda1rQ52lIkO
	djLc5O8QhYWRQFeVS8RkdqpLiqS713A2v6avT4XhCCCvD1FBrOcYHLTEVlGEFMEW
	Bx3LIeHOLlYOFlKhzzBl/3MnkzhYQISyAUsr5Wit/CBEi0jGkx6+UhQ84vea9cmk
	aZyrlyhmcJ3oV93dug1tJoCKme6ljECW41LddPUQH5IUJF2x5srapOELJeHqmFGa
	fH1dYw==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs63q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57e3f40cc16so4503281b6e.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041949; x=1796646749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=Rm9a5tT4t16qIFUgAYhjzn985LnZqIIw+m6ZBT1qIdTfy9xY7Z2swwpjC+IO2sX/tf
         dqUTaGETtZ6iRvSPVocelr3MjXkkZTw7RK6wGceH2vSb/tV+Oefc4G71dtK+MH1qdsuB
         rTzjEz+GBLuU9AQ8fZ5LyUVYFreYv+hZRkrRFzZ8dGyARF4EGs625X8IQbzk+l58T0Sv
         OYuDIghrZ7lIe7cf2EWVx5maIipUs+KuI6rvdTiN30SkH3r8wm2c2UibLCQjWAkt4gak
         GdMWRKj1Tgygoh4XTl6qTuhBFcEMr/nZry8mMXa7oxTOZXMGw760hknIfpPIIXyVlPnr
         J7og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041949; x=1796646749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=apYcAL/psOGu1xrP53Fa+c1zzu8T95U2PqG5XE0kD6GJ0/t5stw+CBkYO3eBxsaaAj
         7i85r0daOStAuaCprLuH0SnHxkKng44ICmDyfdbxHpoW6rzFgsyj9VVMQIVJ7nCqHy1N
         tf5nKUy7SLLAFz5vPSRUKs01sWLKbE2/JUqVjd7l/Q155qZKLPGBYthMKJNPZidwelNf
         pviHuzNqSDOwf6LfHt5wdFgApkhy90EjUUdn2/F6/QIM7B1k6olrko8kykaXcL8FxUke
         tTktpgy1E+SmK0xkBP3VQbluDtgzr6PRLw9ppuWj4RWSyxKMe0mr3hhNxXQzhaVnD9Kj
         J+Mw==
X-Gm-Message-State: APuU4Z86b5jrtzJ1DPa3L2n7XPeJPg7BIA+7FsVQ9GpxhPVivr9/kpWj
	VqW+dSkJPPfmQ7H8bO3yQjO69m5KojUcELQIMqtxytBr+U9eLBAlcDEqH8T/ZaYlPI6UcmY7aSv
	TrAeYIJna0A/QEBVQHf+Z/+a79bVQSi4exdFL3cWCcExlnY1w5Ado0mKnxOkBhSo=
X-Gm-Gg: AZFdTZds2eKR6vZ3Zo5VlHsgES4OwMnzCoaz4jdynUwYr7WsMtC7HA+0PWWRaylkZ8y
	Y5pseU1dIv7+zZefOuENA6b39/xNqm98nNvbV7hGM8jkWP1LseQe8qFL6LkxqOvwPjvoXNnfqzb
	pEHMOoObyjEO807NpcAqQdcOgCrPS+0A3+Qo/ZXwzwqLKLZsBf/7HRtj+COu+geXvEww9pSMPpF
	B4DAi7OSp93xRm2fGLfYh/8e9uYIM8jsRtBwXx0Sf3TjqQswZ2oI0PzBiQ/DG2cTKPq7HkeHk8x
	tU6fM/Pky7JOJXT03/Bh83VGq3uH+QAMe2SeFlob+eAtmySXw8HV2EAh6oaqeskgLiFpaMRvj6O
	73cMcGEf2peW8Ugnjw29fFqMB/1iHlXHPOVG9j/HgNRLyIL6xcHwhw0xgqETflx9QrLoo6QcQxZ
	mbvyeYrVWKm6rE+ym54k2+aYcZ4/blmlvsa3XaWVyc9QpZYZRrR3aYqYhPjrC8q1En8Rt3/7RYQ
	fS+7IxOkjsaeoTpfajym7UzjRDB
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841807b6e.66.1796041948566;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841783b6e.66.1796041948142;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:24 +0100
Subject: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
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
Message-Id: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzZvYAxYD0ae3
 vTLPX0jXE+5NmELRkK11W82CycDlSPQ7y2fZu2m/+CCOcgLfWSRVGtyhgx+qQLTqcO30UgusbP5
 Qu/RFvkRQFsRN1tguoQcziDSzorkPuI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6cdd cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: XbsWM8ZklEr00P6PsphMZ7KWesuFM1h1
X-Proofpoint-GUID: XbsWM8ZklEr00P6PsphMZ7KWesuFM1h1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX0bWlvRHhsDYc
 FXafXxiMTuZ9CWInL6Dz3eP579wmhVr31jczclyNEHiNsKBUl9p4eRDIsI8k9n3T2SiFY+vAhLN
 bM2CsWrPEa33TjGlQmMt5EFw7KSvNbhuq7P6lM07Tm/rn3F4KqFFhYUmqhIBj96Vlws9Ub3YKW9
 HjF+YbRDJ5H6WxTdYIbwBhagBInF+xnsMShDYNM+Abt1NXbpQPZ8rmpsSo5p2IMNVBbVNiMaF9m
 x8LfunvY17L6v1BoCA41wNlU2Ig2HUX1ca+RxWS1sc1Be4EvfHQoPJsfwOxyBCig6dX3Wimxa8s
 BEh3BkNIEWywyjmswqTp5fRDJxWyhyS4o7c12ly8Xer0jeQ5JI7p1P5edvYxZgcKurfFVy7lcb2
 dd68Hs25FEYP3OSGH0Qnq/VslRNSkY0jGwVnOB/0+U6jsCBlMTunjKyaZXg0KkRbCBDK3k+ACfE
 X/02vu1aJt7cVRHDy5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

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

