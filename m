Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379594;
	b=B84lb26Rit4X9T3+2vL2mBngjyeXV7ME684RA7Ie05uExMU4Ev8gjxs5We8ax87s0FYl
	 rzsqZ8vjsmuFHGXS1ZIZyplf2lpuWNWA9EJCE11/eMhQoJB8bwKfBccJ5pEl9PSxUruXo
	 0wvK1pY127t9BKaQg09jFfyyUhozMyoyuuI28ljj/YM33HoNghmOIxXDNWOS6hZYkEg7E
	 AO30vF/NTVNJPoj0uOMFU63m89f1iTcYDWQbpp+UsHzftD+fEiDPB2j+HndPcbZh5yqzh
	 8c/bxuoFg6/9tOpqvwjp0U86k0ZuHWwhq1EVnHpYwJVFocn8rcPq4ScTm/n3ZS9RQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AqdWZi9seoXCAZRpp9ZTnbdiahapKfr4zvo5Ek05/60=;
	b=sRLsFAZCSA1vb82foi+W+og3DUtq2lTTKv3GhN/IsUjugMLskyHT8A9aBWCfZrNqxmpR
	 SYlne0G1GqmCuCYBosR/+U0rpkKE320WGqRMfn77zs23O85Q7/yaPqzPf+PaFkGbA1x5h
	 aCsBJotW+TavwapiYJkxoDFAQzeaAxDYEtr6h+hrznBW+gmPjvlMk2Kr1aDQVNW05HhM6
	 Mk5iiOMZhjOoBiPYaFFKjTOPEDXRTtQ9Ub0/eqzzUF9QPo4c49xThNqkk7SckG5EFCOK8
	 mV5sS3uwAg7HjJqf9N+CrbQwNKGaK9CdnfjxQTw0taGhO/pVBX9uM1xRqJPo7/BsxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3jzrXyY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKMf+Cmp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6CC606A699
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6CC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3jzrXyY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKMf+Cmp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KGJO1547021
	for <linux-i2c@vger.kernel.org>; Fri, 4 Dec 2026 10:19:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AqdWZi9seoXCAZRpp9ZTnbdiahapKfr4zvo5Ek05/60=; b=B3jzrXyYYtkEFN3Z
	aWW80DAOfTAZIj6wfKXMuhCPHUspjbwOz93iIRJFoflwBkuUSBZROXzlo6fVJR9W
	MJC+4hH00Kx71s6yUF8ALIpJF8d2KTWKd0BL026Se7Ig37WnhYXzh36H4kjP7Ujc
	PiGN4oKdHwMH2FvNX9rts56d/SFReX3D8N+NerzbS5DOiwvEyXXx6Ech9ZNg6F7l
	Oe0XF10tN+FgdA4mOLcIJ5op3ALjBINFF3u5ZjPJj9ybHMA+ioygA5DUVGG7epOq
	EJVY+Qpi1tBbXNWmAgdaO5qeixIMNATxQ7kTm8HlVyOr7S7bVUYc1M3sof+nYHXk
	L568TA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngwc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:19:53 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961511b61so111811685a.3
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 02:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379593; x=1796984393; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqdWZi9seoXCAZRpp9ZTnbdiahapKfr4zvo5Ek05/60=;
        b=LKMf+Cmpv788r8p3WX/vxyQALTFCVVsrssMT6NkhFgsoDnBrt9F4E30eDF4skORsqk
         hM2UGL7nd/CXFM+JyfjEdByo+ZTvV4LWQPp3M3VgVsVzyfGfxXZgeUyM0psY+DmBiJkL
         JnDH+64P9RXvYRC56qTEhaxgZzfLijYTAZGjE6dGnF6/GoGb5cYq9tdYnosIdndg9PCv
         FRHv7mfwKL8G2EO7/goTtEUvelOFE+4qKlYnQvGTE1z1YMe6hbdSUt31c/sZ9WLw+QvP
         s1C34KhmbR5OwBD7g182SPfURLR0W5VFuY/TPpUlcRro6amWREDKxabAWuxY6JRDmb5N
         /KGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379593; x=1796984393;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqdWZi9seoXCAZRpp9ZTnbdiahapKfr4zvo5Ek05/60=;
        b=b4TibljDpdRglM+DyjRJ3yM5PIbT4AWYb0dB7Ng+LqQTcXxR3gGhooxYcRhlX8drBC
         sEaxrJtdyUD72zEsrqvQ8K8GJwE8rb7ySpyR7TuK3iB2ODkgbTkopet59kk+iG2C+i+h
         KXwiOsKlpc26ymcmAF4IN/jL5THQJYXiG/KXvV+7KjO3pcHvNtSU9tDKcF2NoTJppl1f
         VxoQZfv5fsTQQYspmBrUQOmx+8zazB0CjYFRG+xpOxl61mb8DMQuOuRmSLs7ueULv+5s
         I1CwRnH0+EQpZBBM0KQ5Pxq3NZqOgKdnOKu48jARvXjeDFVkH8ZkxzqPc5D15Y/T0k/E
         1iEg==
