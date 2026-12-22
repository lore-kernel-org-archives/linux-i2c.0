Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797965335;
	b=2F3Zg9cFv1TvYnYJEDjdCfyLGSPO5zhuVDjw55/iVtccPFGghxBxbP4Ov0nTcB9FojjP
	 QT2qyGYflvMbF8wILXeVMtpsteK5T6ot+nB8oHDQeBrkG0KzOldh75WCwsez91GXBgAlB
	 37XTBBg44KtZAeekDW7PNZiPbqIa5J1nSEYBRxCIGOpPNi/OOzM9N8NHAYVsZqpBJ5gRF
	 P9zxKkM7HUSx7HoB6azZxpH4tj0FvI6ZFtleTP+0NCCSx4SSu/SYW7vmv4T6UuxlT4taP
	 eIkn8Sf4aYxPmnQcEGGrVE4dv+w9h+Xsq9gKfMchehHlZ7ocPa0Dz7WGQIV/p1hGPJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpLSpnnGwLv3AVa1LDqnr4R74a5jVMamPrRJimYgyd4=;
	b=kFn2BiHFjjA8xaHXquzy8Intn98EqECQyB5yVK2tEYvopyZ64gVXA2fQ+H0O3Lx3Ugsu
	 xut4Br/NaAepZ/QDTAfxby+MHf4GzPLG5ocqzAuBuMzQ7ge9yiJCRDP8E40dc45NWpDLI
	 EGUMuZdPqhmTQH8PbmaTt9f+OW7g3MviAj6KMMhMcPaYZCJBqYxkgrwW3DAI1bmsGPEPf
	 vrWnELkrvlJQ1Q6bjCx2wYX+kjOKswj+Fy5XT2REYV4SDp1p6PuGhJZfeNWZFN/ap1ent
	 qVbXlgffycPPGExsY8cliNftcVqva5nt28fnlMwtBMxaFddF3Xn7SaXPfnd4ktc+tzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpVSSjL5;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCF1606A33A;
	Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpVSSjL5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797965334;
	b=K7dyN+SatzYAyDlBxF1pzS3I1w5VUvuRR+tA+vHF/NqxAvL4/grlbCSBrUkzMaCwk5Xi
	 2FYQ25TaT9C3xHeKJn2xf8QpyUmDHLNTmqVknKR+IRkgWtVT4iI+3qJIlUMAr07COrQPf
	 gr3ILB1IndHFR4GACIY5denJ9cao8ls/Tb7oVJ8GjTkKPFfu7wfl42TuaPhhA3C8HvfbE
	 WKHMnOUqeBNT40wIACnnXe++NRsxn1z+FVftwPalAxdgchRhvSLe544zvzf80dx2yfzTy
	 rf4U+sWSNci9xDrK/rFEqJw/wgjOCT5tRuIUK/4CdJCj9qNMW8EkI58uA6/cTTn1QhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965334;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpLSpnnGwLv3AVa1LDqnr4R74a5jVMamPrRJimYgyd4=;
	b=Z4ram8tOLx6IxXv3fo1axOFC+vH9V/MZNRVVivLdZGxuQ5x6YtrR2M3jNc4/HaTeMqjz
	 WMW8X+gs5sH+7aQEmUzq+/IAOp/kXQ0kEcduvRcjgJapU24S80kevQeQBFZPfe915ZltT
	 5gtNrvd3SafVc096AqpOlRdoY1AzeCt0oFNiuJ8DNWprnJySEfklzEIHXUUUuXXlWN8s6
	 rPifUHEHCqSFbref8GfvEXZDcGH60oi9FdQLLMFpKDHS4htzLEiBEJGiJB61xTwOYZ1FZ
	 FzsNLW1HxEIKbdTmknJldtOxPsbgGAJQ0HWGVzVDM8HcrxWoA3m9vt/M+DATy0BV0og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51DAE1F000DA;
	Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965334;
	bh=XpLSpnnGwLv3AVa1LDqnr4R74a5jVMamPrRJimYgyd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UpVSSjL5p7sSIrUiCNPzKgpDHI7CitQxcnfkTKjeQ2tTsZbugMK+LN3p5dvh5GPVk
	 cAePzNWu5uFYPkR1m1osVtb9QgPCyTvBRfmbnIbm5+AAPrqH8tUeY8ULmZtep2eE+r
	 tyt+blIVnui7K7x4leUX8PGgt3mOtdyFOoLJsOz/kxnsbEd4qjdEbEDamgl4MpLQKq
	 5rtS3hqSaH4JyamcKtiYEKXBzvru9k/KB8KcgqSindCoiwAvnj+3O7YiyJanpiMJoj
	 Ta/vNNBeyaygDqLSD6J+UjfTap2TaBTG40qhDVFlAmlw0gfzfw2TtQTgPxRzYnI5Bj
	 32rscVv4ni7kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2F8956A51;
	Tue, 22 Dec 2026 18:48:53 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 21:48:50 +0300
