Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927408;
	b=k3ScCAqe6Xs+deio65K+NfKw9HY1OwBGk5DNddYzpoME8nHhvDIYBco4nR5yEAWVUE13
	 XzESPFM5UIfJBmrsfhxb63Pmd2SGhuq9WTtrzBx8nPQmpPfulvb4YYQ3I0SYbZXB7xqEb
	 18m7FDPPnjziaszN1IycTI2l1iEk6h+Qwz+Bu6D8LbZnBOVxtCcwvLyCyq4fvWu7QGsZk
	 YPjZU28O7YqaHCu4lhsS73cOmbLSCFYXdpS7Sk4lO1fuNmjkgXB49cloJ0wUpdAUdWH1D
	 FfQNfOJWhC76+2ZlppuduVNmv6fxQhSeiayZEEZjZX1hAXJ+MQTFirqycMu2wqTfwcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xksNdAccYTUKKzapc2t3Z/JxpOHHgVW6nRffAKRtzfc=;
	b=CKtiG3neNM+oS0GzaqvmYGsGNW+HqNRwRYkz+zXjz20oosjd9QpDdOEk7VtSKhzDiX5I
	 zC446AFHr8Dwf1Sg2q3/hGjipxXDQ8iPediGwytUmbsAtryRUZMvh5ZwVjpuNU7r6cBXt
	 nCUhlt0B/xh8w4uWvjj0ge7rwYlFyyHAMv8LNPr8WkJQBmtfgBi4DITFKxq+HKxTmI5mJ
	 UGccQ+qWfyLjMk3xiONT6WNU/H0X3D4pAyAM4aFfHYAbd+ghWr+oApM8c2y7syCMWiJ1K
	 Ly1999UYRiiFDW9lvYMgd9XtVqjU/UYGXd12SZYWhBLudtltjjHqflcdyW9mXmagTEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCKa6PQz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F3E606A6A0;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCKa6PQz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927408;
	b=reeheK6SaZ3QdG9vaLxorb5XSwqUe7N6YrD2kM8c2MZe/M5V6LIEclsKkIf+kCf42Ana
	 dDpWyz4AC8RecrCfgYL2UAi0JtGUR+i+mutSAakEETNIocDoCJuZIMt3pjfpq/G8JnZsn
	 qRbTQwuul/TjDHVG0vH+u4D5+m6TtA4dVU4o70fABZkT3Zhs9u7BJX67BpMuyStqeKLP1
	 J6Xvzs1qq5fOE8AakP6Jx3fDG/wvTBVMdNmHRwEWcNAQiUtimtnYfarMma+9OyiLj9qFY
	 a237I8O8EjqpIGdsxXoWDDSl4Eu71zJagBAHQF0XGBMZtvOeE0zwHONrNpCM8l/F95g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xksNdAccYTUKKzapc2t3Z/JxpOHHgVW6nRffAKRtzfc=;
	b=c0mREQxScyLwy9CG0vMzKCjzE8YvigwJEZOkvA/cBpm+bBtSnwSSHJGFn7jZXr0bwlNj
	 G9Khaw6qETYM/p0+aFX7VRthuNdEKMtzszsFA/05rI7aOx+QnMZXGnD8vCnbZ6oDdXd+T
	 zyFjff8ufx+G99YzmwUicb044qXlq9GOUJ0EmbAvItuNdMJP8Y8SxBWVM7UQ8GM2PsT9V
	 99pb9dP0skkXhWQYRc9MaQnf+PMYMLH4TByDBcVC2JF6LkDDHq4KwKiuS9cr1Yf+kgNm6
	 gcWS11VHZaPBpiW0l5fl+Rb5F/DPPlVLUITviH/OjB8jKCU2KtkU6GfUlL0AswetlnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B655A1F000DE;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927408;
	bh=xksNdAccYTUKKzapc2t3Z/JxpOHHgVW6nRffAKRtzfc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cCKa6PQzPQgF8e3ARYlC/BY8IGsSal1EMm1ffFsC0MLp+pY01RCcnRxwRGLJzTO/L
	 aFvkkqy2G2w+GBVSD9McJesh1v0g5FZ/fnI+6tnw1A+ym8IUVTEJz5Q3bdyugzv+eY
	 0qhKNtvWPz6zf4tXwDxTby+cgrhf2xoIEO5OHZnED+J5ZTrA5NyWtx/0mz95VmlP1W
	 RcE9vv56aJds1zKuJu+iha+NYym4Wye2wQu8HsEHNFCFYEum664DRNXqj22wWJBJLc
	 hlaHhQOJaDxsOHhgbqFKEpnr1wTCQzW5cLhpvmJFHiyISZP3Hzqb8lWwDePdE7gyLP
	 nRPvt+j49bm5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E8BA566A7;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:17 +0300
Subject: [PATCH 4/9] media: qcom: camss: Fix data-lane check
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
Message-Id: <20261222-msm8952-camss-support-v1-4-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=985;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=/+yPV7JZ04pG3l/MmQQzSt+RendELEkFu7hJ+1MXwdM=;
 b=zAlb96pm6zYBKV8yEZbPjDaOmwtYcEcHd0/n8ArAmxdOOb2R7QAj4jqOlq6N3NsoLYU8rhKEJ
 RG7Z1hWrnKJCaEyp3gBsEt/3jFCDss/Y3PXSU/CjvSzb20P7Ll+nO4X
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Some devices can use lane 4 in data-lanes.

Fixes: ba5752445d3dd69c772560330c812ccb99ad6e18 ("media: qcom: camss: Use data-lanes starting at 1 for new CSIPHY mode")
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/platform/qcom/camss/camss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a..17185a0e8467 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5290,7 +5290,7 @@ static int camss_parse_endpoint_node(struct device *dev,
 	for (i = 0; i < lncfg->num_data; i++) {
 		u8 lane = mipi_csi2->data_lanes[i];
 
-		if (lane < lane_base || lane - lane_base >= MSM_CSIPHY_MAX_DATA_LANE) {
+		if (lane < lane_base || lane - lane_base > MSM_CSIPHY_MAX_DATA_LANE) {
 			dev_err(dev, "invalid data-lane %u\n", lane);
 			return -EINVAL;
 		}

-- 
2.56.1


