Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370414;
	b=QVOr8950KdacKg/kuOGj7a6lM2IlhWe7tUrrj1lgRJZElb2pRjgdXaCb57aQktSnGb1P
	 0lQoGo9mtZKKYuMAT/QvzW9dhPgWn0yiZ7W8Ua2/BMBhDAZ10kMwqtspXCUN27CJSY2Du
	 ipushfFj6AxFN5/tbbYT87nBxFzBVnqMaEwljfo4ygjy1B3qu6GHhe/cXjp+Gg3R90XbY
	 zwNDrfnL26cLZ/JWVJbH64nNFZJ1PMrsv/QBEyqfAiRI5oRdDmfCxapVaqqt1B6ZTpnd+
	 bvcaJW5Q8T77h0/JiXeKF0lhTluz+p90IKPW/B75T8JVV/6iLnQI3WDrNNqbe4ZKmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vVev4dbkVE+vopvGyhlx+1NTceTIJnX/zhxSAhMnkN0=;
	b=y3Kbj0wuqVGaRPfdoCAJHh3uYdF7/jUBR5aaUN+FSOwUoSNNdBipgFiMNgzsHmwqp/yr
	 imF13mwGbnRjK7VRm96tW0vbeBHWGBxsATvpxxmJOpBCWMue8M+0S0d6VF1U8K02SDS/e
	 1GxPJfdzuKSNTEsrAxEuD9yGf+7bZrH+YLEQtUB6Is6U81l7A01QfrxO9R6//5KLGUQjc
	 f504dLUY7+eEUMwDh9otljSPK7vhrbRzkikuRUwpkdGyHXOZl6Tc+diP0ngZD61DwMF3l
	 YEPGqqxqrraoc+zn/bg7s8cMwa/V66IzNw6dsnnVZjm0dGdv0qJKW0jWmhoMTLpI/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjKSTCeh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvtLodFn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EDD606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 11:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjKSTCeh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvtLodFn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wTox2715607
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 11:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=vVev4dbkVE+vopvGyhlx+1NTceTIJnX/zhx
	SAhMnkN0=; b=kjKSTCehrgEyg0uj4y0jRoqs6i9rUqwUB2SU3yHlvTvnxSNhL95
	GQaFkrlQHFOEZm+tuqy+dNBq8JASftINXMR8OmJtC8i3hC9ysPhT7uEiw8fupODD
	xyWIO4OcfrtyZnaOR936WIusrJ4LexscPi14/4LjVjrJzwHYyxyH77jcnpbjFV4p
	3C72VfGFT+d/WnO2alJ2QrwYjiU6DG8iNJgTogC96kfVv/x4fsnX11NvmnmS4/nC
	pT6DAdzIO9LgABv80MfpklegWNj6S8OYarRQ4GVvbuFe0DXaRIGd5p5/bSWWz+Cw
	jrPY69DPPTKz+PwTPtPI+ZT+89rJT8V/BbA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9t76r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 11:20:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-954738da39bso503961385a.0
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 03:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798370412; x=1798975212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVev4dbkVE+vopvGyhlx+1NTceTIJnX/zhxSAhMnkN0=;
        b=JvtLodFn+5g5G1ryvQy9/b8npoI+3ITdJbZGKII4NX8I2mmHHmshquiPGCcEO4VJ3g
         ZeVp+Ny4He7ecyI7MmMjLzgKXTgh3BFKv3t3zVQq7Hahs0j+cwcJkBXF6398o9kTi3WJ
         uDouRP+Tyyy8l5nZZpqmjUbmojmGpQ8TStfVgC7XbjeD/TEtL9S2gVaMn85G0KCHG8qy
         nEY8jEV5VZkn4BBPR2lNRZ4Jkr76CLdIsS1TseQFvbbUZEe/BSPbn5pRuL3wEpMqOeJ1
         H0ZAZlymXTWOHs01XyLUHc+l5/MYj/m/YKXPpsnHe36Cm97FxFFFlyLGU8+n6FumHaJN
         BwOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370412; x=1798975212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVev4dbkVE+vopvGyhlx+1NTceTIJnX/zhxSAhMnkN0=;
        b=xudJQ/nkHTsZ21PUpvL+V/8EDWSXPV4tuEz53BbxlXAuduf42VuPeIjN8zyMAudGz7
         iwMqN6yOhGxl+tGY5r6OcEB+xAgNjT92vgvhfeUODbITu6s/Sjtzojbt42MDH3YSxhp2
         vmSx8t6rHe7mbYVLry05+6+tEvo8OeOfn6Co48OSNlD8bKBmu2wEQVP8GVWU8AhMkJm2
         TE7S8K9gvqLuE5rCbPMRKhh+bvCRnrBqaui8OGjbRlFVEcWRmAM3+NtRW3KLDfOO/Zz3
         8TByOkzC4vbvJ/8P413KQK26EwLL+JD686zHVhVD7ggqaFY0iikotpWI0zU3QGWOHN2k
         NG8w==