Subject: [PATCH 1/4] drm/dp: Reject 10-bit and out-of-range I2C-over-AUX
 addresses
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
Message-Id: <20261222-dp-i2c-10bit-v1-1-f08a46b7f6ee@protonmail.com>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
In-Reply-To: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Thierry Reding <treding@nvidia.com>, 
 Alex Deucher <alexander.deucher@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=1985;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=XdXddmiDLanqGEum6MMRMO+f2/ynr/MivAAo3T1sl08=;
 b=k89BSyzFvqONibs3NdHyExeKnxTYb/Ve+bywpPqudIRy3qiGFB5awdjGF8YkE7iO5u7cf/sU2
 Mg1EDTkSKB/DmskF3x9cjn21Ebz8JPkQQB6XNSYt5JEneQFhxd2WUNd
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

drm_dp_i2c_xfer() copies msgs[i].addr into the I2C-over-AUX request
and ignores I2C_M_TEN, while drm_dp_i2c_functionality() reports
I2C_FUNC_10BIT_ADDR. An I2C-over-AUX request has no way to mark an
address as 10-bit, so a 10-bit access to 0x050 is sent as a plain
access to 0x50, the EDID EEPROM. An address above 0x7f is passed to
the driver's .transfer() hook unchanged. i2c-dev passes the address
and flags of I2C_RDWR messages on unchecked, so userspace can send
both through /dev/i2c-N.

Stop reporting I2C_FUNC_10BIT_ADDR and fail the transfer with -EINVAL
before anything is sent if a message has I2C_M_TEN set or an address
above 0x7f. Nothing in the tree uses such addresses on this adapter.

Fixes: 88759686c702 ("drm/dp: Allow registering AUX channels as I2C busses")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/display/drm_dp_helper.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
index e623ccb4c1d8..e7047cc6c9a1 100644
--- a/drivers/gpu/drm/display/drm_dp_helper.c
+++ b/drivers/gpu/drm/display/drm_dp_helper.c
@@ -1879,8 +1879,7 @@ static u32 drm_dp_i2c_functionality(struct i2c_adapter *adapter)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
 	       I2C_FUNC_SMBUS_READ_BLOCK_DATA |
-	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL |
-	       I2C_FUNC_10BIT_ADDR;
+	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL;
 }
 
 static void drm_dp_i2c_msg_write_status_update(struct drm_dp_aux_msg *msg)
@@ -2157,6 +2156,11 @@ static int drm_dp_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *msgs,
 	if (aux->powered_down)
 		return -EBUSY;
 
+	for (i = 0; i < num; i++) {
+		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
+			return -EINVAL;
+	}
+
 	dp_aux_i2c_transfer_size = clamp(dp_aux_i2c_transfer_size, 1, DP_AUX_MAX_PAYLOAD_BYTES);
 
 	memset(&msg, 0, sizeof(msg));

-- 
2.56.1


