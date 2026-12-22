Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973826;
	b=xEEmfiaXOyRxqkuPdaiZ8NG8LwTnm528Sf0eUntj6zAUziFYrVdPILH6xKTOMF2lU+hc
	 Rk1HVN6OWi/wltc5wmd2ls99nOrk7bbJmPYYUJHJeuKVpqEl/krwbR1+BOaHaSkZPpHDG
	 mjOKnBJ81+I9kiBqfCNU1t3zupifV1ACCI4glFkIVI0YlfvkciC0f3qpupisdndO/mzlb
	 k3+4uPPq3kJKl3R1HC7AOPK+bxERTWdvY7ImkUmfJKDDFnUG4n2ibSuVx3N2uK7DwwysL
	 A/dmBQ95cDk4YDwwlNAGgTyO0quee0+63PPnXyNtle35VMucOtvASsigAUJ1BSdtmng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tWiZHbQZ0Fot8IzOJeqqK9UsldTdSZD2qXUG32w77is=;
	b=Be4YPm32Cd/au95CsmJkrAOOtV4QoQgovKABbcT6n6+A0+aKhy3ON6uMfuExaAhQXcTX
	 Gjn3EzVUrKhEXD6p/eBs/NRK4rqR1eqZwYSN6YUptnVXDXoidoWUm0VFILSy1G9AkHllJ
	 IRAsMowhk3OdMC7Z+82FFFx0u3FjQEoji+pfdI8q5W62sUJto6/5tcwRAvPlduGUnNl1n
	 GgvExkbhsHMRd8oFKzihHDWG5NW1vOVRnlwgXzdIfFVnzqPE35YEHEzM14HolEsdcUUwT
	 K8AwB/EmXdJWlUd2TKUV5izNeuqk/Cu/URb3AC//uLoFP3M6huq916A0hDJq2F9fqfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXE5neNg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CFE60A2609;
	Tue, 22 Dec 2026 21:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXE5neNg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973825;
	b=aQ+/IP4qeh+672CdPFrzq3SVIUIiTIbJpg+WuZ4U0KWBs0ORQGyhFPvOSAk0StcKpDga
	 zVW7o6l409tsS42CcvczuiPGX5FIxUw+DpwcRFvo8QqcLJLH0n4oAWCClU9n2d9qQ8yii
	 +H1EeE2KqwhHGqCO+GZ3VWr2A/VJc9FxkBuC9sxuoQzfvcSKONnmsx0fOWD/vrGx2tyl6
	 xbyTPesG9ZBfGnLVN31b12L1u2f+O8nAQPvnaRb3rNsH8CvoA0AELNDhuCmb4a+AEs4IQ
	 IIZx1ovL1fSIVaatryOSMT3nOK27LfgPuq/xYzGrmgiGbuDAyYdKWdA2jookDGdQc9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973825;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tWiZHbQZ0Fot8IzOJeqqK9UsldTdSZD2qXUG32w77is=;
	b=LhrxK0rE2j2u/Aw6FOdJ6G6rAagHqoaJc32eIkbpB8yB3mtF9Q9XVShfnzlx89V6pLQs
	 B1xFHdlTIji5pVVm9KxhRHFQVDz1oKCXdxIFs45Hku6RW/fXZuTcp1+YuhdYqVr1Ou3iR
	 hY5PO6xWe+8E7XxWvM9biw9COfZ7TQei2ibSWG1PzULbukpTkocaX0pGAdF3RU0Z9KQQf
	 MQdGY6np8PNDvAsWPWEG48xQ0pvO31xceNzhq4o2s3Ka4NM1n6zOLaK4tMpdjAs8dCK/5
	 cr78XrGa6x0UiuQh57+oWf1vuKpRWWYssuwufHP9bAEr33z5ERz93V83nPko0SVL1cA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCAF31F00AF1;
	Tue, 22 Dec 2026 21:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973825;
	bh=tWiZHbQZ0Fot8IzOJeqqK9UsldTdSZD2qXUG32w77is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZXE5neNgy9aHBMdD78ZEA3/eRI1lN5jARv1bNa+8cxrorv7n4Lab/RVGjRI22mEUD
	 JkQwvDLC1p75/Dh9hQjZsMNSy78AP9/3tjjjm5zRUPZGqHwmka8sXAKjpnS/w2Du84
	 WhwO0JbTwUKu1cXgf9Km6boage8KGtU4K5obydRRG2cJr72WHm82lXcAdJLc8vnIcu
	 i9H6a3muMGzc3pSZKQ3tyIxU1Re8YCXYiHaKB2SjN7A2kGKw0yM5zepNF3wtj/W8jx
	 um6+yw9l0RivRtCNI+LOJKAr2EcP0N0eQ9X+UxkNCxB0i4Vp0wd9VldqlWZ/46xHsJ
	 9fNOWvC4F7Org==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6667156B1F;
	Tue, 22 Dec 2026 21:10:24 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:00 +0300
