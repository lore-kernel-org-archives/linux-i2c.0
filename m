Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182013;
	b=xJxijPkIVHpFKWgt1Njhet6rlB7Vg3FkTASQ6/aAic027OV3ebSzK9/53V/UKJQa++IQ
	 jIKVuT4s+ZxBinftLb0wACQ+KGON5ghfwpk4X/XQzsbubzBXdxPilngqp+clfimoXI7l1
	 M6w/5sRFuHc4H1FicLbmjhoDrR1P8DoeocFe4N8ukV57MnJQvMiyBo1qVrc03RvMRoP8E
	 GgiSvC4a/kIVounw225TLEU8ffAXIF9g+R0mahQb5kCgnN1wojNeprTD1Uyy9N8Td84Ta
	 3GTG8Z2Y1tIglyQtfnUQqJHSVavolaJhw1BY/hvY3p4MH+iXHia/dXpzQYJPiFHoG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
	b=yZ5R2+G+1pa1ycItTNP/DlE7GXwUORMxW3AqEl+0Y5m/Fls5GNH0ki/7o+sUtLnydCuu
	 /Wi6dkQfqqII5tRDC4YBIwBP9t7gGwriQIFyNRUdRgrSfqwkwst/wPc3MMYUBNqH23aFE
	 Hki/JiK0KEfSAbr7H7wVukBjBunViCPiyqfzCd9oz4WbL22crg1cB+9nTQlZpmSkPXPuZ
	 stGaebzcQyPRItT9qiJrvQnekr9KiFHQ4F009BfREZgOREXkfHtvE6x3gNAMQ/U1cVsYY
	 mN2sHeuqOgIq9DDW5v3Pgx5csAgMNtj4QEsPPuCjH0RAXxL1ycvSaLWGN3KPdHj+1vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhYh1Dmo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD23606A324
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 07:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD23606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhYh1Dmo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so4532312eec.1
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 23:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182007; x=1798786807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
        b=nhYh1DmoHwICATdJYxKCfgXt4vFjE7GoGaE6n8/oR9ijI4uVGTykhvGcByTwKEkGA5
         bx4atz0LnDOoeprp9ICBW1Uow2a+i9PudnnzJFDngT61nLdl//0EdMBgatSzOr7KzHhB
         PVIMZNeMKJeGhuD5x8vl4o+DreKVT1TIhCyuUhdQKy0zAO78/O2YIdeDMb5nMQ6qlk5x
         ZWDLnKZbs63oT5HE2yDH+e5rAFO3V50UOiul9ScCXVmtSqLF/3W1xhC9q9PWEtLsy2D3
         2OrdftMtMLu7ss3+ZfQ68tHRxNXt3q4lbhr00fkjeHZCB718FECxeuiGlE2RfF1AcJhd
         0fMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182007; x=1798786807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
        b=Nvmdqw4tqFefbylz0bslEwKC8Zr8U/TEDb8YqdINBPRe21Xb2/zyDh7pHrQYaPC6go
         vsMDd9FYH8+H1Zxt944tXW/s9tIkacC0sDOZiHF1+fSNPy8S/ZtnCofzwaS50sjysj7t
         XM3tXAvF9vsEs7wjkQ5i6Y9FHGK7Db+HsNHva/EYiKv0Uur+XDjnkKZMQzpx0LI5e2yv
         m5RlXxfBoBl3oK2NqR9/cmRvCc+Xf/oDOI2IJVwDY2XXhlshYmikxFpUdKgQRph5LZ6i
         4EKaL/ufUao9nIURriMglX2qMOfSmxXmazDxdUSO/d+gpzMs3ByjOn706ujIk96ABIPd
         6D7g==
X-Gm-Message-State: AB4q+uGfsOxnjT+UZqOLscUoR+UUbaJbcMnwJ0dEP6fvR0UE74N2qy12
	tX2a0wOjEscQCpfI5Ksy516Mb9JFj5sw2H6YeJMbEqZSq3PC6WQwlzA3
X-Gm-Gg: AZFdTZc/KBBXeVQP/oTQc7f7hCRY0iR/3iVT6omDty3dOnapbpRAmQn5ALCe1V98ayH
	DUsNLt7QpYXi9iuQNNuG4Gs7qPa2hdmx2ojBI6yf53+IfHw/OFlURNUih6PXj8UWesH6cuRXe8c
	xQgo5lqwB4PVayTpGZETnVmdpUesTBfKIg7Wo42zyVE1xGkOQemHBxHy7rG19YZPJFuoeCVz4Js
	97lbxMUCsN6kXhBmUJDA9teoFsXz+mpadnAtSHYp/v2vuC3B1YfsfS+JG+1DXjU0dpNJASMF0pA
	r64hIgrGTNE+EkhPm/reYHmZf1kXjCMSiME2omqqG1vUjUUJBwwTI7dhidooIlEsDAC5VWQalCj
	rMx/nJLE/OAvCENwMB5m86Uf3WUPQ0PagK1FYKYWeQAWuvlZB6dfV2Xa1qUhnaoAl4zqFCcCAPu
	l4r9EuqYyVTWzYgzMZABczMNoerjH2L0JoA7Ws8pOVylwSZ6EKtfX0WSnoZY3xP++37XtcADLrF
	8tiLgIDUTa4vrixSYNFmBfLyKJZ7warkBI2t3/kQhJf39KQPwMZhQTyWVbsP4H6kAVM1NXJhnA7
	sTxbDMVtnYsc+ue7u126cuFqijqJOatXupUErU4WcTfg0g==
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr14812874eec.14.1798182007383;
        Thu, 24 Dec 2026 23:00:07 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm57548181eec.10.2026.12.24.23.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:00:07 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: hix5hd2: fix clock disable underflow in remove()
Date: Fri, 25 Dec 2026 14:00:01 +0700
Message-Id: <20261225070001.190721-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hix5hd2_i2c_probe() enables priv->clk with devm_clk_get_enabled(), while
hix5hd2_i2c_runtime_suspend() disables and unprepares the same clock.
hix5hd2_i2c_remove() does not hold a runtime PM reference across adapter
removal and pm_runtime_disable(). If the device runtime-suspends before
pm_runtime_disable() (for example with a zero autosuspend delay), the
devm cleanup disables an already-disabled clock.

Resume the device in remove(), disable autosuspend, delete the adapter,
then disable runtime PM and drop the usage count with
pm_runtime_put_noidle() so the devm cleanup runs with the clock enabled.

Fixes: e1b9f99ff8c4 ("i2c: hix5hd2: add missed clk_disable_unprepare in remove")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/i2c/busses/i2c-hix5hd2.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-hix5hd2.c b/drivers/i2c/busses/i2c-hix5hd2.c
index 95ab910b80c0..73fbab783ba9 100644
--- a/drivers/i2c/busses/i2c-hix5hd2.c
+++ b/drivers/i2c/busses/i2c-hix5hd2.c
@@ -468,9 +468,18 @@ static int hix5hd2_i2c_probe(struct platform_device *pdev)
 static void hix5hd2_i2c_remove(struct platform_device *pdev)
 {
 	struct hix5hd2_i2c_priv *priv = platform_get_drvdata(pdev);
+	int ret;
+
+	ret = pm_runtime_get_sync(priv->dev);
+	if (ret < 0)
+		dev_err(priv->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_dont_use_autosuspend(priv->dev);
 
 	i2c_del_adapter(&priv->adap);
+
 	pm_runtime_disable(priv->dev);
+	pm_runtime_put_noidle(priv->dev);
 	pm_runtime_set_suspended(priv->dev);
 }
 
-- 
2.25.1

