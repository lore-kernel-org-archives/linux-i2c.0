Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205700;
	b=E+OnGx6nrAu/BvfUVFsArphBHbXlmP353mAbCLX319WBfRpyCLs4tFfdbbeITNVqgRJt
	 Gls3LnhVH4icLGQFEbWpX46mOmLDBQxP+AO7CpDWfTIbqT/zyseTdemSjyLuBgnEJGC+3
	 b1/9ol/r2RYN8fuUTy8ZWIbQyKQtUYt7XZqT054MziDxghb+ReFP8vaznjQhoNQ2na+Yc
	 HCcCy26cqiJgzPLGCbgdY/6W+5tQJLswH72rw2wQV9T6aTOAU40pdlNgNMbrTBLHm9nrz
	 R7hNCfgwhNDxjpFv73rjczdBDcIPHtvXSN2piVRcHJri5ioful9YKtrGvqQx4Tsj0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
	b=yS6XkRrUWkLjxn7krQnB3vZ9JnzfXLnUCkhz4truL3PpKhR4pt4x5IxXm6ynCiWSWEnE
	 k45Z7NRzIrAvPIMzrG+n20sJsxxa/mFQd4/L37GSqeqLMLAO6D8GQtx+f1Yd/kBnRgw8Q
	 ExPjk87grjVY9bm7au/+H4lKGSSO+1P6A6nVZalG7sdx5sV1vPHiOL4v6slfXTwBkqwLT
	 YKhiz8StEXLsw64cFXHb1FREj7vP2BtOKWFVXjGVZRLlsxTiw0oJ37aek4AmTV2r1O4ht
	 fRNah+w3MaUnIb2jiItaWNpLUPNStE0qZnDDkeZOaAUTzYZekmOZVVDCsmjhEm9D5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPk7wzl8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhcnCFJy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29AA606A322
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPk7wzl8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhcnCFJy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pB6G3684829
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:01:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=; b=mPk7wzl8lVL9iQbc
	xZs3Ud2/j15jAKpe3kanE0gIVqxCn4UskilsODVVyScm49n64Y4xl7ftFI41lMKp
	R8B4cd+4apMKpVZSEl1ktByJnH3Zc33bqVphfPuc1AC1wMIZheGHr6FFy0VWyBWn
	tyoasu4uymHD0mCYtoPgzPEYQDepO4D0CKCshRlBeSwr4Pb9nzfaYhlxTjO3xayt
	ZNMFrL2X4R9e3iHA69XAp0jhTJ6QleKfQH6o53Rmsnk3wprgwBjjmw7jeYm7B30F
	CgTeQf8ATdgKadBayMVICHP9sMX93gdzCrNb/SZeZrg4s+4ldK8GqfB9KFEuI+2d
	V0qJKQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b0e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:01:38 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso1891308241.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205698; x=1796810498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=XhcnCFJyv5Tac3LIUIVvzNagUZYCNQa0Eb7Vc6rK43tMW8slblQTnG6+mhlhDLhMtA
         gMd/S4EtKEUc1RFRXSfc7FDOp1thOLDqs/fvvqFJYsQSWctwHeUZbLkNecUdl6iFilPI
         ScxN2jWT9LWLYwVi+ipVfK5uuQc4jgxZAqhHfUVN/kdGQ0Z6boV29uneDNHNvr5t5mqk
         tyPY6L91t4HYj8+Bap11SX28/88Irwibs5Zddcb3B6vP20FCY3Hm6UNqKgluRpKvSRNf
         OBTuGwKy6fdEA5MHJq7nSCSflYJ2pu/PXRhe82U48Jg8Ip0vGrR4qvHqIqcaoAjdd2eV
         Uncg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205698; x=1796810498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=1VFg1rlZSNsyUgN3Sb2rfNzkwx5JJ8fqbEdudqotVzhuAwgxdDKlYEDbRiz1/vstiA
         SmWI85nnWlJU+MqQPwjrJZtBZYwKmlGBUmU0rQWh2fXs+dE5ms+2a73ix1+J8fs43eVp
         YijcxbFXFG12LQ461gXekhiZt4quVP2AGzeyAwM0c45XWv4FZz6cFHe3H3l4ihDFYPVh
         Lc/HkfG/mI5n9Y64R1TX8WmqgelEksfVZYd1TmdRNA6534rJ2WXxouKJQtQYFD8nsdKs
         1fBM+8NJxQm6L9mbusJfsio7acsaZZTcUlG/pz+6KNc08IjMu9BwENoRDIwbVjCbQrx4
         eR+w==
