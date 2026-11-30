Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035032;
	b=ETkp7mUpfp4KP7sQLmFBdaFtOo8q51URyYW80rc+CgxL1ZJ8vq4qKr9Lc6skP+ZA6TfH
	 LpNOkQ49Qk/k7P+UFDk4X2P45AD2Yi0orRwcuW5CIFfMfJ4caJeq6KUQj8pQ4cZ8ygjK4
	 no9LgRCCoxpXwobXxYHFhBaFMmqQRPxb2Z97q1zFjuNWr/bGuMZpzwEpB8t/m49OnJuNw
	 0QDd3rCO7MQyQbyUB9c+6XZLog+8rI5lV+wRJ+QS4x5vI7867LBp+/QM7DxE+ON1BHiKP
	 WERfDP0Ekl61XPBGYT8A78SQ1xQ0sG/EUwbPXjFF9mwpKuISNRk44Vnz0igpXGEOOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwQqlvGFTcwdYx8qpqztpPmc8xfOMzWHPn20xqJOYqQ=;
	b=zOSIidrQaIkoRiXyuLHxasrCM1ZErUnS0mLJaMI/rPrnzmh/9Je9WMOvx8JanVJQcdoS
	 G2WscJmV0YhMZb5RVhNIHuKfZh/lHtH568XfZ7Qk1jMPLZSdWXE3Iq92yGvIImHxbdJ0O
	 i77hy3+tskPohAQU/6OlSNeEjUjNsmXlDWnkfkgOVCLw3p98SAjZCYQvuPsdFL5rrBZL0
	 +wjFjyfPFbm5vDk6SjyfdjLJEk5+8z2DvZKSvv2Xznw9xryxtZmzme5jkyCnyxp34Sm06
	 /ydTohaJiV+x9OK1UwtJ1HqpUm6SuTZ9HJ5fVoOroneLPh4MUAn1Z6o3O+nKRxUk5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VexWz45F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxdwEFE6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66132606A320
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66132606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VexWz45F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxdwEFE6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrXP576004
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cwQqlvGFTcwdYx8qpqztpP
	mc8xfOMzWHPn20xqJOYqQ=; b=VexWz45FlxO8BC/62nODWfMUHTG+3jxZgqgjzJ
	jK0EqqOA1mZHyWFY58W6Qfqct3Tx++RI2ANFpAz4He9o4aYaQXL0DqhEvuVrHEJ2
	G890zerL9Tr6l99TeXYk0g8l4Izz95LIH7MqUpONQjZn8l8RKEGSo4KDc1Duyh+p
	HkL6qiBrabZiokH3o+/Lv5VMk/xqcG9dWXVqsUZVJ4FT2bZbuFCf/Hbsx/yrXq0i
	v6qTsFnENdyWqJzaebedOhLj9LjASYORfXROFTVUJTh/Uup9FxgujVdX41EIqQTa
	Qv6gW7nQUyVjmaPnf5vnk9iqojZzFPkxRwDyHwPMCWucL/aQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgt7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so2498884185a.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035031; x=1796639831; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cwQqlvGFTcwdYx8qpqztpPmc8xfOMzWHPn20xqJOYqQ=;
        b=hxdwEFE67WgtD56ti/q/T+aMdEYlRasGhbek8QXuttp9w7EfjcEl+ZB5oQ7y+o9HVJ
         8ELdqudjqZN5C2dae4yqDZuOx8YvSTvWjl3lBc1iNtrcsep3zlvwzkMJ+IR6/+cDeXRo
         kEpKODIuWThMnhbhfMWt289WE0w6VxoMoyyKI4orFVctIEr3Vnfd8kNIK+yPs7qNcVEf
         7XutzBuLIcKxj4nVL7sVYq02BEvNVtAHkGzhV32QE5VyxdhrPUdHZS4c6nxfGi+guKHv
         kpyqyUmWQN/S/+2NO/QY/x/CmbuHh4Bj8TzxAPluE0KO5LvHSVYWPY88nZdxMLFfB6gZ
         JFUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035031; x=1796639831;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cwQqlvGFTcwdYx8qpqztpPmc8xfOMzWHPn20xqJOYqQ=;
        b=xBh7qe75fHwdTcYnPltUdjlfnnKgnGcBTuPU4g40e2AeU/kX3p0ciPPSAnhSJgqomR
         40mCoO2J/ZkuvzznKsCO6mbSGUVagoqymM2eHylPrqP5azzTyuH7ywgwQHJpZWumvjQg
         6MAcU8FZyGPlD6ShYCmyRvy9IBQbDPU4aMfIyB80aglPayD20CvdO4f7MphC6ct/L1Zx
         Hyr1epGO/NOojCO5SeSxewJGuEp+Z8gDJfYH8oN15gAhnnXBllNzPO3G2jqeZKvPWqmb
         hZTmLVj4leGmPqzXxWXbXBtcIpWJuUYRJtJkdVLYHcb2tvXpDov5tC5Bd6uGiGu7syC2
         xBFQ==
