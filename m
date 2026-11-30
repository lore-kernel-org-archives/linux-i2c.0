Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035038;
	b=V8YpXeAxHHi0k1t3dbK2YCmdc7ggbK/iFVbgkVQcL7gZf1U3s/dvzHdASDaioP1diDT3
	 ZLkaJBkpt5THvE1LcAZ4f7+8U50E6624zdRYOmtYdLqHxHOgGQLulaAWAAV2kYDsJH5GX
	 Qd/m+y5O9DQJFxbSdwvMZoE2/K8SNSMpOVrIedsOU/rRLo1qfAi/hU+erVsZRIdh5lynp
	 Lv28LROai7eMdYuNASKs733cubT7OOvCzuJtpP8nQaVAaVzr78Z6xyOArmSuZsIKd1tJK
	 9mESFCYsdPjYH90HEln90BFojaOLcQo0FvRbSucHPCQGYAQn2DJwjaLeuwV/uMna0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BetMbqIWHqcuP1LkRLh65FjtJMbbauKBZTg+V7On/dQ=;
	b=xIhkpgJ9fI9y8dNbw6ilcTJ2PsvoPeIN3XDdCYWGF06KVMTMMytRiUhtOgRaRrsBkiUx
	 6Jpzzm0V/0RjvPKqjIkGbefNMFt7Xvbo0K3oD/L1qqhOdnO32pg5sfP3XPTVn94GK2h5D
	 jkjHfVs/li+1buk9KNaGLd5PIxe1p723E5HMfYlaS5sWnnBNdiXCCXC4eDKjZnZPcwdAD
	 dr7ZZcrwVDr5aWsPnoRCscuie0I7RjWxGSDd6NEocay59t8dIPkxaLu0QRT3QsPeadvmz
	 eVTMYhAO+Nx2qoTI42HkQzsj1iks007Gf/R5dljZr4SW+mCE817DJAqCbMnC8vWQumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQ7HLKO1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hd0LRqHy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B77606A320
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B77606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQ7HLKO1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hd0LRqHy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VALo367301
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BetMbqIWHqcuP1LkRLh65FjtJMbbauKBZTg+V7On/dQ=; b=fQ7HLKO1ag4nget2
	IcquZRIYrbwnTAwW3F9efnZ4t/bKMdoMSwbIZ8g5FiS3LijwiAxN1zAXcJQGVSdc
	7opE51dNCnN2iyNCD+z0O8onepAvXaRDWO6xx/VFB0Kd6xTY4o/KCO5AOAdyzy0S
	F9m5jNdfnapVDb0Ob0SA1jiDjLo6VG4PwSyy+Py7/bZk2vTYs7cOcJXkLpxJ4U2E
	R3+2k5wlViEmQBNIoxsW1e/NIRT2OQ7KXdBo5Wvgq+hUX1WRUX9LZtsz9JrkSmcA
	q0Ecm5rXmXDSr1TLZiuBz5p/l6LRPzhXsS0vp4N72Kec9HH7gH51cEpawspsczmo
	Uqgjjw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1snmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so968146685a.0
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035036; x=1796639836; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BetMbqIWHqcuP1LkRLh65FjtJMbbauKBZTg+V7On/dQ=;
        b=hd0LRqHyldFWSsqO3p+d7oI0hSRBXWMVV4Zw/komj60GrpR5+UkbgCy1dyoQNZwg4o
         NOZzjS0dwd32TumJ1uZJmt6g3NRCTqE7XuIUrNFvycW+GL+ZhArhmpVj9reyUrMoE4kK
         r5b2pHuo5hrvwQEglJmu6OVr3DGgx3Kz5ZlKP5SW0TukF5CvoMXFqxtkjIyuyaA6+0en
         yaSh6nFIN+aWqm3WrYEAkbhbHvOAiiWphms0dqHHKX7eFdaHc3f4XzhX7TA5nZoDKrZy
         3dX7YGuBx7Xno/X84fqYCuxGgtatndISj2BhADcWuEdH5ngm6AnwYAE0d0ecAVLKxliB
         188w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035036; x=1796639836;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BetMbqIWHqcuP1LkRLh65FjtJMbbauKBZTg+V7On/dQ=;
        b=J9GT0NE0SVt7PQIGOSz/qgyJwB2ZYo5WyBSoSPVvSvkJSob1B571jt39kCo/2JFmqb
         xMbQwC6onkXX1SAmTPn29/hgYv8eD1YkWYXsRY6M6yQkRjm9QoDYNfJpSK52UEBU508u
         D5Nsf7ROT57IYdEvDIr8pdLLJmZoWbEkhLo0iqbMqd2KObotzane19OAEsFRV34zJZMf
         zCy/E3p0AlZHxfYRtzrW2+oP/iKRoP58s8PG5dNTnv1hSEEcTC4wzNszvhp7vIPLajk6
         j9/M+RThRuSw28yel1CHjE7WUXmOtmhLBV0TsvYuvuwDYngNuEU9xBDdY8w0b8D5mURW
         X6Fw==