X-Forwarded-Encrypted: i=1; AL+hErGJp3L56UR5EnceHNj30lm9IPp2J15d57uu/vaCx2pmSqo3h4vRxc8t6Ge7+2jKpS0RX7lA3GmBPY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9il5Of8GGCz90Hs9TIpCCdUEt7C/jZFWhhvIxY5AiyfjVQK6U7
	P51Szvp1uQM/RjevBWyOHSYQJPB+AYS6ErsIFQg7uOf2WdR78ojF0UzSiRQ6knWoUeGTT7Ojr83
	wZXobxwiPXzyJvI8VJEcAGrcWbWwl2fAbfZnqMDEqPkVch5c1PYh4/YwrMxkJntU35cQ2+AfGHA
	==
X-Gm-Gg: AZFdTZf/LtDgMi3fQ/QEnDSyOrd41rAr9j3cYuTBixiXrnW7vYrzwUooYiqZLNJ/H9r
	W5rzDYsuqwSnBzBbiLxZoE5HqtWZYIbYbTBUYuQ+oVEJ8htfPCd87djsEZ+4ClgDymwJ5S6Z3c5
	EyPfBxHvYA5Jl9sze07j1XWDFnsjCPoDbTLeP84hK7eRBOOEXUNs4HNE6o+X7XfJfskvaNh2VuQ
	0Sd+trLLqej/l7O/Ecez80/yV8XrTotCU/zKXbhDV9ibIWpIYVeaXEHVuK2XoSCWM9T4HHK0Do9
	Uq3McuxISadU4gLN65Hz68gEV2XeW0D4fiEoPpuTCu8gQ+ui+XtDw8I46ltRW3yC+2Dtee/eeC5
	MfbYFpGJVTZimt/BwEgc9SyzHsQPX9VW4DSgj1+w/qLDH3OBYFL1JGO2m6bGdyO1cUR8Zu4axA6
	YD4HJjAeZluYvIOclQY1Wn2T+pj9yQ+Kgk2ydGAevVBg==
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574834137.22.1796205698025;
        Wed, 02 Dec 2026 02:01:38 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574769137.22.1796205697378;
        Wed, 02 Dec 2026 02:01:37 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:36 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:44 +0800
Subject: [PATCH v8 12/23] media: qcom: camss: Add Eliza compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-12-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=8352;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=/NdQ7X7Ii6feJQtAAcw9FIMGo6nOr1z03obXoWr/hHo=;
 b=QQ6ShbTSWbWI7zxh2y5JjUJQEtIY+OfFJYdCbAaWWEUTsnz942aXAyGbd4zGKMo6ELSCqu4C3
 UuCYC68lOmuDnnY2GhVmIPjMxzrjXTdxJPSwAFg+ovn7fguEzFdNakQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: uwmlieJHLODy9WmCg9QVb339H5c1d1ua
X-Proofpoint-ORIG-GUID: uwmlieJHLODy9WmCg9QVb339H5c1d1ua
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec82 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=CMqixMJTW82Dl3Y2v78A:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0EzfnN77eTto
 uEI2qYAODndcY60X2EPPtSAf+AswQlqWRi7ieWKnkZFWgGYzKPB6n966C3xY1isdw1xPe73ZcYM
 NeO9CxzmM/UBn1CdviY7MPP+VUth2oPFkkiMV2d3KD5NYpaUSgjBtdfxUkbU3oTaliWCgbw1X+8
 YqzddEd+hdS4hfu1FiZwx0fdJV1gy+nZjggH7w6IFP4uolzOBCDutVyM5b9wSNaW/8OK1FFl4i0
 VhTFcs5Hf0nBdO8NSXjf8aWSfhgCOFPnaOtHOkKB/izwiPNMrnwGpmuXlVXSpiF0rTEmQ/7qUMD
 xi8WGjZecT4pqhkBjRP2g0daIRZmbOfpWSIm7FhZQfmod4HxK+EdtkDlO+bU9qfTNNGvfk8Wg1M
 5tumMIbFqDTw0PFK83rHTo0eO/fElCTwrl/xgtYn9hVUeek2eZRa2jfh25eOardRuMMH+QjE+kX
 802AUkj5sCvuMHKWc4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX77ZlX3fkjDO9
 gAgkNmwgIme1yfX9YyjA3uLD0j7xZ+mA97bQAITLIS/mFZVJv/e/ydxjNyenZzZLg08z7QIA5JH
 DK0RXXyGoaO9Y34rX0rR3VL3QpS8+Jo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add CAMSS_ELIZA enum, Eliza compatible and Eliza CAMSS driver private
data. Eliza has 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPG
instances. CSIPHY resources are not listed because the PHYs are probed
standalone.

Eliza's CSID 970 and VFE 970 are register compatible with the SM8750
CSID 980 and VFE 980, so reuse the CSID 980 and VFE 980 hardware ops,
and the SM8750 interconnect and TPG resources. The differences are:

- the VFE RDI write master client IDs start at 20 instead of 23;
- the CSID, VFE and CAMNOC clock rates follow the Eliza camera clock
  controller frequency plan, so add Eliza specific CSID and VFE
  resource tables.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-980.c |   8 +-
 drivers/media/platform/qcom/camss/camss-vfe.c     |   1 +
 drivers/media/platform/qcom/camss/camss.c         | 167 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h         |   1 +
 4 files changed, 176 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