X-Gm-Message-State: APuU4Z9/JShhei9gDvcwqiA1ivSh80+5cyXpsM3KVkanDnxHbb0M3Bd/
	oV0xs+8Lm+38H7WNpx44lZzv++Tb22Gkv4ZFiWlTkebh+xw49a9WamKC1BkJe9zQkakcbRiYz7d
	Zqyipx3/kZJUimU7orKeG4FjtogD4ORdYvokfV7Y5ORphXrRkidd1yn0/KTK7C64=
X-Gm-Gg: AZFdTZftThS3shoQSshoBuaZReWsu2g+FVt0JVf2XIMrsj+zmSa1bSOd19C/pbVyB6p
	89V1bommw29e1P9TAgUhMBerL5DxJ15ZHU1z4tgaLqyi01rcj0KuITg24VMJh+S16LYmtWuSYjD
	zfGByQVTd5pV9fG0tQEr632g3JmKrqPJsGjM1Di+ihELaHMAA1IBq5lJXW4psEcGZnBO/sr4SJ6
	AojiXVqeYTMwhrqOH1RMG3djeThhiDJk8EwOSzQZDSEf26t+9bo2OM48vFWJBPgolCs3VZrSTS8
	LjPCrCE3UugTbcrtPIewAe/SmhQzAiTdztX3QDE7K/LAw666WEXWXly6qsfV/REvG3x7aN2/7Cw
	o31jOSlG/yiqwaEaGcCtKQPWj40fRUAYOf603gvX3fjPIiJ5pCHTrH3JyVtCD1OzAIDplgHC6E+
	1j1in5EkiKDQBJ63Wd/DdPGox85L+waknPKuTarpPPWpNR/8T+KLP/F7jPPJ9cJQ+JomTx/os1m
	O7y8EsJ/jPn/UNOOSfu8PjxRP2D
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id af79cd13be357-949bab3d2f2mr6075477485a.69.1796035030457;
        Mon, 30 Nov 2026 02:37:10 -0800 (PST)
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id af79cd13be357-949bab3d2f2mr6075473685a.69.1796035029818;
        Mon, 30 Nov 2026 02:37:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Mon, 30 Nov 2026 11:36:56 +0100
Message-Id: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMlRDWsC/3XQz24CIRAG8FcxnMUMw+wfeup7ND2wMFUS11VQo
 jH77sVtUjzoZZJvwu+bhLtIHAMn8bG6i8g5pDAdSmjWK+F29rBlGXzJAgFbMGikc0GG8Sj7weq
 eNBhDKMrrY+SfcF2avr7/cuTTpRSe63IX0nmKt+VaVo/tUqwA6L84KwkSsfMK3UA9ms8ppc3pY
 vduGsdNGeJRlfGJK105Ft72ndbYDkRWv+H6mbeV68Ib5o6dYqusesOpcgX1VzIVTt4RmMZ7aPA
 Fn+f5F3IIqSt3AQAA
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX8KHiigsocJL2
 fJ78LwrOp337YdtomjgKfT75Lf7nxT0gzzghNyPDx8M0M2dWOIy4dUjSnPZkqRGLNP3aakAGk4t
 H90dAeC8KRUYCALfGo6Jjk1hFkg5d4c9l42uvYvwzAEQcvcgmXDbS37DH+Sls9IOnb/m0wFgTzx
 HgfJKKP/SHg5Dyu6RpgCyyqHQNXNmpqRFnQWOXE9a/vk5wgqxKQWDEgCoAiuGJZwSb8Ov1YofCz
 kh1W56iGmOayv8LDlF8fCIJhURyc3tn14agoSsjUKy7xmAqWKCeYiCBsTuqNPiwqc4J5p6hv1xz
 H2C0gohRX1t9QaYhzft+s6+vTh9hyw3ItDPpIKseBYLCT7QDXUtWQGtcDdtUkA5g6hww7JqQEha
 T3avtkKJhpi5tQFQoRruR1EZDf7uoZe8mfHauV9M9lIiwD4G7Obrv+KUrSgJyl9FxDx4q11SyvX
 jpR3zKzqGQVDQnxrqHA==
X-Proofpoint-ORIG-GUID: oakRuVK4chUGPFjAxZ8_TChGkV5d9aRQ
X-Proofpoint-GUID: oakRuVK4chUGPFjAxZ8_TChGkV5d9aRQ
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d51d7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GJYhxYVrF0PQDnaCLTQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1MO0/FLrWZdu
 gka5HFhigNsOnZJZWLIQqSpJBOIxLVz5AaOllf7mstW1EnHZgUiIMBLBL0XkxDWTJwNtDcOXmF6
 6OquR5Dy8Cw3LvzV6OxGppLHdxnHro4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042

Improves the Qualcomm CCI I2C driver read/write in different ways:

- Capabilities (queue sizes, max transfer lengths, supported I2C mode)
  are currently hardcoded per DT compatible string in a handful of
  cci_data instances. Replace the static per-compatible structs with a
  single version-sorted capability catalog resolved at runtime from
  CCI_HW_VERSION.

