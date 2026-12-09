Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828011;
	b=if38IFtMumqtVVftO9bkrYo5n0HKsd1SnOY8x6CULWtuJdDU6mCR3qKTK3I+tLSZqDFH
	 4NnUWgJ9DkGXe+EVQI+djVKOaeGooEnQPS8HA781/4TjJa7TEcuILuxpn4J+5mqrhD/5/
	 HoXJgodcKZy3ZNRpvAkeJeldM9ec6rg36kfCJlb2hziZJn7hhi5+q93946XfwMKAB00BU
	 YRKYOvdHC2uDQMb+5N9QHMZxF25qnaOf0kN7ucp852usoUl+12XtvpsDYS1e5o8CDIkai
	 wwmnrqc/jrIGSOon+T0p723TerZYTvppD5Ph5A3NM6o2CB0l81RPlWwsXDArbX+Xoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
	b=PYhWJX24PQbNBCRwJRTPi0xOOp7joQZPnJq6HnxbyoFfroeQ0OoD+TW2skaoGd5oFtK0
	 F23E2O/W6fRVMfkBDM+w33UZv+TlOyzPI45NdRTM/uG8olUuAYUiVVGxIgZyU75rWCf0p
	 2J8RpLfiNockSOgx8Hf94ngSH07plGM6rwbJSUpISyhMHRIevhrEGocoFCYM7nQ/vXI+e
	 uomfzf0CUQqbXpG7PUTTu3kllJE0/GyskXZ5wZ8q4VGYAuG08h+jMtqkjx98pZOGM2GrI
	 0Gt1VEoF3RcgId7IrvViCH2wDtNKNoYw1B+bBZ0Y6Fco8yDo1kcbvGxwegFpJ5//TXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NH93pZ5Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjnHnjYm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007F606B538
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9007F606B538
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NH93pZ5Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjnHnjYm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMG952019490
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=; b=NH93pZ5YCppTwfAZ
	D4IzCE0RetHXUQfebhUsrJafizx6wtpSbMNOIyTRJluW9u/YP5rLGv4a8CLz7wyT
	Gvqpd+BlUhax8nWbj4HcygTlHLbQAHmGZh4dS3ohgSHOKZ7VCk5L4cecid14Oq/n
	qt6ecitrp+Vz2Up4iENpCH3vueAmYEA+4XwlIrOSRrXjqQVxOWqUj3Tx1wOjSmsl
	1uknbJQDfoYx24g6csKkEr0Go5KK8WAqswH1NjXp6OAsPiiFBWzv9tv1sPvQ226v
	0JsRKvJwVWIR5tCB8nYGw+A103Q4aMT03x7hGbPqL63h9uO1dLRveI/hEh3Rr0VY
	mPaTOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn84v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e2a69fd42so14408011cf.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828009; x=1797432809; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=OjnHnjYmmagItgjDXicEKZ1OBzRHXWlmHS1AGBBqrah+jWfomYpbiUuQVGOHuVpJJO
         tj1XWWBqzRJ0jy8SxIebU6fjA3f1qcYyBvI3hRd/vF9kqQVpiJMu7mdYDjtD+4o8C0T9
         +pLQiuCm+Q/TL+AuP6wy7RXcwEFWe/Y/2385d8vjlo2ej7UbMq+qFMxuZjwj+hdP8kok
         zGOojg65PHDN3fljxWykV3UasKY38fi5lhEM9rrkSPcMn/JjgQja/vJ82+BN8o74Cv4D
         suL9Vib5Q/MInCK6319JfdXMCnLrRk9e3iP8aFsECjr1wfgmtJfN2PxPbUxjLrJwzfbU
         GiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828009; x=1797432809;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=ERrQgRei1LDSzzzV51ozt4fOncmrjuCNri64vRLMTNkVwzHiv8Ccs+WdR50KW8EJ5+
         y5g6eO+bHHqbjxDeZPjGDguk7v05EnjpLTQ8uaUHUCQ73q7gXr2ucLTHt2yefclyEovG
         Dx3Em6DLH3QbRIXdWYSU2VYqV2SONmbpkazxM9Jm26ed2xhJoxyiZipNGZqmJK1j4QQ9
         USEfJvr9uyBhZ8484eqm7OvWt21iCbKtVvXOMrwHkJQBH0EXayZ4zbXPVIXG41JGc8lH
         shc/3kWet2Y8Yx1/7XCOEui8ZMFzVlAou0zYbEKDvUsS34lA3eWonOFWc+Nf9FRMVl+I
         qbvw==
X-Gm-Message-State: APuU4Z9ssUuwZgem+yvZrwbZx3OuRHtMoVigWbk9xyKhjO4m+gT5f0J+
	wxho/cFX+fTGHApGp0Zbk0cuynQ7znGxq1nlDZpluwf+1FttvuVYfiRVU559YbTI9mtmeCT/iOA
	NcbdL5CCoMIlaAcKGOZblNaBKzWKz4jgjo6ch/r2vfpk1EYnGrv1o59KDE8nsGILGafj/lLBotw
	==
