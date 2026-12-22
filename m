Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797965335;
	b=igEEG2naDP3HJDYvP2NyYw+oS+SYS9ZQR4AJUPgi0IjWPj1lnTsyZREobA+MyqVVuPnz
	 mNpKKii357wqSCZTyhXCGnZ9nnHdB3bpQYf0S4FhjC3hEunvynlUPS8YwTMe4c2SWS7B5
	 jVQrveL28mJAbSAT8+aAT4eI1j9QaosJD3bWSCygUBnjgx/e1hYGg4ImGonoiuWAynews
	 jYqgGmPtA5NHB1OAmCZ9ZARCGQFtEkPZjFGRHcAXZxDkJ+nLDmqHa0SfWk7IvDZZUgQVc
	 KmIb0GxLIs0TGXR9lN54tG7qi7NQb1Tp7HAOSE6EExSJTOPBs7DxCus+31ZuW7Pw6FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6JyiP9VtX1gkqSrjs2fTe+KdT5Xf72pzYH72C49B/3M=;
	b=jvk92P86/W246qUoIkUoiNk5FIr6AaE43XJb+xRgJkmCjj+8xUHNVs7QrB573NAdpA8b
	 eLtlxbkX5gZZ+ul1KMbN3Vc92MZr7QQ9gemQwyw+HnBNZ18pTuIjxneQHMcpFkXiMz9SB
	 4O5oI56Cq1KVmenK/nv/+ubYM25/sr18uxFXpiA8of5TWS1CHZdleaQm921CWrPfNdh3Z
	 RFPlTN+nWFWdrIobvBduoWmcTqRjodIDJONFov26Kq10CT+AJjWEGyOdYfwx+BFfIl2W9
	 4v87tCfm6HCb/eT5zJXQlWA5onqVEL5IsGadCnAkEJM10SUOi+hMzDFWAgFgMmKIgxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L6W/Vlh0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD38606A681;
	Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6W/Vlh0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797965335;
	b=FkjrNGc2fdGY8QmbLtV+GKQhkD6Kzux8kuvAiiRY8TVE/OdmK8tFedwfe5XvWSskoL/S
	 0EZhCmNzBJZ7XNwujTMQBx8rcCWD0ISqFDoQCckZSQvF5V8x7zhEaTDUKwyTH+bmJqN1I
	 zb82g7tWvBoq8D6F3gioV+GLmN94MfBTTqOrLijrlKUpp/qWOzVwhtbzd9GBILHGyzk/y
	 I/3nccwvulbrZIuZUO1tFbYw5j5VLHdIxEEZHqVBdGoeEUQuxgv1575bcOJKaHFkuwxft
	 9BJ1kn8aJuo8kNkzRB1jDpvAfQTkHHuwgKzKtCpGwrgJwLwr4/MqGa3RqRbQ2gzJyBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6JyiP9VtX1gkqSrjs2fTe+KdT5Xf72pzYH72C49B/3M=;
	b=hvSrAlDdq+pQsH4ErgKHLurHl59mr1mWED+3qFA0ch2IoxcwZB7mAK7bL+LJtPTUzdem
	 MY2fllqGRMdj17+8fa7V2FsJIxLh/iMe6zZWfXx1cZ1T2wkqcRZIJlzMf2Qk/AHi9lA5g
	 U3mGQg4OiiSU6Jd6WjEqdWyMWSJzPoesaw3GBfn4G4XCvksbHtFCI7c3dcwc5bJbDyJTB
	 5xxn5eyuYAoCDhXW5ZotiOHtexYNcXD7P6hIFT6F55dDZPQWdqP9458jf/Da0hUkeMEIz
	 qIhUdY58Ke4Ic4Jrhl6KbTh3rLUmPDff4Gj/zhRdNVjRbX4+puM7wX2/65KeLYjsI/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5EBB1F000DD;
	Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965335;
	bh=6JyiP9VtX1gkqSrjs2fTe+KdT5Xf72pzYH72C49B/3M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L6W/Vlh0XzTB6C6atP/fXm17SmEB4s/BxCODJD2jncetChY1DYLrLGJ/W1BEaUE7O
	 xA0hODpT6c9hrPP/YV5uAmGGbA0AuA1Ss5QfMnZGCRr1MrGnz9Ziu3nf4RbFjUASZ2
	 Dl9FQhtLrGDiDN82kpiqvT9oXqMMVtXkh7lQOvbZryg6njvyRKbRSB/B5pbXuZalY7
	 c9nRQ00ljIqMo7jgTrOM+O9qDIMM2b7ZCGCpC0KVxtJiVamPQMxo5uD4E3nkJ1w7iS
	 sPew9/0xxvx1xTeT1HTJ2OtNJH8K13esHhciW39rxvL8ZTVI0N5RvSy1ZOo4JaflzY
	 b4upGQQfQTPXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5249756A70;
	Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 21:48:52 +0300
