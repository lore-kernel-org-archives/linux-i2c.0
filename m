Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657529;
	b=JSGkibTgRjz71ylol5dHh737hjMQojLGRZJd24Y0e8DS9BS0XfutQ84TGfHp6vwWXfIE
	 2YBiDNYEHNFlAU02ASyWPqCUx/X1HEwHtDuHzyM4RziLK38q3gDcSwaqJxbZzEmpcFCWq
	 aMeX8O3GqFFMeILBycTq40NAnEsnu/TJzZzrxLxc6KvnYJKxNCyfBexMV8rEpG2jjGAv5
	 fQZj/vKBCMU0RS+pXWX1nqA+0O54P9NIopqirHTsd/RvwdHxk2JW+w4Yw2iy8LfS1dTqI
	 n0ozEAGuUutWU4Du1NcMLtn5i+OYNYARcHYtDiYwzYFXe2121VR5BDt2Xr+MgwZ8LcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
	b=lamgJvlu+MOymsf643J8sJNYpex5LWXFImkt77IjLPrHvRFXVErShYFz3Bq7hpnLHJtL
	 Nqqz6/wlKsZXgpabjhKQEMf1asE74ri856PPevcTomMfV+xa4TMBpR0/9cH+p1Isz9yDo
	 FKlATMMKt/9a0ejNA0O36ONV3XirIabFxLvs9a+h4ldbuMSu/k3rumEVaxNXO5UsRQ1FD
	 DvlnPfFBAfSBzc31j+q5JmKmrhl5ESlZ2eYuzBpQZIh4Ddsom1r3nx8nLeEVTF//IBxEY
	 suhbeI7DD3DisVY8/PLgcMVcci+Ri5CBVhobi0gjGeY01Np1QLIMcvkx+vDBhpvnzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNepYZQJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqi2u9YP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3EA606A33F
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3EA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNepYZQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqi2u9YP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUwZl4028431
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Bn5RzuCRG1RUuRnF6MV7FX
	lGSpMgcf7Iwmmk1ShtMS4=; b=dNepYZQJ3r9bfylRDtIdTVBTG6JuUX/AtJNFgs
	iAYBJIplps6D5ckSh9UtWcm01DMzygmc6AAg7hI9/GZS7nnIbYdlRaEyWKnGyeZG
	BC7LmA/a3VS+iMbYe2lKZjUFCezX/1BSA80A62KW7wrGUgyAgiP8r5vIeUK9DR8R
	bU9tOdHjLELcOEcJQMZ0ZrZxnaX4Viqc3Kw/kgG4Ny+SVKU7Ij3YXmwmtLJ1EEDq
	VTaFMX0FfkbZSh3AFH5krfeieKP/aKXL32csRMHBf503jUiSO7Qxr9x6cE9lzsMw
	o74tM+doDGQPLrmoDBwXIic7drWzj91d1wGkP8oY0ceHGYyg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so638476885a.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 07:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657527; x=1797262327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
        b=bqi2u9YP/1SCrANxlbeOvCrRLWOrGiI1Mefa9ZKQpMa4rb7BLCtAkmp9A7RsAQdFfo
         eIO6BTKdsxFiZ48r8wOi7tm68TBNZuchizqjsI7btpkSKFd9B27RxLiMTtknif0Ta8Ta
         pciO1N5+FhrNiaOBHhV+l2JwaOSBNayXumRb4ZN10WAZByWRWDYdmfmYAKSHtfl27/vX
         SBS0ArztIEdurj/f+jfUgjH3V7niJZ2EqKOzhtHahrLbYvoAeAH40gj0T+/6zx/i1bB+
         UyH/XSKZMLG8RrRWbtUD5z0LuFwbkrQt6RA87yh1Ve9I018dQWsz4yAbI4G9tPeSWZYA
         upSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657527; x=1797262327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
        b=rl+eJbQEzLs12KU/mR2848ZRnNsbUc2dfb57HJnBLp43PODsEuyde4s1JTNDMFsokk
         +8UvZINW4eTepajatVXnMYr2UMeXmOdEhCb3Ielp/cj7/ZReIbGnyt8k1PIXxfdZbQVT
         2BKQWIbQ0tKfEu2J+mhUXfz58r3/ZaMHTj38WhBROu2dy05/WKMj1K20q5Rd3Y9Hu0ot
         1sxyXnNWabNHt8OzKuutqRckTqKy6RzPviSb+TISBMgJTn0clnAcjN5QYpaDsHUokAfA
         a1bolaempBpVT54jWBPDdnUIBwBt4qWD6b08WvYLDyTStqMJ46dd16uztzieWk7N9+dS
         5Z6g==
X-Gm-Message-State: APuU4Z/+VAw9eCMDIjt5eG0Rxex+CvyIJ3ADWbgL+BbJ6f3RJSy56ljJ
	ovWkC4ROh3Am/87NSkPhwNdLn+CK0uYfT/9FFXekLo1wbb6vjOj21vVfKD1VflWDk0P7xJgTrWh
	QLCozf9+dFNj1Rt9HsW6ceVgV8TKWv+A5rgVNHG7q1YNy5FF2n9o5Mtp5YzqWMK0=