X-Gm-Message-State: APuU4Z/zYldgocInxgs2I3KN7NRObTvcTScdFrhjtRv3z2hBWDCGNKIf
	oCsIsQh16tKEN/E19P85tJTxNnDqrA53pB/n6PMhLHx2tBU/61RBZdKI3/ssvuQmA5yQS0MOjUJ
	uI/RZ56W32sImw/UCQC0s0GbWJKTTmPGByfnUsGmPB/LTH7fjX6cZdk9h4vx3HaM=
X-Gm-Gg: AZFdTZcZ0wZ5iCZLU7/J0edRqInI/sToPeW3fPobDrgrsRYc3f9vgaQWsgcySsMuENJ
	K+cHMUBvFNGxcU6hwd5yYC7I78hbZOIxT1MEYM1Be4EB6lHnrvqR8+qAKXApZEUzj8qoe0JOnC4
	ADEz7vgvu/I04GUdcU4Nd+oPMvT7fxvcELAo6P0Lkcmst+9qKCVKtUjPK/x2sB1UxecdETwj/T8
	5HJj+0M/WXwq5XHfVGSjo33TAVieMpWZCp/DOffQTz81c6UyYG+L3zCEV+kvlDgkEknF9g90kJD
	hxOkly9+XofeZeCdzOKuOscDVD0oOmpEklQpwqGsPNbGizP9xfhUHDNFUxRfeT/Fqi+v9G5Px4Z
	dQz+o3GTVml6JqklzJD9lwH9+MXrx0oRYcbRdDqv82AnfZFDu7s/lT+OPxICmi8Z9YUHCyMw467
	ZiQxGoX15l8Xbq2UDKJ/q+wlSNQaZsqkMcsBlY38RH4aOUU74OjyNFfrLfS8aCJMnxnseiZeKad
	RWUI/aAKH2U75P5RywUF9weNZIx
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr5458996885a.79.1796035036189;
        Mon, 30 Nov 2026 02:37:16 -0800 (PST)
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr5458975685a.79.1796035031246;
        Mon, 30 Nov 2026 02:37:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:10 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:36:57 +0100
Subject: [PATCH v5 1/7] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261130-cci-imp-v5-1-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d51dc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=01CnRmabwqiQypAkSEwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Jd4b0eP3oJwHO46a5Y2vU0vczB9K5fk7
X-Proofpoint-GUID: Jd4b0eP3oJwHO46a5Y2vU0vczB9K5fk7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX7IMYUlh+jEQR
 os3lvu3NgOVJyTLUGzq0EuNz/keBomKySZRgLg8OQax8nYqfMc9hBCS8gqvP70I8CVu4LVM4NsL
 3AfFjzwJQdjJPT0VOzMNVOEXpcpSX2DVrty8Y7DLZyaB4sbSET9XESlED/AOYFOCJURm8h9KC94
 WxCrg6KqvBaKV1VSAKi1jzxp+uRgx5LvP5PgYl7Q20on3/FL6mByiDo0FADCjtdXzUtEHQjONE6
 f9V7i2pvgfKiGbxyBJiHfWaUL2UB1y3KtN+VO1L4OWRXYRptuVmqwqbzNbU9YLp4Zrdf0nvhxuj
 ISR7HdIrGU2YNmGzqX466rGzuKmHS07Bph76xPKCIozylydV2xCpuF9L//aGft1+ztFZV59Rpnh
 BoFMHFJ8xY5NfCloDzQdqNbWj9kcR3Zi8z1fLDWKTfJmQy26i7I3EarkdbfzDa6+XLSidbwR1Yo
 RegL1Tdfzeo9yEuD2fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwL/AHRWx/IK8
 8lmMCo0rHuxCFVFDZ8kbU5evFBRyo+QeH2OfmFCnfE7UcNsST8bzYorTrI4Q8OJ+59WM2I+jw57
 AyuXg59tqKBcUn1wUIEjUykDD3NjqLg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index dfe8f6c712369b052f813e2ade1aec9ce5aacedd..baad17d8ec358535da9710c656facb3b28a087a2 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u32 cmd[CCI_I2C_WRITE_WC] = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy((u8 *)cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