X-Gm-Gg: AZFdTZdu4nTcZb0sYMOo+uTG+1uW4LilgAR+TPDdU8+wOkBQTlC9Zh15FTm11G1+/hl
	CJmkItsRNz+5l0MfCrSgRB0T7+sUluOWowIBZvqrlqrTYomOAClCr4RwCOB8jE8DtR9nlHdmTuY
	3ORS+S2PmEUrVNID0sV2SPDPeg17qIenY3inpJy8DRoEm9KEsGyYsoQCTapaSdMNuh0EtjIn9qg
	5BpHq74+JqxemIxbw8+7fSUT1/4sIeXhF3UrY54PZIdVOuPtkNWBBwaEzYbD4HHZkR92HMVKx0A
	mocRFpKmdwUimjbZCkFQOtQ/BTv9ZkqBtgi7V3eTJDW8hFiNgTXRDUyFw+7mcqNtx8u13GuuclK
	l4Ni7KY3eJV4Pl/hMqzoul/GnGP8oI8ImpAo0ZFu3xotU42ae/tiEIjZdC1Uh5NRP75j2yzk3mt
	RSWLHdXyGCcJlOn02bRkrS6pjv70fcZiA/TN1uXaxp18t6zetR8AjcL794LJIqBNojiRWCHozs5
	7HXyuJ2MgaBl6j8DKCVAEe7arIY
X-Received: by 2002:a05:622a:228a:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55e7da46cdemr40566491cf.43.1796828008845;
        Wed, 09 Dec 2026 06:53:28 -0800 (PST)
X-Received: by 2002:a05:622a:228a:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55e7da46cdemr40566041cf.43.1796828008297;
        Wed, 09 Dec 2026 06:53:28 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:20 +0100
Subject: [PATCH v8 6/8] i2c: qcom-cci: Extend i2c read limits based on CCI
 revision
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
Message-Id: <20261209-cci-imp-v8-6-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: -7nSB9GPoZDIvl4wqgYERWnXWKoFMkKJ
X-Proofpoint-ORIG-GUID: -7nSB9GPoZDIvl4wqgYERWnXWKoFMkKJ
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196b69 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2dwEKe3jz34Q
 DS7wxoNziW5laiZHGLI4P5RnpvOYSHw6I2MbbQbH5YH0maA44RQX1t9NJm/tC6h6DAbNIamZws7
 J3jxSdDJG8conUhvEaKHff4bW1sleWA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXwP9HOpMNB7Vm
 lGY4dYZ5a2tx2ZA0IuRzVbkVCtrN5OPGjOm2xjtCTNEwF8wigJWUYnyE99bIySE5uI4gNaHU64U
 9L94zuMAwALqBLKn4V/D/6/SnKaN+PiecFg2+pYLFlQJlWzdwOewyWI2OrDvRziALyqCG1xwhy9
 ABCXFjLyJV57Tf3/Nlip3rAifcDsuIpk1EAFSYZkmuBNt01eJxSU3PvIkXy1xuYz+VgH9g8VWhY
 99Ti+07USllt650Bie/5GZB4SnMqLIfhUkbTTxr+qA+39ltQ91W4LeOLKvYsfu5nYe7orBXDtam
 zGq3KAgGb4WDtPRjvsU+6NX+xUgR7Asu37ezNGCni0VzosV1lp8Zu+EZTGs/cBY9X1T1oIdLNTI
 8IRLzAlYOo98wIA3slS4IQ3FZLp+7lzKlmUSWwGUFMJmu6ocvCTjGdKmUspUrkHvjqmypxGhLMu
 1CocShQLBhF8lXRTuZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

max_read_len was hardcoded to 12 bytes for all CCI revisions, which
is far below what the newer revisions can do. Starting with v1.7.0,
the read FIFO is 64 words deep (256 bytes), as confirmed by the reset
value of CCI_I2C_Mm_RD_THRESHOLD. A read occupies that FIFO with one
extra byte, the slave ID echoed back by the hardware ahead of the
payload, so up to 255 bytes can be read in one transfer.

Add a CCI_I2C_READ_MAX_LEN macro to derive max_read_len from the FIFO
size and raise the limit for the revisions whose FIFO depth is known.
The older revisions keep their current conservative limit.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 188847b853c42674c662f07b3822ae7fb2781cfb..966a888e6daa084d05dd8dd2b5236edf90e57037 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* A read occupies the FIFO with one extra byte, the slave ID echo */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 1)
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -481,7 +484,6 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	u32 val, words_read, words_exp;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
-	bool first = true;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -509,21 +511,16 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 		return -EIO;
 	}
 
-	do {
-		val = readl(cci->base + CCI_I2C_Mm_READ_DATA(master));
-
-		for (i = 0; i < 4 && index < len; i++) {
-			if (first) {
-				/* The LS byte of this register represents the
-				 * first byte read from the slave during a read
-				 * access.
-				 */
-				first = false;
-				continue;
-			}
+	/* The first byte of the read is the slave ID echo, not payload */
+	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+	for (i = 1; i < 4 && index < len; i++)
+		buf[index++] = (val >> (i * 8)) & 0xff;
+
+	while (--words_read) {
+		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+		for (i = 0; i < 4 && index < len; i++)
 			buf[index++] = (val >> (i * 8)) & 0xff;
-		}
-	} while (--words_read);
+	}
 
 	return 0;
 }
@@ -763,7 +760,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 	{
@@ -772,7 +769,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 };

-- 
2.34.1

