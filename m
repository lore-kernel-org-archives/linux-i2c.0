Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657533;
	b=TtmsCYlfIvWrHEeVcmW3rRY8YVQKHC/yrJnQ4ful19CZ63Ae45BDCJ+1AhwReUruqi5Y
	 LVol2/yvvAM6wsvHNqBULkkVCqQJT9Ex5Ai+R/jf++bAqFFXZQDqdXO7GJ1hvgZdqY1b4
	 nftG3cCr6yjp6edHfksDti5E+iWN1vZd5izx4s24CCdGAxsWoghoOtuUlM7J9EssgbUkM
	 /sQegx6oqKb4WqDLIKH4+/KiOeivQSOf2DovSlx0o/xBf9B31qYxRtMwBJqqNDxMonVKm
	 pyZDL8VEwk0CDQ0vmPgaC6MVGcbI0W47gFg2/FNm1Iyvd8tpiviB6SVxS4GsP3dx1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
	b=1vE12NZbvqiIdf/2S5c1KgnPOMWqKFY77vvXpeRJcOIxN6wVZfw5OW+ikI7F+WQRpQys
	 rZV19BMFXJOx0KJLg1ezy/OEaAwZSptm6Qsx7GaHyh/B4S1ktgeo5L7vkpthh/P0jJMW/
	 PP30KSRKf6D0bBo7XxZXnvw9XTkZsuJeWVJV7EVu2Nz+ECwQ8GjUv8rbSXncOjMA4eB2d
	 DHyjpOfcltmEX9d3myCvsIBeEbybZRYiQdyeLqYyOs2JOjVsUOyiObY8NGQhUsud0prr0
	 x3CDOILomK1y+vIDFPiY12s6fm/zQPncldx6r/QecmocXD+qXjpYxB4UaWhj8MTh00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EUi4P/Kp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29081606A683
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 15:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29081606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUi4P/Kp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVKPH3507797
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 15:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=; b=H1LbzWud3RcCVKOT
	Tw+vzyN6qAzGV8oX8ud8RGNitI5/Ney7akku9nP5IFZT0F6e49ydHrvNGwLEuC/b
	dpg6osOxMmYflIc00cp7dHpeo9BDLhh1NDbP01bvLNGM7IrySO0VjSpcDWbyvxAj
	fHTAeQCzDHJREs684g5SaLOGBj1HNQQjSfYP/PZaMaS1G3jwTlfZN8R5zsbx1D/9
	pE9XpKfrJZw8IoS6KGTUo2g3q/s1aGD53joUU6LfFrFMGvBaqRdp+tjDyvg7E8J4
	q6fPwu1Aa5L9R2FXTK6kL1guvuTZOl/4NKW42RHt62lhqoISDXfgRcmBAtQKFRcd
	ss3bLg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf411gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 15:32:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so742128385a.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 07:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657529; x=1797262329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=EUi4P/Kp1xUTIm5mtd3JsjwkZlxQud+ueOO7Qs0Bng5ANWXHmUr+eFivaiK34juZIk
         X2cHiFowr317LhjndhZNxJSApZFDXDI94Zx8aK8owMz5PeV8FfCE2O6+xEiYZlSFPgq6
         eq+cgM/uM/f1VlBp3CZYuxUWtVWJZSAI+Irpk22UW4r5tO3o0micGvHiOkt1TOo8p/lt
         4zdOSIgVizSdBYeT890aYx0mNGXrIG89Gh39zxPJ52s+q9U2htvr0yJ/Ka6XR1Rlufsy
         6mOdUKA3Ktgoe2RhIlfMVFfC3QlbYarl7szU8GOHu7es/r7EdvElVYKkz+XmYtvlwXEp
         1MgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657529; x=1797262329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=ZrEzGkeFyp55lcHnW+mIubrRkqHGrJpyw3uMHDl8AwTqe3F/N3J7MdrOPlQmhAlqCm
         RM44xkEN5qq77yXn7nYb8hTWwBmIBzFgR/FY+O4mnffpZbjy6SsgqRCIfzeIi4Ot7OSX
         J2rFdAuLzeG9HU/y5/uWC3JusGZ0xsQXKaeRtC82/WzGmTzvIVsEv9kEpDnCvRHmh5YQ
         agmSXFZPIHKZ7nufvFvlk0tQ5BN6oq6mgOKF/26qhOy/F5yGPLR4caSWdgxoiB/ROR+a
         ue+vPIxo90kzBf5ixdpnPyDO5NOVclz85VtdMBxPxH684GZI9mC2eWjaIZvei+33Pr8I
         yicw==