Subject: [PATCH 3/4] drm/dp: Reject SMBus block reads on the DP and MST I2C
 adapters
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
Message-Id: <20261222-dp-i2c-10bit-v1-3-f08a46b7f6ee@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=3096;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=M6rfpAvxoXtuaUKY7vu16/VP44ryHzHCX5xTn1ZZK+o=;
 b=VLep1f253K+sGD7zDQfKOOWRHs/XJnTAnVm/PS8GdRmsIVYTszyG5KaJDlrCrEsRer2HRtnYC
 Ub2kR129jh4D5GHjDK0qkazyal2BCd6LoYUteCJ1qxqbaj/mfQe8DE/
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

drm_dp_i2c_functionality() and drm_dp_mst_i2c_functionality() report
I2C_FUNC_SMBUS_READ_BLOCK_DATA and I2C_FUNC_SMBUS_BLOCK_PROC_CALL. The
i2c core emulates both with a read message that has I2C_M_RECV_LEN set,
which asks the bus driver to read the length byte first and then that
many more bytes. Neither transfer function handles I2C_M_RECV_LEN, so
both read only the length byte and the caller gets the length followed
by zeros.

Stop reporting the two flags. The i2c core and i2c-dev don't check them
before passing an I2C_M_RECV_LEN message to the adapter, so also return
-EOPNOTSUPP for such messages. Nothing in drivers/gpu/drm does SMBus
block reads on these buses.

Fixes: 88759686c702 ("drm/dp: Allow registering AUX channels as I2C busses")
Fixes: ad7f8a1f9ced ("drm/helper: add Displayport multi-stream helper (v0.6)")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/display/drm_dp_helper.c       | 6 +++---
 drivers/gpu/drm/display/drm_dp_mst_topology.c | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
index e7047cc6c9a1..84b5fbb9315e 100644
--- a/drivers/gpu/drm/display/drm_dp_helper.c
+++ b/drivers/gpu/drm/display/drm_dp_helper.c
@@ -1877,9 +1877,7 @@ EXPORT_SYMBOL(drm_dp_read_sink_count);
 
 static u32 drm_dp_i2c_functionality(struct i2c_adapter *adapter)
 {
-	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
-	       I2C_FUNC_SMBUS_READ_BLOCK_DATA |
-	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL;
+	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL;
 }
 
 static void drm_dp_i2c_msg_write_status_update(struct drm_dp_aux_msg *msg)
@@ -2159,6 +2157,8 @@ static int drm_dp_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *msgs,
 	for (i = 0; i < num; i++) {
 		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
 			return -EINVAL;
+		if (msgs[i].flags & I2C_M_RECV_LEN)
+			return -EOPNOTSUPP;
 	}
 
 	dp_aux_i2c_transfer_size = clamp(dp_aux_i2c_transfer_size, 1, DP_AUX_MAX_PAYLOAD_BYTES);
diff --git a/drivers/gpu/drm/display/drm_dp_mst_topology.c b/drivers/gpu/drm/display/drm_dp_mst_topology.c
index 9f5bfbf749a7..e571e75e9542 100644
--- a/drivers/gpu/drm/display/drm_dp_mst_topology.c
+++ b/drivers/gpu/drm/display/drm_dp_mst_topology.c
@@ -5946,6 +5946,8 @@ static int drm_dp_mst_i2c_xfer(struct i2c_adapter *adapter,
 	for (i = 0; i < num; i++) {
 		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
 			return -EINVAL;
+		if (msgs[i].flags & I2C_M_RECV_LEN)
+			return -EOPNOTSUPP;
 	}
 
 	mstb = drm_dp_mst_topology_get_mstb_validated(mgr, port->parent);
@@ -5967,9 +5969,7 @@ static int drm_dp_mst_i2c_xfer(struct i2c_adapter *adapter,
 
 static u32 drm_dp_mst_i2c_functionality(struct i2c_adapter *adapter)
 {
-	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
-	       I2C_FUNC_SMBUS_READ_BLOCK_DATA |
-	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL;
+	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL;
 }
 
 static const struct i2c_algorithm drm_dp_mst_i2c_algo = {

-- 
2.56.1


