Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998603;
	b=oRKhf5a6UywNV5nOaknCb+nPy0OV+xO2o8r14zEveeqcTos2x8hCxfZOc9asoXPdtoDN
	 ChftWWvp956mZ9zyZO+MwFMM2tS1nUiaU9p2cPb1Mmck3VSIH8c83mU9FzQYQkiaDS7Ym
	 NK/tyeKMpIvglwHyFHPrUYlpP3sqH1IXTrYRK9WyW/27jbMBdlOi1dUWVt6xX6WDcA3xy
	 Ewzh854Qi4RUb3wyKruhgkFDSstQWn08sQOCzsBcgBUJKyQnUAXVaBuL5voC77gWS4dao
	 cRX60rA3VY02Tzqn2FBYkCfs2Io8tCFoLUORxizfEOrH9Gr9pVJVqOKQAip/Sj2UGhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
	b=nrJYyRmo6IhV5Fj4AFZG4PkBpj6wwNjCvqYBnAPlFpBOhMIPJfDcVPqrklx0uDFRFKX0
	 ZQvTgmEQY8e04f99nhbz0EqUzBLTw3a0SsVgGwl7wzn0Yna44bxQ1irdvwkfws7XieskS
	 6n731UxoEGSL3/zFEzsjbAlORaOwGKjwBTWPRjI3GfEsCwtYyXEvJUORh5+DgiR1aYgsj
	 uQybwGK2CvGEnToLCO8AewX6i6btJvsJYcJ1hSGUCIz6TDxw1XAic8k6jCuhPISl9Ky7T
	 CtgFW2ahn7OGmPCJ9+rzx7fK5+UGHGkUlNM+g30Is7bllS2N88XVoa5W2QLKlcyyK0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F562606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F562606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRot3405957
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OkL8+slGZl8YI2s6P0lH52
	Oe+l/z7yoj1rxghIic+Dc=; b=Fh7usttrV671tXaFYZFX9SOse8OYiT0N1fOQkR
	helk+VkuT9i0cm6CEo8AJJqxRN7T+ZF2ZsKv8Niqr4r8At/EqBMOq00YA5Q9U5eV
	ZBPrhpucMOXfXHp6yeTIVpXPy6AD80o1hkunsPB4tDw4tQuoQRVPg2YV23e05eW9
	wz8h7iNlvyqCoqhoPusKEkUfvXwmlu0dZSuc45MRWtApSWin5OrfKmYyply5hMar
	sKo9CMEUe08ESzQ/pAovxVJEAlZl/mgLV1+rmUV1mH1tkrv/Rbd1GBTif5WCwe/C
	FR3KrvFNYX06tqY1Px6L/plrYXfeYWC0VIjQ4k32T9bmo+0A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbathh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:16:41 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6dc2so450644137.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998601; x=1797603401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=CJn+qm8k8xxEiLpTUMvCmHmyGe7hUTzyJF8OwifcnAmMzmXCrUTRZsWOS5ZDcXiNny
         nBFaMiab1ZTgHPTC8QibVmoqHwEjvIyCaeGF7RYjLVy2sEXTRnM+OAmQRcolCzcs1whF
         x9mnUM78e1M8jl8lNTdkU6y5SctFALsKG8AoesiqzP3VU93Q11xU2nsMaSo9NltaREMO
         XOoNyXwaWrgUC8ayW3EKS7Dq0Cgq9Kl3EsA3RW8okP5EvWccA0WpTSviVwe5FEVbzbfi
         A7Gv4nNLje4+ZSwpbr2pZ0BJO76+rIMVv8YolhJq2FVOB0dOWPFt2KfE48N05EAq9Qyu
         5GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998601; x=1797603401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=TmRDeuGnOTLc16MP3KynVuwC0JS9B1vK+/SEtMRZOWcDWzEpp2FF4koFjCBsrD3u3l
         /xCNUUGJUiJxPbZq+KDOaKs4JB0VpIFrEYanSejVNIFENi+DXW+b0gAFnU+Gw9yPM4gv
         hKqOeNFTp9lATPF4tC9Y4SKzvbKueOWz+hqP8aX/ap/crrTe79K7zBthoCDTB3t/ESiZ
         SKg/TkxJ0Y2bhcProZEC5+985GOtgkJft14zOexORn4DG5GP6dOJZdSbv8ZE11ngKcoq
         LPdMgueawwi4GBGjh93tW3UVGrwJ1rdXCbyvbaAIDr1wj4j91vAWL7LdKD+FeMx733ZR
         IEwg==