X-Gm-Message-State: APuU4Z/luFHre25wfWDNi+wPNIfdckHLxqtL+brScSy4hzIXkDY2cl9z
	zyJHJQ2jbN829VucT87hv077fsNdIpnqi9g+nY8VwowWi0sUPKYrxmktW77GSwtbTEFh5WjEUyV
	fhpEFwmxHBAJpMY5Z2WqlndHYQ9LcROUGMWWatMj7m45lidchAClJOLMAJ6IkG50=
X-Gm-Gg: AZFdTZc5iTeA0vUCSzVnWpZLLeX9DzGnzPgBcShiydaqMUgst+oz6j/ePSd3huF5P0x
	K9XiGWPiK+lG1hxj8eHnNwbVDp2/9B8ziWYjxQX0mvA5zKScR4KGa8/7iACe3bCVMLYfxRJwNFC
	bAMynA1l9ea00djrBT7ZOZimV3d1ZnvJTw8AEF8WsOBhmelUHGhNVFLb1X5amRrbMOUeDKPUqKI
	aMGuVUOWQiX1yduQxDVm/NXF/ovggvtIB23CJDRyg8eNTxMeDqBXtzORfXrVqufL3XSgD3T/QKY
	6uGGC4PYQ12lte4CeL91g6o5Ea/PtDn8XEjClUvCXBlhJUjksgE+96EtWuK4uq+iteJq9CpDgYk
	soJ8lbBwgGs38dFsIFLETioLd+Q0NGINnhsqDQ2K/iZIzw019IsZYFsLccEQ0ps2+lClKYWjI8j
	MZnlVlRPdJ28oVQ5a7sDC/otF2Si96FjPv6frBkA5PNGEDZfPtCRsNPtuoCdUj9d5nCres3YZDX
	/BcsH8WvOWZ2Ug5YDFp89is0+ga
X-Received: by 2002:a05:620a:458a:b0:949:5708:3cb1 with SMTP id af79cd13be357-94a825584abmr229594385a.0.1796379592410;
        Fri, 04 Dec 2026 02:19:52 -0800 (PST)
X-Received: by 2002:a05:620a:458a:b0:949:5708:3cb1 with SMTP id af79cd13be357-94a825584abmr229591085a.0.1796379591880;
        Fri, 04 Dec 2026 02:19:51 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:51 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:45 +0100
Subject: [PATCH v6 6/7] i2c: qcom-cci: Add burst read support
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
Message-Id: <20261204-cci-imp-v6-6-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: 0fAhDzms5jgqGuRCtIJ2cLZvZWkLYgHd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX1vR/TjzbpY/n
 xHrgFNYnjly9oqaFWZVQcbJSyEvM523gTt6WhmalmkKfNlqi6uzwzmWNUxXoHY9o470pby6XWXc
 NUM8QqOryHK1vdHdDr0Am8gQ6K7UVG4=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1293c9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=3fwRDho2YeW0BLnD1XUA:9 a=k_ovVsrwtlgIBYt1:21 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX1AALRFpZIZLJ
 F2F/do/Td5Tqo1D+3MY5t5Owi9aUZ65KskHEWOrZTr01cx588SuXaryDKQ9SN53RO10xNnG9mMJ
 J3h/ft1n6V6IbWd6EOgR1WAv/JwzTdzK8NUm3lkEUMlbdpsv56DbZWCknLlkAwmuPOLl97czEwU
 rk5T81WnNOS07CiUhCV/XJU4tmyK/F65LWfd0Jo2y8gNi2dNMkHUy854MGksL+h3zU19mZKz7hm
 Qco/KBTAvqe99VH/471hGYW549DF80dmInRxMi8K+0IcKenVGHh5DOSZrr4STRHoQtWQK8WqRdD
 0FwUcZ5Z75KLKJwiwju7sZRsfzsnYkWKidV6CoEDcAAkj3e1gOJVtuYMNkvtbCDGPqC2hmK3bfK
 H8EFvvqdmOvvv/2ckwWahzvFtbzIY2LnNBfNJmI9NF6GZvcdgunCfNaljYBzm+b6XQt/eJnPsp1
 tQo6mMtgKdbM2wTKB9g==
