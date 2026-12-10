Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906027;
	b=pMGQsjNsQMot2zVT3AiNkTYuO+b4bTIX5ZHkUm3fgjJ8vnBHAGNfP+a9o+W75eV01Yk5
	 o6d8aOpQ0yiYl+zf3MnIHcpelo/53/sm6L+g2jfzleFyjdsYB2BPRTnb22oBLJJifZs71
	 7hatjedrGH9XI1Kk5rH3GtfZ3JmpNjcHC+87gujTmXnh8o/iHOo6AQ07ifMWOyjyds16C
	 0vxz6t1kL673XUcjNpJDS91gnrvqh/APSciEglfeVz+RJvu3tr2ipXkH9dJkNQHGunc6a
	 cxd8T2T3W2YthquBr/3Ix5MQVWRNSlXxpIk68gqDbrt5+gRIh5o6V0kQ+0lgJ+MBilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Oa3ZvegDVQ9yegu3p1aU3j+Ht2wsVhMepJZd3E7LHRM=;
	b=fG8PhK7f1pB9hbX+/29gRsS+CBtqP9BJ9dosHX63J0bgMw3lbXX+L87Yd1DS9P4pOXDg
	 s97uGeRti9ASw4c3gSXRHacCwdBBYFya4R2WG2dvl+0deGKksW5ELVi83othNMHz1d67W
	 pLFYB38v/AWvBlCH2CAMG8xjsSo+6lXrqWqhiE+sTCn/vMC+6F9+bHegr9nIDmYlcHEz4
	 yZ2uZ5lqmcTmubNbKMdems6ImA5u7dn1efc+yZu9kqvrz5sANcO4DNeXcEw5ZYo5VVosJ
	 4mhQ/4BVugOFvHmp5d0CIOWyBVmdsnFMIhmhloGyY9eVoKCEnhzmalMzMBfRVQTcZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNLtRGpO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItKzOPg0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2171606A31D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2171606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNLtRGpO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItKzOPg0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIuG2667645
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Oa3ZvegDVQ9yegu3p1aU3j
	+Ht2wsVhMepJZd3E7LHRM=; b=TNLtRGpOJ6ivVAptB6j0nNDv4Ke9rAUot7hd2z
	UptdtSLULFlMk2QT/PyxLOr+nzw38XP6IkEcUYiBKf8khw4PgTSxWRQd9JwdkN4I
	bM1InYqIWcoskHBRxbshKQ8lA48CQHtBnG5oE1j4h24LdwBlnnRvZELLG1lrOm27
	Q3cPwueY0mUU9OxLBz+enHarwhHTmqqqUTA9tBG4P5fXd0+Mfz0aokExYAaUdZPk
	0VDSl9Vau7274fwdDX/SWRgZCtzagiSD6nVztb/r1G2Bks4fcrnXmm/qPAtUAFSw
	jdg8Ii/VlR88t6WX8q5DZcUChBRRYYUZngCVWy5ajcDT9pyg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0ejs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:46 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db196d1845so510540137.3
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906025; x=1797510825; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Oa3ZvegDVQ9yegu3p1aU3j+Ht2wsVhMepJZd3E7LHRM=;
        b=ItKzOPg0GWI7FKNHflaJTWSbsc3l0M/XIdmljHFjPwK9TL3sAYTYHQWlfXWmxq3kW/
         8rDxSrV4EebeZsm5Y7DdcpQ/ytH95db22WntFacoMmZ+KR4TYbrTq1IUNbOvCyYhRUQR
         bJsdG37nyMtIY9j/a4AeJukFdwewkd+BUGd+MwNCcSQDyDuEgS1NnYgavd51hefB8Yfy
         3Hiiq/jUsuRQXrq5K+jBTf0GfEC1WdRB+VFYxgR0zkRQ4rVHje0RTwCocssaoiraGLlG
         TcwnhWvJB2/Df7w27E/wuvBtYtKw7FncxKszpmUtE2UtWWYGKSU9dlAmDyyuNdBO9CTo
         QqXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906025; x=1797510825;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Oa3ZvegDVQ9yegu3p1aU3j+Ht2wsVhMepJZd3E7LHRM=;
        b=zze+3pJy3UIA2r0B8jY8sC6pcJFKvrI6GNT5VY7NByETbNveG2uKoFz192MIDrWU/A
         4Jj7glGHfGVjaqBjpKOzLiKJLfiAvKpCR1L5QiJUh8pHPnt6j/NMNYZJGmhZ7Hn2UJeK
         KV2ZHLMSmRk8DmeVSA/Ww9NBHc7FVc6UxD9YmqUL6itZpF9m+kRXEwcIMqWlmFLivSBi
         U4P31sdF7mWQSMJDy5E0eLSPBpkxrU740Pg/rtuUuh4+bgLQBu3qd9UTillm3k8q9Je2
         YscLFY47cO9hJAvvG56GSey3eYa+C9F2tiP+mFLMbMKwUeko3upvpWCsnCG5YHxzMqVi
         z+ZA==