X-Gm-Message-State: AB4q+uGLzhpMn6rwxYBVGoFOqPO5lqhqn3YyXq/WN3lhTcRLS2C730vV
	F1ycAXaVtDfl3vrOuK0jZ/sFTHFjpuOldd3TM2J3o8wQYRNjH2TpcnoGemX8CUkTPJeezHZ8eWt
	QxuQRfisuCiGsEhu81gaTCac5dBrcXo2tnxrysktWwsSd7dmtqp9CdjKCmZy85bo=
X-Gm-Gg: AZFdTZeFLe64DUvmkoklxRIM/Ieg6WCVfo2RF55WosYEvKXn9RBnhbrS5+NN4W3q/i1
	3em7UHah0sO6W5HZZpsohDl3K/HyW3hFBDS4OU8RzcPYJRanZGkkBI0+4F1ilTrXj2pO3oIjKY9
	0M0Eb1g/4Al/KkusK8SHh0lZWqjF3L7pOpCDaPtrEfkjW0k2p8pgY2xRDM71VCgkgBb90TpAhj2
	ZB4O4Fk7HZ2Ay17BnyDbLpuJRP2a/AXM8NOprv/48ETHnZ6aaa8ZaZ0Dfucfupdx/Vtr7Aw7Flq
	MqrztMYANurrnhIi9J+d+p0UrxzQJoALeMRcW/fRBZSFt+v+CIsAk/MP7vnJ34NTsh0x091O6qe
	8leLyFUfRM7yhRQlVqmJnlg+q1xLcGe7nIZVK8eY0uoQbvfycgMP/FCCSGwmM5v6ivhRtXnLkNt
	0sLblKoNcnem1ZuxX6A+PlbnB0dwTHEWJCOQvBfgZWlcY6MwXjAmHei1sQEse6T7Th36LNgi6JI
	95X2c1ot6ky9HWZ5wwMHbkpCVoQPrqJYgyOGhs=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247583137.2.1796998600702;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247559137.2.1796998600214;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v2 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Fri, 11 Dec 2026 15:16:35 +0100
Message-Id: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMMFHGsC/3WMwQrCMBBEf6Xs2S1JmoTiyf+QHkqS2gXb1KwGp
 eTfjb17GXgzvNmBQ6LAcG52SCETU1wrqFMDbh7XW0DylUEJZaXsBDpHmLYFJ3oHxt5pq6apM0Z
 6qM6WwjFU5TpUnomfMX2O+yx/7b+nLFGgNr4XznprdH+JzO3jNd5dXJa2BgyllC99t1vxsQAAA
 A==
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
X-Proofpoint-ORIG-GUID: ZdhtZQo9kmQjYXSkpGL80wS5CCqoMfiD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX3YIEdsOUQvR8
 w0LEZo5bTaNN5txRpl3l3wwWErA8q5PoEUiJqdzKyd/JGWZM123KVuzhW/TFqTEjqTs4+wHXDsd
 Kec+oowRIAiQB7sKUzoYuRtDUm2jLwbhOEeNGnKLUpvu+y1tgCO+031faJEpt+NEuVEVDNCsQ4c
 IqG3PNsAN59oqJBQlolt8qADV7r9nY7HJzb6r3HBnkYw1EyuJtBxrCIZI2km/rloGOumIgvtnnB
 0FDP7sTBSB774GxgEg5WI9C+xCMy86QsFyMj/hF5GvdNgtjjO9fN/muX8od7letDcqKqc+bCCl+
 xSzUzK/AqLXXFnKUjnDizDoWs7bSg6CDrl1/etvoIIgmhoRKKK9Ih/e57NJoF9jzWLCHCMbsqJS
 by2baEJX3fOkyMjCAGyOwAPfv9QtNhNHdSx5lmDa1AdwzPSH+nOy1Mk+hT/hCselTHoqOtXl/Hx
 c1ucbxMq4pCEErTv0OQ==
X-Proofpoint-GUID: ZdhtZQo9kmQjYXSkpGL80wS5CCqoMfiD
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c05c9 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwwkv+j1Jb6vd
 UnfascO38kXNJnKni7duSqcz/hC8jARO9Iw/74HOB4UBR8XuD8cjgke/U9Fqgvo7nxn6ex8YKPT
 +s9eAq4QuD3XFhWD2X6LASZpJuJAWJg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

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
Changes in v2:
- Patch 2: keep disabling the clocks on the probe error path when
  CONFIG_PM=n, where devm_pm_runtime_set_active_enabled() is a no-op stub
  and runtime PM never releases them (Andi)
- Patch 2: dropped Konrad's Reviewed-by as the hunk changed
- Link to v1: https://lore.kernel.org/r/20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com

---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