X-Gm-Gg: AZFdTZfsI5PbdQ6iOiT7cpI6eXWlxkaMMyA9oWoBYzHE0DIaL+etTqHTd2PSsWhb4gg
	qhUr6EKE1FCjnXN5nuZhk8Urs+yMM2Q8iV5MxIHUXbjjJHjClOFdTAU8mGIOnIX9Ug+fM4MJ+hY
	GkntR8Qc7P62EW54/6LmE6pqxERARGmbvO1EACDCetSjPKO59SzPZhMVInbT3m+lGhD95yHv//J
	EPliM9D4KUV9fdy9ArUg7JlGYB5kqgOu+y4YlkdZCyfpOyf9Q6QHEt9O6RGNfKRFS1xY158114n
	QhUpPm8B/J3CdGybX8oR/A3WpT4bHMhgQLl8XqaJKRDYp+glRyqVaAUMJIrCdGqd/fgPZYPjaZV
	QD4I/Q2dGmVVrn7SveHnzVkJpcuwrv/FzQi2cmduH+Jd4db5hmmbGTWL36CBCejkwKY1fAE5W1X
	3iOix+1h//O/o1LdptMzd+LDsRvyoykWIHtY2GI3PG3Lm8Z96Ag6VHiMeJw4YnMVu9KZJGDSuwQ
	jg/unymAU/0DHMqwLJzXsF1Zr6a
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-94a82f34b33mr1560890885a.69.1796657526545;
        Mon, 07 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-94a82f34b33mr1560882985a.69.1796657525851;
        Mon, 07 Dec 2026 07:32:05 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:05 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v7 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Mon, 07 Dec 2026 16:32:02 +0100
Message-Id: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHLRFmsC/3XQy27DIBAF0F+JWJcIhochq/5H1QWPSYNUxwkkq
 FXkfy9xpeJFvUG6ozkXaR6kYE5YyGH3IBlrKmk6tzC87Eg4ufMH0hRbJsBAMwuWhpBoGi/UeCe
 MFMxaCaRtXzIe09fS9Pb+mzNe763w1oenVG5T/l5+q/w5XYo5Y/KvuHLKKMAQOQQvDdjXqZT99
 e4+wzSO+/aQZ1WFFeeic2hcm0EI0F5KJza4WHPduWhcIQ4YODru+AaXnXPWr1Jl4zIGyayKkSn
 Y4GrFBetcNR7BBWP5EXzQG1x3DuvT6cY9Rj0oZYPW7h8+z/MPzZyxP/UBAAA=
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: o3FlxZKz5TdJRVgXOyuv-2nk_ZhEpLnb
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d177 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GQuO4nXGF47daB6XxCwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX8QSTwKWgbc5f
 xGIJTGzP3rkErVk6xCAs/zHqP1p1lXh2z9+UyEGEDw74aZRhattfjsLbrQw1UZN0pahp7wbHKFY
 GJi8qqkMTkCReL75tanbAbsS6qzLgj2zqeih0oKu2bzVI6zPvbU2T+oWtaikKxagA/AeA74fCZr
 dyQd7JNKpKVoK/0DOsyx8F7a71kmOGgh+lPKlV3skP2uA+hLfYuNpVlKfudQhG+F5xjCgxrZ6xE
 uS3M+NcMVZzymOBwXdyKCposdsHVK47+ma+7KJsQGUNEn2HUDE22gUJliEaD7HITAaOu5F6pGGP
 7gTXZvitwQ0rN1uJ03jPWSlWIsjnDiA6sqajdTJdUpT08ybQtDMTH2xjlW/QCUREZRcF5Xz4TeR
 AvN47pjWo/Rx9zsyHFAS58BbBNbtbqQRFVd8R0Od4hNCDKAvMCk9jgVcocjCJIn9gPEXdZjE8Ua
 xxxrEMBqnNA8Iby4yvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzWx8p9bz8T3+
 NM+FlpeuOQhhB035t4PHOCy9aCNpjJwUviq4CNdNQ1UQAoTLGULRWrEG9kJg7thck0i6HZAM+g+
 Srw7C8vaMNMyaeOUHhBzpvStSvdGdZs=
X-Proofpoint-GUID: o3FlxZKz5TdJRVgXOyuv-2nk_ZhEpLnb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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

Unbounded writes, which refill the command queue while the transfer is
still in flight and so lift the queue-depth limit on the write side,
build on this series and will be posted separately.

Reads up to 4 KiB and writes up to the full command queue depth (451
bytes on this part) were exercised on an imx219 behind CCI v1.8
(128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v7:
- Burst read: always wait for RD_DONE before returning, so a delayed
  RD_DONE cannot complete the next transfer early (Konrad on v3, Sashiko)
- Burst read: drop rst_done and the error-exit reset wait added in v5,
  RST_DONE_ACK is core-wide and cannot track a per-master reset; the
  series no longer adds any reset handling of its own (Sashiko)
- Burst read: fix the shared IRQ state handling, sample status/rd_done
  under irq_lock with a barrier before draining the FIFO, clear the
  per-transfer state after the queue validation, and zero CCI_IRQ_CLEAR_0
  before strobing the global clear command (Sashiko)
- Signal each master at most once per interrupt and only after its state
  has been updated, and take irq_lock for the CCI_IRQ_MASK_1 write in
  cci_init() (Sashiko)
- Set the error status in a single assignment instead of overwriting -EIO
  with -ENXIO (Sashiko)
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
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Add burst read support
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 539 ++++++++++++++++++++++++++++++--------
 1 file changed, 427 insertions(+), 112 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