X-Gm-Message-State: APuU4Z/JtyphovbOy+J1z4Kc2iiZCLTutko80qqvZ3KUhje9DmXGm9zj
	x6YU4AquqbcCFTlicCPmrQ/y6pcjk7ubXCxS6/m3lfqMHfwrMvdLTed9FpU4k1qrw1iHQoCgz/a
	cdHdapzwoUFyjgC6s/soI8kTIC7uO8G2aKk41jPl/jwHbq1ViHcrNXi3An2DEaZg=
X-Gm-Gg: AZFdTZcrAHVYICJEpfJaxsswRWQv6ALnWMX4d3E87NnPWCBaBVOAznDaYYI98jPXZLB
	SdhXn6E9QlviA+gYdmtrb0lSCZYXD0QpMeYsM5JvrEmhvF3Xp70pt/aJdqGTtED2bd6vaIFqI7q
	yCMxh4Pp8mdeaR3p/rp0HODutJpDyBhfzNYuIHKXjUyhilG1XXWzJV9IUmjKqmd1Q+8aAT29pGt
	EKIr7/dtcxOVydRgLho64qFbqADlnWpHPG2bb/V3D1v4HRc5k1cKXH5mjRysxhQpC48gB8EmYRZ
	7mSUSFkWSXm5FtwWKgS5549bVSzajgpBzjqHwAUTs/mR8XFALd5KD6BhWbWPts6atknIoCKM/CN
	O3O4lyTnEF44dJEqU7GG24PxzOMFsE//a1vOV/BZYMgNqIu4xtNA8zNH8KLC8w1+sxVpzIlNAwz
	7oawmZcRQSaok75YJwgdCuVahl6rkewv81pNtqWHbSQX9WFYkXJE1nP2/LjM5blF1jvMCOAq78S
	ZO4P+0RQ/HEkWOeNMDWn7bO7EHO
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668413285a.19.1796657529077;
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668406485a.19.1796657528533;
        Mon, 07 Dec 2026 07:32:08 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:04 +0100
Subject: [PATCH v7 2/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261207-cci-imp-v7-2-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: Hr4kVzuxu9zgWKDva7OZ2a_stOqJ4KZ7
X-Proofpoint-GUID: Hr4kVzuxu9zgWKDva7OZ2a_stOqJ4KZ7
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16d17a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX6ybMAXhQiyJD
 rNFhvg0R8EZF94WTmFWGtRFNuIa0SFSdl+Y4Rhw81nboANm8Srtg4xaDy6dSfIOktoPpgUEUT89
 I0Hj4S4DxZLJUnvplFig6lougJt2jN8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX7rkDzqyEpJOQ
 cMKwmzQBe5ufcEP1Q04/gStFyQ9OYO/XMXJuINnnJtZ9JYRJcgdZjXtgLFvhQR/+PdNdl14PQbe
 k4cqvyAPVMkO7h3dKmxOMgP5IVq2+yz7I0vFtlTmvd+e3H5wvAmZJ9H9onDGPu3wQkepE3luaf3
 HJXUvcIn4B9lb6/2XTgAjtAgcIANJWxTx++XROiUAaeupkGwLdzoCj/V/YT4HmyWciCf6sRZ74Z
 wBCiAiFjgDoQKs9E6o2OWkm7BkO+dMVKBVQ4y80jGxVaovdrRggmy/GbDyS9m+oTop6CMoTPC2S
 gJQ+23SgzTziE/aGP/8trjOmzjTF1KCHVOk1DyLdLp7jED/96Pfdomo4M+v1WcgnXoa9A2hlNt6
 ruj7KL/CW875aSwDFJ6UV1bhJGPmJrXZhcAwaQZN8j6YBTYJOyq2GZU0ZRKow4ydTF1lSksnWI0
 1LEzKE8DNPb/2MKN/Qg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation, and pick the status code in a single
assignment rather than overwriting -EIO with -ENXIO.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 991744ab5ae766f8a311979c2dee07698c3f6451..80171fc128cb84ca00076d33a0317ea3ab12dc76 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