Subject: [PATCH v2 05/10] media: qcom: camss: Fix data-lane check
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
Message-Id: <20261223-msm8952-camss-support-v2-5-840b98d8183a@mainlining.org>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
In-Reply-To: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=2169;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=02g/JHapJf4R82CRbDoRjncTQk8IM4gEN+yJUfZmSEI=;
 b=UgL01pU5XzKWmvOMwMlCpcUumaRH44DGCvsI12WC4usZO3OdppRLWMGfdxSd0AY+74eZ0xdVT
 +zg5sQcW8HkC4guGLs1zkRl8L+d66xWRxMQdHhMxSu7hOYiAHCxlzx5
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Relax the upper-bound check in camss_parse_endpoint_node() so that
lane 4 on legacy 2-phase CSIPHY is accepted.

Fixes: ba5752445d3dd69c772560330c812ccb99ad6e18 ("media: qcom: camss: Use data-lanes starting at 1 for new CSIPHY mode")
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/platform/qcom/camss/camss.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a..72355d94d952 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5255,7 +5255,8 @@ static const struct parent_dev_ops vfe_parent_dev_ops = {
 static int camss_parse_endpoint_node(struct device *dev,
 				     struct fwnode_handle *ep,
 				     struct camss_async_subdev *csd,
-				     u8 lane_base)
+				     u8 lane_base,
+				     bool is_2ph)
 {
 	struct csiphy_lanes_cfg *lncfg = &csd->interface.csi2.lane_cfg;
 	struct v4l2_mbus_config_mipi_csi2 *mipi_csi2;
@@ -5290,7 +5291,7 @@ static int camss_parse_endpoint_node(struct device *dev,
 	for (i = 0; i < lncfg->num_data; i++) {
 		u8 lane = mipi_csi2->data_lanes[i];
 
-		if (lane < lane_base || lane - lane_base >= MSM_CSIPHY_MAX_DATA_LANE) {
+		if (lane < lane_base || lane - lane_base >= MSM_CSIPHY_MAX_DATA_LANE + is_2ph) {
 			dev_err(dev, "invalid data-lane %u\n", lane);
 			return -EINVAL;
 		}
@@ -5313,6 +5314,8 @@ static int camss_parse_ports(struct camss *camss)
 	struct device *dev = camss->dev;
 	struct fwnode_handle *fwnode = dev_fwnode(dev);
 	u8 lane_base = camss->legacy_phy ? 0 : 1;
+	bool is_2ph = camss->legacy_phy &&
+		      camss->res->csiphy_res[0].csiphy.hw_ops == &csiphy_ops_2ph_1_0;
 	int ret;
 
 	fwnode_graph_for_each_endpoint_scoped(fwnode, ep) {
@@ -5356,7 +5359,7 @@ static int camss_parse_ports(struct camss *camss)
 		if (IS_ERR(csd))
 			return PTR_ERR(csd);
 
-		ret = camss_parse_endpoint_node(dev, ep, csd, lane_base);
+		ret = camss_parse_endpoint_node(dev, ep, csd, lane_base, is_2ph);
 		if (ret < 0)
 			return ret;
 	}

-- 
2.56.1


