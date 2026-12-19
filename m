Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720122;
	b=hAm+UjKuomFMHomi4ecWzom/kR0psBhDFCbl1NYmtsKcKB8GGBshAGUBIVMnGm7/+m8L
	 RvJVOCcjC+1RONnFht+L1h0Is1HJtzwU5BDKd+1BOo4kzTQ7CxhWFIFz4rXKkt3Jhmyyt
	 GJGwzSi2GiX+DdlVV+lQUGCuYqcr23QG2PYk+8NERSNxbiNxL2MBuH1+OYHM++Go6Kowe
	 6QFHmgF3tv1AdtrHvYSyTadyBkrwfmKFRMTRMIOcSBpc+rXR8nOhvmNZUM/gvGDccX7iQ
	 BbhcNoW1GemPpnlpk7KK7o5+ROUw4eo/1AePOoOov/deSfV/lgajF6dR+U39hPL3DDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
	b=lbtPDjZ6eiFXFDrBk0vBCHcpLfj/KrVkTQF9OsnmvneSzEzQnHGKL1bMVvzyNzsTDAMF
	 ghCrdxF1ajlDBTQG2gXKhGypGqxq5apeH+Lgjio5TI2oymPLZUaTG8htwzfR1ntJwDqRj
	 njvpXM6Yqm33JKwDLyRxhqCFTCbIw+WatXLgUutd4ie9HQotwlUpv3LJ3sRdTihlXlX3i
	 asGTB/Ag4QKXbo5hVXUNRpjyriEpZVswO6Jwjd+ASeciR0IFAL5e//0dOWFASPvleetrF
	 ZGAowi3vrKD2zI42G0yJq4SLEZAmdusSa1LrbCIrzp3rYV7ZI/zKMjNSgi2ePRt/RiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF5D60A260A
	for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 22:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF5D60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1884543fac.3
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 14:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720121; x=1798324921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=Fp7x4fny3837ghNuMciKZajqdMXZ7bVa0HepqgX5N2uxwdgQ2oaRU+mgn+gZ5yBLs3
         WSVKSDHgwKOjradsgPnMA2Ecsdzl7No+AU0I2xlEORK7RpC7d7ZXfm0SsS8PWicMqro2
         LfTZ7Jj4bOsfhL4Rh5LCRyS66rUUvbKyinc7+2Bfn6xB7M7aEBOK5X+g/XyiKEvzx7so
         ZrP+zosRFHNBAYW8uqmRJqSkSsErcshcyaW1JrSUESWw35BHh13HDyHLx8wJUIOeL0el
         giCojKX80PspXSTTPfn7p0TusFm0adhZFGYSHykr/XuUvKC5L7eFVQ/dMArhzQTIh8IL
         GxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720121; x=1798324921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=n4viRKk7rMIaQ6Bh09SosJvHeIMhsVSd1dhmstgvXyr5bdmSCqwbT69XT1+UYjbjLE
         39Lu6/eqKoCGxAV+iFr3kajTM55BtMRrIFMfnUC+idbZr7zgj/4xQfHviBOAUDpzi3Xa
         GMOVYuHuOeIbbcU7ol3D/SkOA9krDzyT7Vxe4xnXeQq4Bw2IB59TYPdzokrz8LJ14Ng0
         6peWmFVW4ZgTLHLxFMG7KjGWPjKCxppJ20uUCywGJqgvz2V7PH9gedwf/R0VtII3+wiz
         KXZNq3s8Fq2EEE2PBQ3cZfKr92Fw3AyZY0o4TLs7ey5YMRkmMYNXY/XjwYiSOn0y0wl5
         Pcow==
X-Forwarded-Encrypted: i=1; AL+hErEtcVB6wfCL9u2OPy3faG5tF57dJn2OSpva9Q+I3FdTHqG9p+eOO/uwUWChbiaclK6bNwNJaqOEbLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcTQ2qgoebyWlT+Q2r45LbMRdM3AF1IR7NcZDNWcyYa1SlM/AP
	MWnNAxlRFFYi/lrqPswFy8PcKC1QJQfKX9tjnT0Iqf5Ur83KD5uSS1hZ
X-Gm-Gg: AZFdTZdjzU+1VIuCfJYBrs8+5NCNLRZhCZKHhO4NAGOGIp7QHa2P56Wp6o26xxKKxyN
	fC4A9k+FecrJbH0FxYW005yQNqgj3hGl4S60bXdDex6Vgj4nTwX1lmAwH57oGr7ILDTRM5aSuy1
	9Uqhfi3ANCnxIG1tVUF7llUzklTo92jtSO2OJICtqacFn+xw4XOv0pGoo5gWNynrkcVpcXm9+JH
	5RwB9+193PNEUeupUxunhju53MfBpVUEHKcjHASdxCS1SSSrvU6gDx4e+W4ZrZ0tuC1apuw8o2d
	FR7FJmQ1rz+jMZFTib24NEvvOFZiU2w6lggZB9zPSHWLc33YAcMjO5DcRe3/eXrte033GXuwSoj
	HPfZADAqY9d26hbb+2uTXeZMf27/zoZuuzVU0ntkKuGFmusPlH+htGlMQAPnLmjYaa+yHoBHJa7
	JERMILDUgWiPcktX7HtQ19f8IPcP46soHswZRleUk0Ex46JX4dgYSjPvFmsP8ELJ+co5DaerVx8
	xx+QNfuZ84PPC7kdYvNltFv76/ttyL6O6bc+fCyDMVEhkvZncjtKTgie5bnBI/yFxo1OAvy6QMq
	sQbINb/pTkFisWtH8QmKigux/8XFDGP7p38/XxnAhRZ6pyHFxWwIGz7OaBSGRwYNHRJUbIopKk0
	3PwXKDOofFL5oFWbVSz3qlsyazAYsuXj3ACIRoFP8cxQaw2o7HCeMs3PTCT/W4y8a/Xf1H01IuY
	raZUIZipBJe4M4uMMybAXwnDc0C94h9G1m8JfdZmlob4ija3tm0UzKV8728HOV5Pe//yNrxcZRV
	LSH
X-Received: by 2002:a05:6870:142d:b0:4c5:badd:8846 with SMTP id 586e51a60fabf-5121a2e0088mr2138986fac.20.1797720120755;
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:43 -0700
Subject: [PATCH v5 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-12-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0