X-Forwarded-Encrypted: i=1; AL+hErG+fizJsM4F3FqDRE98tMFgm5Ejtf3GZur4Kwuh/A8BFLxeXh2ilMAia7YpZqILH0F6hrAg5hNxolQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAGsu9iN0fDxwF182lyh4Ql04w3QqydcFQdp7JDaZ4/yRpWdOJ
	57OiYnIRx2eUyKvTsZzHFPELJQQG23uYsewkMXtn8vBJ7TWL+wHO90r5qAJctIm5b1AtAZnRLRY
	PHWCI05lPD7LhIfUsh1KOUSVm4c91nH9e6V40yJwKjdscDBrOBnGCkbTmgqmKHAY=
X-Gm-Gg: AZFdTZc4wJ/I9YN23FC//G0Iuuixu0P35ScPvz0SJMdSN0OWM7Bx7kMoeZNVrM08gjb
	YnNJAOzShVb28J7s++vcOdFe8Rm7OWgDeESeq5JIBJ4tlDftSUmngTosen+6i/e7KzMeA/2qL++
	2zOu7mligpeapR9NY6VsBhHYxz/3KjNrbjy+JoUweLCk4VGkAeXFJNua0KI4bfY/V7O00Nf6pma
	B59qFWTuzttmxCGvfF14s8J2YvcJ53ubSUnD41MWACEx/l+E5yOtoGakDKBhVgS276QB28uWeFE
	Tv1a2sPhIfGvCt835mPu8tTkhT1XdE8OOPEWdlHqkEWT3hdQBRu7Nt27FIan8ie/b7FItzFeZmf
	A7C7rCAT3T1kEffguRGWqzMhwutyh61zwP/dYtff/+MgopCuIvvNFbfcTbMPt6ZTvqte/eXUktx
	ReWB/xLKgLvP4a2/uM3evrQktrEjkJGIhmN76v1BeamYRii2la+Q5ybeoUOFzM3aLP0VMG43fjP
	PQT60ISyKgE1Xm0Rbv5Vpsc
X-Received: by 2002:a05:620a:408d:b0:949:7759:7fb2 with SMTP id af79cd13be357-9562c9bb1a7mr3238668185a.47.1798370411997;
        Sun, 27 Dec 2026 03:20:11 -0800 (PST)
X-Received: by 2002:a05:620a:408d:b0:949:7759:7fb2 with SMTP id af79cd13be357-9562c9bb1a7mr3238664585a.47.1798370411530;
        Sun, 27 Dec 2026 03:20:11 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm666695866b.80.2026.12.27.03.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:20:09 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>, linux-i2c@vger.kernel.org
