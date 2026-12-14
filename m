Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271960;
	b=N0g13AYJu0qk8qQNpedi+LsvhlLvT+tlpafuSYCfFNifkYiV6a8MdlDkPP+VMlR19eBg
	 k3AT0c81z5W+DugjvStMAwDecuCYWV87jcVRBDbJzRnPbXvjLpUjdjZSUX80L28nJREOP
	 1/xdwv/pRsiMEFEaOfK2nfbmkkSmBUY693vg3c7WBQ6EmabAwvZZa8/XKWcKqkuN4Vsu2
	 oE0o4nHfyJ/FKniHVwrpCZBll2FS2uG14NvuVpSd3voYISuIV1rsY0/U6Lx7+9Ob26Xoj
	 da+GJ1gfnXi+yRWJDqoGL9Bh3rP4TP9mX46cV/g7gU/gcSCtA5XKUU7b0zAlrjYxzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
	b=E2DIqBpTiYZRZBtvWi+qZW30kwlyF1OcSCGUILEMBcoOm69ClqZCs9zJ2a/svuOY3UC9
	 JN9RI6OHtBCRZwOND/iHEmKnkC14r2HQgzCHD+U4ND5enbIWU4+gSqfFJkmKWkziynB/V
	 OMHM/Hun/vn8BpeLWrRfkhYJbJqNeIIHFyLqrv4Ab9MxIUCVZbv7XUbGQBNNuSkVHUgGo
	 lKG11eZ5+oOFFUiZuRNgQJThxv5rPinVkE8fZD3NiRy0u+Yu9m/nMAPrfRGDacCwwqONU
	 P+a3UnfpzlKPazZC7uPVYBwtlLno+NWKSXziVacXP2tSqrCcLtK8R3KisWkvJ3PvOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KGk3/ctk";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEFF606A68E
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 18:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEFF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KGk3/ctk
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1777645c88.0
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271959; x=1797876759; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=KGk3/ctkAZsB0d+fB9OGVjjOq54DBN7Fdiwz5YYwVEcB2gcOSEWMaZGjsu0ePxBvgv
         aRPV9spvlpJ7sL9MdzuAWDKXRS/onfHZ3Qb2XwgrFOj415SYqR3g6PyVz5Rg9C+4Mr6D
         LL+1k3sSfboGP+Ez2v8ug+Lp6Bf8NfyzMkc5l0IMQ1H47irhIPKDkYPq1MJ4fp9wCkxN
         Y8+TVo3/v3db2+qlFiY0uvSCxbLgp6Urhr6vJ4nZCZdHcZM/pB/yCeJDwRfRITcjIPSL
         pCCtY2WcF2Zjtnf2AePpPLIRkWl76d7ygu7bM8nWQT/MGRobvIE9y4/oBqD9g5reOx52
         2pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271959; x=1797876759;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=orh5jIMUPTcYUex8XilpJ0PmEGhDVETRg9gabJr4Dhyw5CbBMPBBDUO8g0eM/dvkRY
         2F7AXxtrm3LzMzORAXtZ6NA0DnD9V053QIv6t6JgsReNE6Z1OGtrVlj2ddB53yg9vrbj
         HzQzZk9aDZruQVJEfJrCAC0ZKm6EzcP7OpTh6TcyRD1wz+NaHbrCla2GHety41nqn8IY
         Paf5fhiF0etx8k+f7yBiVwkSRDJHahZ7u6TqHyQ+GV5vC7QIDvqBUCA3HNOgfGwghOBV
         ikeO44GZ/I5vTzi58cnw9UZNaV6LtDFXNYbrDbdlUCUty6gWdgIR3fI+/xrHWGd/w8CJ
         VVQw==
X-Gm-Message-State: APuU4Z+zyMSDvX4SW7fbkSi+8dZVFYTP7ogNdSSVOwmT/ipvBt0RtdH5
	nhJCxrZdb0B64KRswl7vRQnWCy496wS0m7/otO0Stk7LKDJa6BuQmsbmhSO28JCfm17B+VaUbt2
	eZA3Ic8wWCA==
X-Received: from dldz7-n2.prod.google.com ([2002:a05:701b:4187:20b0:1b7:7981:1790])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:458e:10b0:1b2:6eef:3f32
 with SMTP id a92af1059eb24-1b6252ecdecmr4934917c88.37.1797271958604; Mon, 14
 Dec 2026 10:12:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:36 -0800
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181236.526590-1-irogers@google.com>
Subject: [PATCH] i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()
From: Ian Rogers <irogers@google.com>
To: Khalil Blaiech <kblaiech@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mlxbf_i2c_smbus_write_data() rounds `length` up to a 4-byte boundary and
dereferences `*(u32 *)(data + offset)` directly. In
mlxbf_i2c_smbus_start_transaction(), the read path calls:

    mlxbf_i2c_smbus_write_data(priv, (const u8 *)&addr, 1,
                               MLXBF_I2C_MASTER_DATA_DESC_ADDR, true);

where `addr` is a 1-byte stack variable (`u8 addr`). Dereferencing it as
a `u32 *` performs a 3-byte out-of-bounds stack read (and an unaligned
32-bit load) and leaks 3 adjacent stack bytes into the hardware data
descriptor register.

Zero-initialize `data32` and copy `min_t(size_t, sizeof(data32),
length - offset)` bytes per iteration with memcpy() instead, preserving
the exact byte layout passed to iowrite32be() on both little-endian and
big-endian hosts while zero-padding trailing bytes.

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling mlxbf_i2c_smbus_write_data() with length=1 against a RAM-backed
MMIO buffer: before the patch, KASAN reported a slab-out-of-bounds Read
of size 4 on a 1-byte buffer and the descriptor register received 3
adjacent bytes past the end of the input; after the patch, only the 1
input byte is written zero-padded to 32 bits with zero KASAN/UBSAN
errors.

 drivers/i2c/busses/i2c-mlxbf.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 432d9588f32d..9ed2a9a876b1 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -571,21 +571,20 @@ static void mlxbf_i2c_smbus_write_data(struct mlxbf_i2c_priv *priv,
 				       const u8 *data, u8 length, u32 addr,
 				       bool is_master)
 {
-	u8 offset, aligned_length;
+	unsigned int offset;
 	u32 data32;
 
-	aligned_length = round_up(length, 4);
-
 	/*
-	 * Copy data bytes from 4-byte aligned source buffer.
 	 * Data copied to the Master GW Data Descriptor MUST be shifted
 	 * left so the data starts at the MSB of the descriptor registers
 	 * as required by the underlying hardware. Enable byte swapping
 	 * when writing data bytes to the 32 * 32-bit HW Data registers
 	 * a.k.a Master GW Data Descriptor.
 	 */
-	for (offset = 0; offset < aligned_length; offset += sizeof(u32)) {
-		data32 = *((u32 *)(data + offset));
+	for (offset = 0; offset < length; offset += sizeof(u32)) {
+		data32 = 0;
+		memcpy(&data32, data + offset,
+		       min_t(size_t, sizeof(data32), length - offset));
 		if (is_master)
 			iowrite32be(data32, priv->mst->io + addr + offset);
 		else
-- 
2.56.1.987.g2ec0ab4260-goog