- The driver only supported single-command writes, capped at 11 bytes
  regardless of how much space the command queue actually has. Factor
  out the write-command queueing into a reusable helper and then add
  burst-write support, chunking longer writes across the whole queue
  instead of a single command's payload.

- The FIFO read path hardcoded a fixed 12-byte limit unrelated to the
  actual per-revision FIFO size, with a special-cased drain loop.
  Simplify the FIFO read/drain loop and derive the read-side limits
  from each revision's FIFO size.

- Add burst-read support using threshold interrupts, allowing reads of
  arbitrary size by draining the FIFO incrementally during the transfer.

Also add overflow and underflow IRQ reporting, as queue/fifo limits are
now derived from the hardware capabilities and exercised more
aggressively.

The first two patches are independent fixes for pre-existing runtime PM
problems in probe and remove, found while reviewing this series.

Unbounded writes, which refill the command queue while the transfer is
still in flight and so lift the queue-depth limit on the write side,
build on this series and will be posted separately.

Reads up to 4 KiB and writes up to the full command queue depth (451
bytes on this part) were exercised on an imx219 behind CCI v1.8
(128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v5:
- Detect the hardware capabilities before requesting the interrupt,
  cci_isr() dereferences cci->data and can run as soon as the handler is
  registered (Sashiko)
- Burst write: give a transfer its own 500 ms timeout, the fixed 100 ms
  budget is shorter than the ~337 ms of wire time a maximum-size burst
  needs at 100 kHz (Sashiko)
- Burst read: strobe CCI_IRQ_GLOBAL_CLEAR_CMD after staging the clear of
  a stale threshold event, the clear never took effect without it
  (Sashiko)
- Burst read: extend the spinlock to the whole interrupt acknowledge
  sequence, which both masters share, and mask the one-shot threshold
  from the handler itself rather than from a second clear and strobe
  (Sashiko)
- Burst read: ignore the status bits that latched while masked (Sashiko)
- Burst read: latch the fifo depth on the first init only, re-deriving
  the threshold from the register on every runtime resume kept halving
  it (Sashiko)
- Burst read: do not wait when the fifo already holds words, a threshold
  crossed while the previous round was draining is discarded by the
  re-arm and would otherwise stall until the fifo fills up (Sashiko)
- Burst read: wait for an in-flight reset on the error exit, so a
  pending RST_DONE_ACK cannot complete the following transfer (Sashiko)
- Burst read: bound the drain loop by the remaining word count as well
  (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261109-cci-imp-v4-0-4dc4095dd052@oss.qualcomm.com

Changes in v4:
- Reject an oversized write with -EINVAL instead of -EOPNOTSUPP (Konrad)
- Burst read: terminate the drain loop on RD_DONE instead of on the
  expected byte count, so the transfer is never left in flight when the
  last bytes arrive on a threshold interrupt (Konrad)
- Burst read: restore the short-read sanity check that was dropped,
  now comparing bytes read against bytes expected so it covers the
  threshold and the legacy path alike (Konrad)
- Burst read: disable the RD_THRESHOLD interrupt on the error exits as
  well, not only on completion (Konrad)
- Burst read: bound the fifo drain loop by the expected word count, so
  a bogus hardware fifo level cannot turn it into an unbounded loop
- Link to v3: https://lore.kernel.org/r/20261016-cci-imp-v3-0-5ee7ec1ea1a1@oss.qualcomm.com

Changes in v3:
- Reject a write longer than the advertised limit with an error rather
  than ignoring it. (Bryan)
- Build the command words with FIELD_PREP() instead of open-coded
  shifts, which also documents the per-opcode field widths (Konrad)
- Actually program CCI_IRQ_MASK_1, the RD_PAUSE bits were being ORed
  into the value written to CCI_IRQ_MASK_0 and so never took effect
- Clear the per-transfer status on entry and stop reinitialising the
  completion in the read drain loop, as RD_DONE can fire while the
  fifo is being drained
- Link to v2: https://lore.kernel.org/r/20261013-cci-imp-v2-0-6873326b44a3@oss.qualcomm.com

Changes in v2:
- Split the HALT_ACK reset fix out into its own patch (Andi)
- Fix a typo in the "Detect capabilities from CCI_HW_VERSION" commit
  message (Andi)
- Use GENMASK()/FIELD_GET() to decode the CCI_HW_VERSION fields (Konrad)
- Derive the number of masters from the DT i2c-bus subnodes instead of
  encoding it per compatible string (Konrad)
- Add burst read support via RD_THRESHOLD/RD_PAUSE IRQs
- Link to v1: https://lore.kernel.org/r/20261004-cci-imp-v1-0-227d12cb4829@oss.qualcomm.com

---
Loic Poulain (7):
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Add burst read support
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 526 +++++++++++++++++++++++++++++---------
 1 file changed, 410 insertions(+), 116 deletions(-)
---
base-commit: ffe586343a3a012b3b4f3306e6f6de30f5bc5467
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

