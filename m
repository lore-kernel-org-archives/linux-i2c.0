Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588675;
	b=LEDX2vI34xcTNQcwEXaRREtshTC9xRLLU0Jhqvf7ZjoovfpHSrsDOAwewDnkVZ9H7vHv
	 +OYHg89oMClZ8WhteYzXjks+BMAG9It1nDxDoPTp2zAEkSoXL/S054Xd9vv+sarAxalhT
	 VE7nucsftN4T3++F1i9706DcrYKr3AMjO372g0T+V8l4HuAHHFeE0d7dihRPq4H/DfRaD
	 EkNX1tpgxRzMpqf59jx81m2q0xLwK6elAgDbxmEtYyg0gc/kjzOkzzXbKR/9uKqCITtvN
	 xidSsKstvoekcRXwB+BbbxRqdsw9Ltndu8siH88MLf5VfbTn4KcDwPuh+s3fVFQU/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JLe8GciOhRU4g8DjcqaFH2CTdRFFmOGqbn5EMY/hJ0w=;
	b=SGHODV9mU19ywDvIf5kn5rl93Azk/PhTHZDIz5oD5ONtFrqVXrUwri6JuXxYG/WEhDkX
	 qKDUqZOLqNEBglztbBShTypcGQmFiktPFa2FOyJs6d1V4hp99p9CCazazjuw2O6mlzVdR
	 O01v6eG0b5B2Yx0QY2s8FskC4q2MGxkdDMzIXyKLJ5VPjFivaLOhM26kYR959hiKeqCER
	 bb2xPW5rryfl2/roWyq0AftAnn8I02NTmucUDJVmJmXfZ7pJ5rd7RwoOTYehDccaS+n5I
	 a7KH0CkfAU3UApwzQ/xXkvOaUzTFun7WP13igkcpT7ltEpbfCJR8PJ/9qaGYJWu+X8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCOWtQJ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iONj7Gze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C871606A686
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C871606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCOWtQJ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iONj7Gze
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q75d479544
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JLe8GciOhRU4g8DjcqaFH2
	CTdRFFmOGqbn5EMY/hJ0w=; b=bCOWtQJ18eorvK+WZzdU8rW8Zhrhgo5FvBM76L
	xJf5Ci2gIlxYshBty8M/iGlphTnjm7bkg2t3UxkkXi+dpFcqFvQmo9BQY5UfAVwo
	LDO5KxGmpxNzZLkk4/YtFNGI+J6m8KHLJZ4Hin6Re01/ks5th4etqMwVZ3J8fvqd
	rWqRv11OH+eXA0T10zK5veIKEhWGzN4/DZmbCjO7AHYIyofm5XQAHpXsW/3w+Sqh
	ayhd7n3gSlB75vmctsj8lyWeHnDlgtYbbC/oywaoUz/GjsPvPiYI6H4Ep1vS4N42
	FJXVb+RbHKIyEsxpsNuv74vvX70JsZajRkQQk1HMdG7kbwvg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so365567885a.0
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588667; x=1798193467; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JLe8GciOhRU4g8DjcqaFH2CTdRFFmOGqbn5EMY/hJ0w=;
        b=iONj7GzeCHuqw8yDAUc0/jdd457BaTa0ofjuXDaVB01aZNWovLF51yguBmg3JALOVI
         wM6+9WciICGgI13JQ+mCLpTaSm6sgMk6LYfaLhhmLtRLg+i99Ulq5enpzLzcrWMOY40s
         0Ngv2j4EzjasOG9gOWkPLMKYCgFK65bdqAbVGTmgL8lrPqEVwgSEYGb3HvcaycVjS+Zc
         /1xJGvRvU3UfbSwUB0qjYx/2tVn0idYND1U827MiXr0G6Ffx76hfagFGTmS28kIiYHXK
         b58ynN/k34xcNXMlV9f41LknhKn4tjHBizZ6ekX36w1vFs3v5gHlVqlifdfarhuTPe2m
         YTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588667; x=1798193467;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JLe8GciOhRU4g8DjcqaFH2CTdRFFmOGqbn5EMY/hJ0w=;
        b=dVU/vzHS2MaAYEMpSxpweypWwy5QL5PX7VZ2ghdWZ0oKL8QKsJlcLwDI+NTqm5loFa
         G7J5yqHOen0t2fLFPdfJ+cIP9EwfiullDsCp/+MZgn2ETT5F6pJPJqXvHQOFk3EvkcTe
         Ir0U+C0a8go0nt4QGQXyY689/XFvWlsQ4UUGVX1MCcCJBjguQLN2WlZQ4Bm+3DYVIzAD
         IlP33ef1/LO2bMwSjYUSKT57KCaJ/DImj5wR6nbgXvpGUK0A89yUTRe8OgwcmtllhGyi
         6AvB4Z/ze17qn/7WY7lrmEKOSk2CzU40IvKnTRlgY0J1BjFXNjk9DS3sMx+By1/VfC0C
         05+Q==
X-Gm-Message-State: AB4q+uEcUDQXGua6/EVN7Ued0plz6ydubWCcpIDAVg7FwFpEc3BguWqn
	vdWtJC/Oo9otZX3SpwHQgEYEsuR78Q7B6uiOfG1NlKSL/28Rh2SBaTAX5qsoU42sZnc52gl0bko
	qtoEbO90Bi64azamtWtiI+R5nheHKJQL+u0aFvcSpxau2r1DZ8E778xwv5MalnoI=
