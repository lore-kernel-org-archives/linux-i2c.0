Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041953;
	b=HzMfAzYAvmMtjmfaOcz8+Zxb7Xlp1mMXigc2aev6g3CqOvAqA4jr+Lc8CI42eJ/HsGJs
	 cDovkHhwPb2VPfiTuQhkiBztFwkXQ3jNQ1cDXG9dXrM/836K1oTScGbGZ8g3XgJK8otlz
	 UX5MvOQa8ysD1WWyqUaB3oVmtC12ZPiFDFyZfRj7L1/MKokBdnbJyO1MQ4B8hejRSnPc8
	 b+svL8ccRisFVxZIDVfR1dE2YjK39NoTZ8Qv0SUH2bbdI/oSuz3GvVdUN4aCz2f/zsHcp
	 qlNTtqwy3BDu5VrUozhzt6LJmOSIXhel/LUPUdGYcdwqXVw4uRa2UvYc+Se56kqTSvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
	b=SB9w7Zzz1MMSQtUiDFm1wNMxktae1ht5prGM2ZXOLz15x4KW6tZ3SOLk/p2veTbaMx5k
	 NRK2rD5tn780bSHKW+LIGJTGctQFy4277Jp3eIU2TCr8ux8wlCPR05aMYhpap7MdaYR+y
	 11y6MDYWamI4t33uJV/rqWsOOEWJ8uDWdys2aU0tKJMSYa0luPaVFqEJDP4Oo/iSXzNVW
	 9F7tMMNC1nTUwG+sPbHJLiUX0MHx2ZdD47ip4cV+LF7E83K0dRqyZJ4YVSOMnyUu0KK8w
	 24wuFirVnxlI+2TBuqjz6R9Cwp25LjB1ZdES8iNIMkGtSVCxvM03QNiVsHmin1LpdRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W/vXeG/Z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVTCSOET;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F29C606A685
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F29C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W/vXeG/Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVTCSOET
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHqtq1969745
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hkPe2Mi6MZfTGx+vOuVENe
	nu+uV4+LNzgh4wbvxxtm8=; b=W/vXeG/ZsmXkbu7ZDQBpY1buBMeDwxltzvAETo
	DNxNxqjHQh6ZG4bOFGaz4uulA9G+nFEgq5OTGwyyyoMMScam6rWAvpIMn/9e+aTa
	7rGf2tw8W5UCUFA2477bf0xNPlJHa5OBJT/albOkm29Ei06wTJ8f+78V7AVk9QtO
	Oods2G0Uk3VFbxJ7/59EdjXsWnwcwGv7EJjosdf2+FKeLfUfw+Za84tiVJT7vxjk
	DlV45E0b5lptXVY4OZnBjYFpcs9xEJcOQdAyaRk2SpmN5sPkN7GY+EBfbEra5h/n
	iBFlXTilwyxcG4bIhRMTjjg02YFzPO1LXxNjrwBQxWmIEV2w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ggru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:32:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9907539aff7so6796680241.2
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041951; x=1796646751; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=DVTCSOETIQS2btV7tEkmvrkXNna1Lk6imj+Sp2TmhJwu8J6ABvZ9v9XYUBYvmG2R0+
         DWLA6XnzteNc7GQuK/p7QvRCkmpjUC+e8MalszBM6VTXLRGdftzL6mqd9k9+wnfi84TM
         Bgh101xfWPJc1i75K9FjSoJGtEQyYnRHRXWPzeZxI/mH507QFpkxWNxWG+4J0yi6LkbU
         XvRCi2+r4vCBJ5yRv/KFC4FAkQh77CIsMbZo63MpNCmcGXuMcrGyX32w0dIqtet5NGZq
         dP8AcRAiS43c+nEhZ8QczWWfiLk2ILb0T36Ss2uRdATnmxj+CF5/JH7VhLSHAJrFxm9v
         dMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041951; x=1796646751;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=lqpmsC7dUKLpfX9qc9YYQaE+RGx2FmpxT2K45Pusgo/M0MPogRRQt3P6smh7jAqxwB
         DQAqTIUNoiUwNo2oLlh4rQpYyUzgqPIuR+AFdc3JW0SOqrJHVCiagRgiXCSeg975wL4J
         6YXOZAm5cepwVAvXfizyQItXbGSytr3O2VwXxLXt89iwprybZlZPI/S9byGfa6O5xsyg
         AstdjeZNVBkRaomLwj3TvGi4y/c5HYm2oyxeyU0hN/7a60rrWTHgDEAo5AUoaGA5W67H
         lLYOFUmZy5qJHVV2UH6Ta2AyvbOApO7q9BPs2ggFj7ELU4QwVVqsDwgTnCuOSDwsecJL
         79wA==