X-Proofpoint-GUID: 0fAhDzms5jgqGuRCtIJ2cLZvZWkLYgHd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

CCI_I2C_READ transfers are currently limited by max_read_len to the
amount of data that fits in the read FIFO, as the driver only drains
the FIFO once after receiving RD_DONE. On current hardware this limits
reads to at most 254 bytes.

CCI v1.7 and later support reads larger than the FIFO depth by
generating RD_THRESHOLD interrupts as the FIFO fills, allowing software
to drain data while the transfer is still in progress. When the FIFO
becomes full, the hardware can also apply backpressure by stretching
SCL and reports this condition through RD_PAUSE_IRQ.

Program CCI_I2C_Mm_RD_THRESHOLD to half the FIFO depth on hardware that
supports RD_THRESHOLD and update the read path to drain the FIFO on
each threshold interrupt until the final RD_DONE event is received.

Older hardware revisions do not support RD_THRESHOLD, keep their read
size limited to the FIFO depth and continue relying solely on RD_DONE
for completion.

Also emit a warning when RD_PAUSE_IRQ is observed, as FIFO backpressure
is unexpected under normal conditions and may indicate that software is
not draining the FIFO quickly enough.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 236 +++++++++++++++++++++++++++++++++-----
 1 file changed, 209 insertions(+), 27 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 21b9ce23b4f9897c7c42a774f37e61fb10f9cbef..3314ba8462d060c655533d41538817a95b3fcf1c 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -13,6 +13,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/pm_opp.h>
+#include <linux/spinlock.h>
 
 #define CCI_HW_VERSION				0x0
 #define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
@@ -37,6 +38,7 @@
 
 #define CCI_I2C_Mm_READ_DATA(m)			(0x118 + 0x100 * (m))
 #define CCI_I2C_Mm_READ_BUF_LEVEL(m)		(0x11c + 0x100 * (m))
+#define CCI_I2C_Mm_RD_THRESHOLD(m)		(0x120 + 0x100 * (m))
 #define CCI_I2C_Mm_Qn_EXEC_WORD_CNT(m, n)	(0x300 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_WORD_CNT(m, n)	(0x304 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_CMD(m, n)		(0x308 + 0x200 * (m) + 0x100 * (n))
@@ -59,6 +61,7 @@
 #define CCI_IRQ_CLEAR_0				0xc08
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
+#define CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW	BIT(1)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
@@ -66,6 +69,7 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
+#define CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW	BIT(13)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
@@ -82,6 +86,18 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_ERROR		0x18000ee6
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
+#define CCI_IRQ_MASK_1				0xc10
+#define CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE		BIT(17)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE		BIT(21)
+#define CCI_IRQ_CLEAR_1				0xc14
+#define CCI_IRQ_STATUS_1			0xc18
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE	BIT(17)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE	BIT(21)
+
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
 #define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
 
@@ -111,6 +127,9 @@
 /* The first and last bytes are reserved - not payload */
 #define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
 
+/* Unlimited read via threshold-irq support */
+#define CCI_I2C_READ_BURST_NOLIMIT 0
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -148,6 +167,9 @@ struct cci_master {
 	u16 master;
 	u8 mode;
 	int status;
+	bool rd_done;
+	bool rst_done;
+	u32 rd_fifo_size;
 	struct completion irq_complete;
 	struct cci *cci;
 };
@@ -171,22 +193,74 @@ struct cci {
 	int nclocks;
 	struct clk *cci_clk;
 	struct cci_master master[NUM_MASTERS];
+	/* Protects IRQ clearing sequence and IRQ mask read-modify-write. */
+	spinlock_t irq_lock;
 };
 