index 47f6c18190acfbf3c6ab49186fc73fde6a0ac799..a490e1f18f45a03f436e66fb6d5918dacafb3191 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-980.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
@@ -83,8 +83,14 @@
  * RDI3			3
  * GAMMA		4
  * STATES_BE		5
+ *
+ * On Eliza (VFE 970) the RDI write master client IDs start at 20.
  */
-#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define IS_VFE_970(vfe)	((vfe)->camss->res->version == CAMSS_ELIZA)
+
+#define RDI_WM_970(n)	((vfe_is_lite(vfe) ? 0x0 : 0x14) + (n))
+#define RDI_WM_980(n)	((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define RDI_WM(n)	(IS_VFE_970(vfe) ? RDI_WM_970(n) : RDI_WM_980(n))
 
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 0a199f75134998ebd7fc051644fac422c603fc79..ac7ab0e534e2086cd08fdfb020e0d12fbdb90b83 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -2049,6 +2049,7 @@ static int vfe_bpl_align_rdi(struct vfe_device *vfe)
 	case CAMSS_8650:
 	case CAMSS_8750:
 	case CAMSS_8775P:
+	case CAMSS_ELIZA:
 	case CAMSS_KAANAPALI:
 	case CAMSS_X1E80100:
 	case CAMSS_X1P42100:
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 92793863fac09cb6b402da4b5aaa7fe7062ec439..da7898ddc4b987c80b17b8c439d61b8b4a4ad2cd 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4731,6 +4731,157 @@ static const struct resources_icc icc_res_sm8750[] = {
 	},
 };
 
+static const struct camss_subdev_resources csid_res_eliza[] = {
+	/* CSID0 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid0" },
+		.interrupt = { "csid0" },
+		.csid = {
+			.id = 0,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID1 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid1" },
+		.interrupt = { "csid1" },
+		.csid = {
+			.id = 1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID2 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid2" },
+		.interrupt = { "csid2" },
+		.csid = {
+			.id = 2,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID_LITE0 */
+	{
+		.clock = { "vfe_lite_csid", "vfe_lite_cphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid_lite0" },
+		.interrupt = { "csid_lite0" },
+		.csid = {
+			.id = 3,
+			.is_lite = true,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	}
+};
+
+static const struct camss_subdev_resources vfe_res_eliza[] = {
+	/* VFE0 - TFE Full */
+	{
+		.clock = { "vfe0_fast_ahb", "vfe0",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe0" },
+		.interrupt = { "vfe0" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife0",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE1 - TFE Full */
+	{
+		.clock = { "vfe1_fast_ahb", "vfe1",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe1" },
+		.interrupt = { "vfe1" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife1",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE2 - TFE Full */
+	{
+		.clock = { "vfe2_fast_ahb", "vfe2",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe2" },
+		.interrupt = { "vfe2" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife2",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE3 - IFE Lite */
+	{
+		.clock = { "vfe_lite_ahb", "vfe_lite", "cpas_vfe_lite",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 400000000, 480000000 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe_lite0" },
+		.interrupt = { "vfe_lite0" },
+		.vfe = {
+			.line_num = 3,
+			.is_lite = true,
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	}
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6369,6 +6520,21 @@ static void camss_remove(struct platform_device *pdev)
 	camss_genpd_cleanup(camss);
 }
 
+static const struct camss_resources eliza_resources = {
+	.version = CAMSS_ELIZA,
+	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
+	.csid_res = csid_res_eliza,
+	.vfe_res = vfe_res_eliza,
+	.icc_res = icc_res_sm8750,
+	.tpg_res = tpg_res_8775p,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 4,
+	.tpg_num = 2,
+	.csid_num = ARRAY_SIZE(csid_res_eliza),
+	.vfe_num = ARRAY_SIZE(vfe_res_eliza),
+};
+
 static const struct camss_resources kaanapali_resources = {
 	.version = CAMSS_KAANAPALI,
 	.pd_name = "top",
@@ -6653,6 +6819,7 @@ static const struct camss_resources x1p42100_resources = {
 };
 
 static const struct of_device_id camss_dt_match[] = {
+	{ .compatible = "qcom,eliza-camss", .data = &eliza_resources },
 	{ .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
 	{ .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
 	{ .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 18ff09834f57092d9fa7498aaa16ae154ae99e94..f6f613274ba5b1b6647896eba32ea5442f4cecc7 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -98,6 +98,7 @@ enum camss_version {
 	CAMSS_8650,
 	CAMSS_8750,
 	CAMSS_8775P,
+	CAMSS_ELIZA,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,
 	CAMSS_X1P42100,

-- 
2.34.1