X-Gm-Gg: AZFdTZcYfcYPQaJX8XPX+jFD24F7InrTxuks1tPfFXklcV/E+UIdmyKWaK9hNobABKv
	nsGNYW/Qa6hlF8Rs5GckM1nP4IGf5XvnqzqT8meNCqlMzXDuOq7otT6FXqKGiPI2esEdOLSzS67
	qVjyS40z3ykVfu136UJ3TlieWZyLWpi5LIiNRYYIbR82ON0VEMrKpsrJHpj2Xied90YLtjR6ed2
	1GzHaFFua9gAZR/FmgENQw0x8Xk4OhgjltUNXRhOsagDEHWyZFuxbRMwPTUV+9Qg7WwZacHmSU0
	Oj4vSYr3vaCJGtVOqTENH6Zzo/yI9DN2L34EEr+32HtE8pizwVRAqZnbt0mQ4urX6T/g8Iqplxh
	QWJ/mKDoaSX2Vl3HukvGz/5yRWM9/Gg9AvUdIBVkqW8Q3jm5RrFvsLfw5SPiKbAOoT+eNmzCjp4
	LUZqEmsZQrJD/iMsJPTm5AsC2eSoXN1LzI2FwaG9BN20mZO1nGYSCxkNGb3bh6IiwiPy2jkaQLh
	iIs5OJKl8tkN1yU2SZF6HTKCdX16ix3t7kia0g=
X-Received: by 2002:a05:620a:40c6:b0:949:648c:a5f2 with SMTP id af79cd13be357-94f1326d63cmr936837585a.74.1797588667107;
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:949:648c:a5f2 with SMTP id af79cd13be357-94f1326d63cmr936831985a.74.1797588666484;
        Fri, 18 Dec 2026 02:11:06 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:05 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v10 0/9] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Fri, 18 Dec 2026 11:11:03 +0100
Message-Id: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALcGJWsC/3XRzWoDIRAH8FcJnrtBx/Erp75H6cHV2UZosslus
 rSEffe6KVQPFURw8PeXGR9spinRzA67B5toSXMaz/kg+MuOhaM/f1CXYi4w4KC5A9eFkLp0unS
 299Ki5M4hsHz7MtGQvp5Rb++/54mu95x4K8Vjmm/j9P18bhFb9RksOMe/4EV0vAMwUUDo0YJ7H
 ed5f737zzCeTvu8sS1qgYoLWThkrq2REnSP6GWDy5rrwmXmishQEOSFFw2OhQteprJg5hgDcqd
 i5AoaXFVc8sJV5hF8sE4M0Afd4LpwqEenM+8paqOUC1r7Bjc1N4WbzI2HAYzKyw4Nbmte9W633
 geLyngkHVuTdxUXVe9u+/dgjY6oqKf//n1d1x+NqlzqswIAAA==
X-Change-ID: 20260929-cci-imp-8ba384309942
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
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX70CoBcPeBWgh
 OpvfLsZ+riTAYkX19rduHklSAmYZe0VaONRMbuhRBpYam4M6MreG0TqOppID7bX9LvvseZg1o1g
 HDIwh2H0lWldIn8VgJs90rKuJtbxlC6vr8e4ZFkF4uOoB57nxMyN3dkjiOCexPyQ6MHaUj4V0YH
 wbqMt2OV4mst+titwDRKeQstdUDCn1Cb2gN7/+2Sa1ZT8Yy344vF4jrb9wbRX9jCik/uV3QRXjI
 gwBevXE1+kWcRG0bKZhXFSz/zchej9FiNGu81OsfCVYftM9OLxTtQeQkp/khe+nD3D4k08raX3d
 6j+VVSppUrvTByFQMpsh+K47ddWk4+YE1yB1FTmAXkk6wHELI29EUg7wn1s8cpH745KYLiawpG3
 4n02I3pdBLHzsWazYdQf+5D7p83pz89ZMRnOVDo95nB5PYT43Cye6r5k/qwOXzbx7a/x+HMlcCw
 YQXUmt4G0HGO1boRuEA==
X-Proofpoint-ORIG-GUID: KbiMZeY24uvqZXOkhXoxBb17-Gk1mBet
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506bb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FiwxjDh2OL2X7fgUKNkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+DG5K4lAInYD
 qr1ht1O+lwZJiTphtsO0J9xF/xAgUKlUNjatLObottZDZcEsGni2g9CcECSGB5uJw3n4M08G3EA
 RfDdsgqZfAJwgvdRIZRUHWt8Ew8BOWk=
X-Proofpoint-GUID: KbiMZeY24uvqZXOkhXoxBb17-Gk1mBet
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

The first three patches are fixes, previously posted on their own, they
are folded in here because they touch the same probe error path and
cci_remove() as the rest of the series, and sending them separately only
produced conflicts:

- cci_remove() halts the controller after __device_release_driver() has
  already dropped its runtime PM reference, so the halt can be issued
  unclocked.

- The probe error unwind disables the clocks while cci_isr() is still
  registered, and then disables them a second time from the runtime PM
  devres cleanup.

The rest improves the driver read/write in different ways:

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
Changes in v10:
- Fold in the two fixes from the standalone "i2c: qcom-cci: Two runtime
  PM fixes" series as patches 1 and 3, and reorder them around the
  interrupt-release fix (now patch 2) so the probe error path is built up
  once instead of conflicting (Vladimir)
- Patch 1: spell out in the commit message that an unclocked halt raises
  a NoC error and hangs the platform until the watchdog fires, rather
  than merely timing out (Vijay)
- Patch 3: key the clock teardown off pm_runtime_enabled() instead of
  IS_ENABLED(CONFIG_PM). The IS_ENABLED() form had to return early from a
  specific label to stay correct, which skipped the interrupt release
  from patch 2 and leaked the clocks on the pre-pm_runtime_enable() error
  paths
- Link to v9: https://lore.kernel.org/r/20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com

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
Loic Poulain (9):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 328 ++++++++++++++++++++++++++------------
 1 file changed, 227 insertions(+), 101 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