X-Gm-Message-State: AB4q+uFdx27p511WEas8GZij1GqPiccrD2DgHdwgzhcgAYyZK17ryU7Y
	6Wjnubmsd/VBscaMooH5RrMFT20ZmlLUbZ8wsDT6AGlLRZVUO0i6r37pBW3F146IwpUoFqMaGPv
	3UNBN/ba9vKeUJapgPOARrJvotnU1/Xdwhc6xRdt2rSt7dpJGdEmPYsnbd3maDwo=
X-Gm-Gg: AZFdTZcpiYLy71gXFZJ1I9zNLzY5QskE+wiB79ha3z9Jja9n/uvEh1EYvnGlR3D6/K3
	LDbwqpPHHGUC0oO2ZJr7Qd4nt6AUO2QcSepDspvSoIsuGVraDMIo5iaBPhyIGbC8Gj3bM6de5GK
	eVrLaB+d5b27ddX+oaKUYlsT1qVGV0uPjrmzkLUKsftszYZin3uBX51D+fTMiiLnO9aS8yZ2Hwn
	1mworwwo0mC4J90EwP0/W+ARpTy44HiegNzOabDoF8uWWSkI3S1jTI/1XmAxzA+UefeZD8oboGN
	Ynk85iVm/+1UkYz/LeunTFp2w0YUPANqJ3IMeC7Km5ECtn+2IddYMc/eSMnEAZ/Z4FUWmQXEQJ5
	o1YzzfpHKT1PQUF9F63rBfUssuOFPuzdszcY1wVJzAYw18TmcwAjaXZuPQnRu0QaWOeS86sHEPL
	z/YyBhLr8rMlkoZx+sg7c89zQHe/6ChsPTGFPYM5x9+MmaVf25tLqujAWdRDoSgopD5rtdCnCgH
	LXwynS+7WxXXfLMMQnGmywrstuD
X-Received: by 2002:a05:6102:5486:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db4900ee62mr3422501137.36.1796906024874;
        Thu, 10 Dec 2026 04:33:44 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db4900ee62mr3422484137.36.1796906024338;
        Thu, 10 Dec 2026 04:33:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v9 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Thu, 10 Dec 2026 13:33:40 +0100
Message-Id: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACScGmsC/3XQzWrEIBAH8FdZPNdFx/FrT32P0oNR0xWazW7cD
 S1L3r0mheqhARFm8PeXmSfJcUoxk9PhSaY4p5zGSynsy4H4s7t8RJpCqQkwUMyCpd4nmoYrNZ0
 TBgWzFoGU19cp9ulrS3p7/62neHuUwHttnlO+j9P39tvM1+4WzBnDv+CZU0YBdODgOzRgX8ecj
 7eH+/TjMBzLRdaoGRrOReVQuDJaCFAdohM7XLRcVS4KlzHq6Hl03PEdjpVzVrcyY+EYPDIrQ2A
 SdrhsuGCVy8IDOG8s76HzaoeryqFdnSq8i0FpKa1Xyu1w3XJduS5cO+hBy3JMv8NNy5vZzTp7b
 1Bqh1GF/za/LMsP2YBwLXMCAAA=
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXw381bE7mjZYE
 NNq/gwx9DItU/MpH/nABWBx4x88tegf3XfMLusTAQheFDzsi+KD9qpfGPOWnPSo/cO96I6LLbqG
 iNaLTtJca0L9fF8XuE1yvw0JhZqiPeFB8+Gi94fAmWQrYLG7VKqJgCkyyjq180BqZgMUKM8Tw7y
 9V9pB4kOHG8v9BO0K1ZW9DMBt9peDJvC2dq1KZoMPlOPjsGhY9Grap/ZhMqVF3GElUTVWEpSuXE
 TMGSQbCiWdBoM6a880661M5CcrKPPYqQFcsYIAILQ4XS+xFSaVY9YVcaPejdHiTYKOsgEXWs9l4
 zPY+zgmS6NKwixiKvrIqK3X/VQLWlhV7hPyrIRt+hchANJcTo2mR5j7YTSeuBCYAG7SqFj06apu
 WMpGNdWzUXAr5OBQHjIaHuKSH0JphxAc1NfXA4P7huzFEgd6Ugl5dsxfvqAr+E8tl/bc7ifK0gv
 alsnadEFignGGM9/5NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXxJWby2rWaFGm
 b+bYE0Sgz4CZJUZdv1ESEQwNBqN1PPt7GP/ASoCxA8/Qwuhh8zeQdaj40gD8wluv1mDyNGxWXKz
 M+r/g6llWBQLL7ohj20V8HUOaabNx4Q=