+static bool cci_has_threshold_irq(const struct cci *cci)
+{
+	return cci->data->quirks.max_read_len == CCI_I2C_READ_BURST_NOLIMIT;
+}
+
+static void cci_set_rd_threshold_irq(struct cci *cci, u16 master, bool enable)
+{
+	u32 bits, val;
+
+	if (!cci_has_threshold_irq(cci))
+		return;
+
+	bits = master ? CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD :
+			CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD;
+
+	guard(spinlock_irqsave)(&cci->irq_lock);
+
+	/* Drop any previous threshold event left over */
+	writel(bits, cci->base + CCI_IRQ_CLEAR_1);
+	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+
+	val = readl(cci->base + CCI_IRQ_MASK_1);
+	if (enable)
+		val |= bits;
+	else
+		val &= ~bits;
+
+	writel(val, cci->base + CCI_IRQ_MASK_1);
+}
+
 static irqreturn_t cci_isr(int irq, void *dev)
 {
 	struct cci *cci = dev;
-	u32 val, reset = 0;
+	u32 val, val1 = 0, mask1 = 0, reset = 0;
 	int ret = IRQ_NONE;
 
-	val = readl(cci->base + CCI_IRQ_STATUS_0);
-	writel(val, cci->base + CCI_IRQ_CLEAR_0);
-	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+	scoped_guard(spinlock_irqsave, &cci->irq_lock) {
+		val = readl(cci->base + CCI_IRQ_STATUS_0);
+		writel(val, cci->base + CCI_IRQ_CLEAR_0);
+
+		if (cci_has_threshold_irq(cci)) {
+			val1 = readl(cci->base + CCI_IRQ_STATUS_1);
+			mask1 = readl(cci->base + CCI_IRQ_MASK_1);
+			writel(val1, cci->base + CCI_IRQ_CLEAR_1);
+
+			/* Ignore masked bits */
+			val1 &= mask1;
+
+			/* Mask the threshold IRQs until the read handler drains the FIFO */
+			mask1 &= ~(val1 & (CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD |
+					   CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD));
+			writel(mask1, cci->base + CCI_IRQ_MASK_1);
+		}
+
+		writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+	}
 
 	if (val & CCI_IRQ_STATUS_0_RST_DONE_ACK) {
+		cci->master[0].rst_done = true;
 		complete(&cci->master[0].irq_complete);
-		if (cci->master[1].master)
+		if (cci->master[1].master) {
+			cci->master[1].rst_done = true;
 			complete(&cci->master[1].irq_complete);
+		}
 		ret = IRQ_HANDLED;
 	}
 
@@ -194,6 +268,7 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT) {
 		cci->master[0].status = 0;
+		cci->master[0].rd_done = val & CCI_IRQ_STATUS_0_I2C_M0_RD_DONE;
 		complete(&cci->master[0].irq_complete);
 		ret = IRQ_HANDLED;
 	}