Subject: [PATCH] i2c: designware: Use 100KHz as fallback speed for ACPI I2C busses
Date: Sun, 27 Dec 2026 12:20:07 +0100
Message-ID: <20261227112007.22465-1-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b30f46d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=kvSx4kEov8Fqi7JBYbYA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 72Xxpm1L7AhB_hXlogvxE63OypZyDEcD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA0NCBTYWx0ZWRfX128Max0revJ+
 Qo2wGKhVkhTdY7Fis+nu5ENxMRtWXyY09Nxs0NSCYN/JZO8IHsPxMj8W/TaqKf4MrN0WBMxXks/
 85kRpruBBI0NBpW7rXpclF0K7uKhqdEdunGnScfzr8f2v8IxGsC2wjBcgyvo0XJnM/plllhjwR2
 Po3uQiyonn/zPiMqSICaNy/aGBjpCBodGkEwUSN3Hs25fOph1eNy1ezFUZaoBcpTRH77G11gexZ
 NTHdQYERF/lzN3I5VnuiyBpJALEhF3wB5j8SVc965Yj98Wn2tHESBpfi1GMTwajvRNoTQHL6SKa
 u5A8l40xR2pe0a0mla2aOWaAa+mcNf2tYOFR6Nz8xaKtMA9I1066t6CSZOJO1FuzGP2oV2GqZeT
 ZF4fJ8WAQUmk5ISFV4JaS+oKpIi+/VKKk3XxiG2QbuuQPSKbzjicZClJP1LzSRzl16tVfSXuokl
 7/Zh+p3T/6tQ5oA916g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA0NCBTYWx0ZWRfXyNZ7CHKU6xYg
 p5lk7lJBkRN6yExxQR9T5mGAh3jQyhdTo14C8ydLDIjIHjPpgZpZHARJpJmAyRWebp0en9T7rna
 x85uID380eDScqIXNHM8ma/si848b/E=
X-Proofpoint-GUID: 72Xxpm1L7AhB_hXlogvxE63OypZyDEcD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270044

If i2c_acpi_find_bus_speed() returns 0, then there are no I2C clients
described in the ACPI tables. But the I2C bus might still be directly
accessed from ACPI AML code through I2C Opregion calls, this typically is
done for EC, charger-chip and fuel-gauge accesses and these chips are not
guaranteed to be able to handle 400 KHz bus speeds. So 400 KHz is not
a good default for ACPI busses.

Specifically on an Acer Iconia W4-820 defaulting to 400 KHz is causing
dmesg to flood with these errors:

[ 4277.235405] i2c_designware 80860F41:00: timeout waiting for bus ready
[ 4277.256231] i2c_designware 80860F41:00: timeout waiting for bus ready
[ 4278.396249] i2c_designware 80860F41:00: timeout in disabling adapter
[ 4282.313900] i2c_designware 80860F41:00: timeout in disabling adapter
[ 4282.335598] i2c_designware 80860F41:00: timeout waiting for bus ready
[ 4282.357220] i2c_designware 80860F41:00: timeout waiting for bus ready
etc.

And battery monitoring and charger detection to not work.

Default dw I2C controllers with an ACPI companion to 100 KHz to avoid
these issues.

ACPI_COMPANION() is provided as a stub which always returns NULL when
ACPI is not enabled in the kernel configuration.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-designware-common.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-designware-common.c b/drivers/i2c/busses/i2c-designware-common.c
index a1eca6cd4b75..f65ad4a8f0e3 100644
--- a/drivers/i2c/busses/i2c-designware-common.c
+++ b/drivers/i2c/busses/i2c-designware-common.c
@@ -471,12 +471,15 @@ static void i2c_dw_adjust_bus_speed(struct dw_i2c_dev *dev)
 
 	/*
 	 * Find bus speed from the "clock-frequency" device property, ACPI
-	 * or by using fast mode if neither is set.
+	 * or by using standard mode for ACPI devices and fast mode for others
+	 * if neither is set.
 	 */
 	if (acpi_speed && t->bus_freq_hz)
 		t->bus_freq_hz = min(t->bus_freq_hz, acpi_speed);
 	else if (acpi_speed || t->bus_freq_hz)
 		t->bus_freq_hz = max(t->bus_freq_hz, acpi_speed);
+	else if (ACPI_COMPANION(dev->dev))
+		t->bus_freq_hz = I2C_MAX_STANDARD_MODE_FREQ;
 	else
 		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
 }
-- 
2.56.1