X-Proofpoint-ORIG-GUID: pFaEQAjnRiYFCdRCgbeJ_8gLkNpcEeFp
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a9c2a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HxIa07aWBeFBWw3B_pcA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: pFaEQAjnRiYFCdRCgbeJ_8gLkNpcEeFp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

Also add overflow and underflow IRQ reporting, as queue/fifo limits are
now derived from the hardware capabilities and exercised more
aggressively.

Transfers of an arbitrary size, which keep the hardware busy while the
driver drains the read FIFO or refills the command queue mid-transfer
and so lift the FIFO and queue-depth limits altogether, build on this
series and will be posted separately.

Reads up to the FIFO depth (255 bytes) and writes up to the full command
queue depth (451 bytes on this part) were exercised on an imx219 behind
CCI v1.8 (128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v9:
- Drop the burst-read patch from this series. It will be posted
  separately, together with the unbounded-write support, as both lift a
  hardware limit by servicing the transfer while it is in flight and
  share the same interrupt plumbing
- Add the missing Fixes: tag to patch 1, the window it closes was opened
  by f0285c286bca ("i2c: qcom-cci: Remove overcautious disable_irq()
  calls")
- Link to v8: https://lore.kernel.org/r/20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com

Changes in v8:
- New patch: release the interrupt in the probe error unwind, before the
  clocks are disabled, so cci_isr() cannot touch unclocked registers
  (Sashiko)
- Build the write command in a byte buffer rather than in host-endian
  words, iowrite32_rep() does not swap, so the command header has to sit
  in the first byte (Sashiko)
- Read limits: drop the unsubstantiated two-reserved-bytes rule, the
  payload is only prefixed by the slave ID echo. Allow 255 bytes on the
  revisions whose 64-word read FIFO is documented and leave the older
  ones at their current limit (Sashiko)
- Burst read: on error, wait for the halt/reset sequence to complete
  before returning. RST_DONE_ACK is reported as a read-done event for
  the masters in error only, so it ends their transfer without
  disturbing a healthy one (Sashiko, Konrad on v3)
- Burst read: mask the threshold interrupt before clearing it, so no new
  event can be latched after the clear (Sashiko)
- Fix the commit messages that described changes not present in the
  patches (Sashiko)
- Link to v7: https://lore.kernel.org/r/20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com

Changes in v7:
- Burst read: always wait for RD_DONE before returning, so a delayed
  RD_DONE cannot complete the next transfer early (Konrad on v3, Sashiko)
- Burst read: drop the per-master rst_done flag added in v5,
  RST_DONE_ACK is core-wide and cannot track a per-master reset
  (Sashiko)
- Burst read: fix the shared IRQ state handling, sample status/rd_done
  under irq_lock with a barrier before draining the FIFO, clear the
  per-transfer state after the queue validation, and zero CCI_IRQ_CLEAR_0
  before strobing the global clear command (Sashiko)
- Signal each master at most once per interrupt and only after its state
  has been updated, and take irq_lock for the CCI_IRQ_MASK_1 write in
  cci_init() (Sashiko)
- Link to v6: https://lore.kernel.org/r/20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com

Changes in v6:
- Rebase onto i2c/i2c-next, the patches themselves are unchanged. v5 was
  generated on top of two local runtime PM fixes that were not posted,
  so its base-commit could not be resolved and 3/7 did not apply (Konrad)
- Link to v5: https://lore.kernel.org/r/20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com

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
      i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 311 ++++++++++++++++++++++++++------------
 1 file changed, 213 insertions(+), 98 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