X-Gm-Message-State: APuU4Z/RjPHnhmUmNlzBPQpCutBESY3QzOLKrOa3gSRzadrHB5jvPeEz
	ZYX7SSUgymDoNInwOrq1rUuoaZJ1gPd4MQLud2gsrrG4Lun6RyKumMUezE2D2Lv54ULFIW++gpW
	zp8G4u+2pbLpw/h9N5UaeOyyJhqBx+9CSHPiseFuLOhd+knW1oyFfAz3hiCkGnTA=
X-Gm-Gg: AZFdTZfeS0sBhgJ4QL7P3N+LbTkqO9qiQREpQ1DY5jtuhFrJHTyGFqwkDvNd9iE6JTA
	GvIRIUJSOuABwvHlvtBjrKoOxnKlVui5TLDDezPxuvOygLD2LFG9xRKxj+eCaRk9lM1v7FmUB85
	FgXq3Ovcv1QR956TomkLM98Emi4mWOuMxQ4N/1V0p8zwMMXkQzwCyP4IJcascAPjQUD7Q5HI3WF
	cgVQV4mBBlmMqrupXmYNUPkmj/SjOk4bnjN115ATS6K+ebL5kGZSBYLOyY4coujVLaQk2mfJ61T
	KcIJw7FJvXMRFSyDjCfReAxlzbOqkVlK2VcQDsIOQrZU3sEf025uPYMoxvRlW2W2XWe5T928ic9
	/5RMyzKA0vWHaO9AENc93HkvGuQZ+NcvP9NWbM8EL2KmyxNdtKUA3UI7fUjRfu7OYEGJPTq5lKR
	TX35I9CRQM73zGw3uA1YGIvB/IDHdmfhClXacuqJjm/wjK8+PDhdMBajRruxdXhh+xhC2d1eu/J
	ZlSWUBMc1Cgiau4yhxF3Z+mdWcn
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689744e0c.0.1796041951393;
        Mon, 30 Nov 2026 04:32:31 -0800 (PST)
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689247e0c.0.1796041945855;
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Mon, 30 Nov 2026 13:32:23 +0100
Message-Id: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANdsDWsC/x3LTQqAIBBA4avErBvwJyW6SrQIHWsWmShEIN49a
 fnxeBUKZaYCy1Ah08OF79ghxwHcuceDkH03KKGslFqgc4w5XRj4pYKzm6wKQRsjPfQnZfpDX9a
 ttQ9ceUy3XwAAAA==
X-Change-ID: 20261130-cci-rpm-fixes-8c462ff3551d
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX1r1hZ+Wa4jbe
 cM7Eg+LY9oRudfkrGg0i4XyRJsbc7qJo81s9RgqGOl+rkKZZUaVmc3+UADbYMcwRVToy1NuLUAK
 U3VcLuhnl48K8j9YtXx7sdwYeUadN1w=
X-Proofpoint-ORIG-GUID: RE_-C2cDiofUwo8gHEnsRhL_NUaTbXWy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX3EGzqT6a9qaS
 f/qVpOIeWWy0Wh9TCU/QBeTVjPqNdrmgHIs6QzO5375eI9cFfHGiCpmP/yzAaPGhnqADZ4AXfT+
 PWHBcUUSP2E2r4PGxkl+cYYaybvo+T/zxkYOfAxAlG8pp3o5/+CkbvDgNFFYEiVOXAeUF+QpiW0
 OskNsdocpRF1VwY319i8yioLZ3a623cY5bPmKLzcbLhypDkPSKlkQzdF+5YGD8tJM0duhUPBh1F
 TMdSlsLSeaVuczol4XJLBgHF5iNrHBZ2GlvOcBgXTCet308oZ5vew6xImiqTUypWWrGOpkN59rp
 FyKzM6hxTDya+Kpc6eHe0T9DI5yR1gbR3eR3qqYHLTXL87ZBmOnhUiI+lyxrE1gWjEdE/E5XTyL
 cXtDQSYtVx3/WlEYe57ZrUUzbdpzCQbNexfcgmBBbvT2Z1Ui3QraQ3MyRD9H/62tFMfAEBL9bPt
 YiwYhlRBxamzIM2k9ww==
X-Proofpoint-GUID: RE_-C2cDiofUwo8gHEnsRhL_NUaTbXWy
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d6ce0 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

Two unrelated runtime PM issues fixes in CCI driver:

The first one makes cci_remove() hold a runtime PM reference across the
master halt sequence. The driver core drops its own reference before
calling remove(), so the halt request was written with the CCI clocks
gated and the completion simply timed out.

The second one drops the now bogus clk disabling on the probe error
path, which since the devm_pm_runtime_set_active_enabled() conversion is
already taken care of by the runtime PM devres cleanup.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