@@ -202,10 +277,31 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT) {
 		cci->master[1].status = 0;
+		cci->master[1].rd_done = val & CCI_IRQ_STATUS_0_I2C_M1_RD_DONE;
 		complete(&cci->master[1].irq_complete);
 		ret = IRQ_HANDLED;
 	}
 
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD) {
+		complete(&cci->master[0].irq_complete);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD) {
+		complete(&cci->master[1].irq_complete);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 0 read paused (fifo full)\n");
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 1 read paused (fifo full)\n");
+		ret = IRQ_HANDLED;
+	}
+
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK)) {
 		reset |= CCI_RESET_CMD_M0_MASK;
 		ret = IRQ_HANDLED;
@@ -234,6 +330,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -254,6 +352,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -388,6 +488,14 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
+	val = 0;
+
+	if (cci_has_threshold_irq(cci))
+		val |= CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE | CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE;
+
+	if (val)
+		writel(val, cci->base + CCI_IRQ_MASK_1);
+
 	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
@@ -416,6 +524,21 @@ static int cci_init(struct cci *cci)
 
 		val = CCI_I2C_MISC_CTL_SCL_STRETCH_EN | hw->trdhld << 4 | hw->tsp;
 		writel(val, cci->base + CCI_I2C_Mm_MISC_CTL(i));
+
+		if (cci_has_threshold_irq(cci)) {
+			/* Hardware supporting the RD_THRESHOLD interrupt provides a minimum FIFO
+			 * depth of 64 words, with the threshold reset to the full FIFO size by
+			 * default.
+			 */
+			if (!cci->master[i].rd_fifo_size) {
+				val = readl(cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+				cci->master[i].rd_fifo_size = max_t(u32, val, 64);
+			}
+
+			/* Configure the threshold to half the FIFO depth */
+			writel(cci->master[i].rd_fifo_size / 2,
+			       cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+		}
 	}
 
 	return 0;
@@ -478,12 +601,25 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	return cci_run_queue(cci, master, queue);
 }
 
+static void cci_clear_status(struct cci *cci, u16 master)
+{
+	cci->master[master].status = 0;
+	cci->master[master].rd_done = false;
+	cci->master[master].rst_done = false;
+}
+
 static int cci_i2c_read(struct cci *cci, u16 master,
 			u16 addr, u8 *buf, u16 len)
 {
-	u32 val, words_read, words_exp;
+	u32 val, words_read, words_left;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
+	bool done;
+
+	/* The payload is prefixed by the slave ID echo byte */
+	words_left = len / 4 + 1;
+
+	cci_clear_status(cci, master);
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -499,30 +635,74 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	val = CCI_I2C_READ | len << 4;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	ret = cci_run_queue(cci, master, queue);
-	if (ret < 0)
-		return ret;
+	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
+	writel(val, cci->base + CCI_I2C_Mm_Qn_EXEC_WORD_CNT(master, queue));
 
-	words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
-	words_exp = len / 4 + 1;
-	if (words_read != words_exp) {
-		dev_err(cci->dev, "words read = %d, words expected = %d\n",
-			words_read, words_exp);
-		return -EIO;
-	}
+	reinit_completion(&cci->master[master].irq_complete);
+
+	cci_set_rd_threshold_irq(cci, master, true);
+
+	val = BIT(master * 2 + queue);
+	writel(val, cci->base + CCI_QUEUE_START);
+
+	/*
+	 * Hardware supporting RD_THRESHOLD can handle reads larger than the FIFO size.
+	 * The FIFO is drained each time an RD_THRESHOLD interrupt is received, until
+	 * the final RD_DONE interrupt completes the transfer.
+	 * On hardware lacking RD_THRESHOLD support, reads are limited to the FIFO
+	 * size and only one completion (RD_DONE interrupt) is expected.
+	 */
+	do {
+		/* Only wait when the FIFO has nothing to pick up */
+		if (!readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master)) &&
+		    !wait_for_completion_timeout(&cci->master[master].irq_complete,
+						 CCI_XFER_TIMEOUT)) {
+			dev_err(cci->dev, "master %d queue %d read timeout\n",
+				master, queue);
+			cci_reset(cci);
+			ret = -ETIMEDOUT;
+			goto out;
+		}
 
-	/* The first byte of the read is the slave ID echo, not payload */
-	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-	for (i = 1; i < 4 && index < len; i++)
-		buf[index++] = (val >> (i * 8)) & 0xff;
+		ret = cci->master[master].status;
+		if (ret) {
+			/* A reset is expected on error */
+			if (!cci->master[master].rst_done &&
+			    !wait_for_completion_timeout(&cci->master[master].irq_complete,
+							 CCI_TIMEOUT))
+				cci_reset(cci);
+
+			goto out;
+		}
 
-	while (--words_read) {
-		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-		for (i = 0; i < 4 && index < len; i++)
-			buf[index++] = (val >> (i * 8)) & 0xff;
+		done = cci->master[master].rd_done;
+
+		words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
+		words_read = min(words_read, words_left);
+		words_left -= words_read;
+
+		while (words_read--) {
+			val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+			/* The first byte of the read is the slave ID echo, not payload */
+			for (i = (index == 0) ? 1 : 0; i < 4 && index < len; i++)
+				buf[index++] = (val >> (i * 8)) & 0xff;
+		}
+
+		if (!done)
+			cci_set_rd_threshold_irq(cci, master, true);
+	} while (!done && words_left);
+
+	ret = 0;
+	if (index != len) {
+		dev_err(cci->dev, "bytes read = %d, bytes expected = %d\n",
+			index, len);
+		ret = -EIO;
 	}
 
-	return 0;
+out:
+	cci_set_rd_threshold_irq(cci, master, false);
+
+	return ret;
 }
 
 static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
@@ -760,7 +940,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 	{
@@ -769,7 +949,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 };
@@ -815,6 +995,8 @@ static int cci_probe(struct platform_device *pdev)
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
 
+	spin_lock_init(&cci->irq_lock);
+
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
 		u32 idx;

-- 
2.34.1

