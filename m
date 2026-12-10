Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914035;
	b=gPU4BPXf+mZ0pCy2K27BdqasKANLst4mqtLVwOG7K6pRpCQMzQ9bgigO40A3wLH4RVYd
	 LEGkPzkYs0QoTano24lUyFnGRI/hia/kWPPwONJ1UgDFZH0DVX9HP1MH05a7OU1q8PD7s
	 5ppM4Oe4VvgJOHQR0OwrEUKzy2pd8lRwXcJuNEm/TBhpoU8JanumWRWewtoR0xwpY9pSt
	 3MBZyk0ZFcNpac/iKvuxNgfO/Y+0vKOG/1IJvfS9acGhijbkZHMstx2be+xx4yBwE1X/Q
	 gMvDuTw/97pTZwsrh6TN7DKGhY7HRR0mA4UJS1qCSWV0o52M6BWEJQaOb9+rZUqvVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fvVJBdf4kOcqvBD6cJl3StcBdOnYNE8jWYrPm1DcRYw=;
	b=D8bp6ENJjd3N9cLZmRPnlj3pkmtTZtEf01ffABhKBS4gBsXqVIzNIRj+IfET6ews0Qlj
	 0t90ZKlboM7jwkxxqX3NslUeHi+Q44N3o7nCZUH6eNnBaQABNxWAo++rDY1VqQ3o7nhXF
	 s6x3Y9kHRD0W1uYKoMlf960OllNshvh1MwBRLyxB4SdbgLPlNN+wMiO+MbyvW55rE6JXp
	 R2KGPyI4QRUCLZXTQ+SnkeWfTzDi3+0lkqy+8EXnsQVruwUNgkPaQfBCP+/tYU3pwt222
	 AI7kNeSI9d8aJenOF7+GPHRmPk2S6O90G4XVeAISFd9R4abmv3y2RoDX4pELu8x9tQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxtDLY6x;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51FA606A31D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 14:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxtDLY6x
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1433495e9.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 06:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914033; x=1797518833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fvVJBdf4kOcqvBD6cJl3StcBdOnYNE8jWYrPm1DcRYw=;
        b=dxtDLY6xfJNUlFeWznFNcVcr7L7pUFPo4wySLlBiJ6dJIzRIz1k6EEEmYT+QaWyt+8
         HPdELv9xJAgviV+Pt4RjNKL5MaesOXgzgUjXSAJ1So6H5M3F/YTyV8v2u5bJ4bNon6wr
         K/GN+zdA+V0s7BVOS6lKbCRGB2Dbl+xfczDCyrvI9HtKTpja9alv69ktuWdOA3IpW806
         DPPyD+Wrst7v0lZwcQYKnEAjbiMceKXdBHXoFQrY4ycTmMvaoWdJonvhWJuXPqSJKxIC
         3VJF9seg3hbxXsHV6ueUI7bG/eF6BoHPqAjukyb+i5FvFvCq8paADIQkXUlTgz/+WS9C
         1fHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914033; x=1797518833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvVJBdf4kOcqvBD6cJl3StcBdOnYNE8jWYrPm1DcRYw=;
        b=BUr4b3VKbsIQgLbEK9mLYuBKfbhnjvvr3asCpbhR6RebycUCvmiMBKnjaSB2QbYvYw
         W7H0MRTNyiFRvLkioAKV7KOIeQP08LEknO25FZknbcyjVEPgDrORo6I8eBk33S4YLVtg
         pMQ8YUH635Swmgp8PbGu033oquvbxXx5IfWzL2dJCrkW+T8mPgIZN8nBUwsu1BScBWGD
         lWAN5nP4zM15gh+8cmR7nnmq9rfjKbFCBQqERBsnD4CdYoIcS4AIraGRNR6eSfRkipXz
         ptDcjcDBno/72tUYJy/xr+vSfgSneBrpBoUqf1ezvq92Hl7Tf21cLlhEoK35pgLB7zY0
         OPEQ==
X-Forwarded-Encrypted: i=1; AL+hErFUqCh1Nt1pHXv3BfFX3OU2t6it6odUXZT4OgSEAzBsSEBrKpKt7tqURJxfOTkCJMNWa5vwlIxDato=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DIpQuO77h5+lt0+Y7yBTgPSAKsAlmFml9UIagErgtXwe4YI7L
	Yb6YaEwOY5bB3RXic/2SmgFmDJeN8gX6WLWLT0xav0qRa8sbkEZVRdj7LfohBAPG
X-Gm-Gg: AZFdTZeYSv2wpITZZgkf6B3jozR1FcfCP5COFTCHi3riN/b6D/i4dNYLH62Aom34sst
	hQB4gVNPZEofOL/7NGdR23ERXCFPfuLaz9UOnsA3itUBhGd0fse1EjqqDO7KF/aTLIIGw7W4hh2
	MwczcZA57b781AI1nqlj2PNsSW5cUye0VZEazoRArsbx88i5nH68jftuSY24FKSjr3VS07j23bo
	xEGXzDFlswMhAFaH40ye14CtRn1bsIs5kICcx2SgV1oqguQvRqr4UnFOwsWVmF4UQanLpKyveXh
	fy3YbxiQcftZF28YjIrhX3FgG1OmTbzA563h3apwKLG8Uxsm5Htkus6SGOdylOju3o8u7s26i7+
	jL1qUED23OLXEYX15nu9sCM8pUOzK+9vjJz5RjYXe274fMiRAIl70SIMWF7hYFsSn3A0hNjniZZ
	tcbJmoi3tWYzReHpfyx0bNpNtvos8/Jizhg0WGgLffXBiel1rgtTe78tkz9sIUo1+Is8C9OM5mc
	PS5S9WeRMcCdu/G4nI5m8+rX30MpvmEoQzQVgKKOL9yTTAO66BzE3fQP4LGETV90a737sk7MMgK
	M7vmsKRc2WqaW7BJ8uyXXK5H9CZ+eMEsnHcE8VjoBVF9th1GkNdJ3rzbwNpaahTJrzbszvWExHf
	9M6rGiuapzJhuRs4O/eY8
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr74122765e9.0.1796914033103;
        Thu, 10 Dec 2026 06:47:13 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3a95sm45425895e9.9.2026.12.10.06.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:12 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Neil Horman <nhorman@tuxdriver.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Wolfram Sang <wolfram@the-dreams.de>,
	Jean Delvare <khali@linux-fr.org>,
	Bill Brown <bill.e.brown@intel.com>,
	linux-i2c@vger.kernel.org (open list:I2C/SMBUS ISMT DRIVER)
Subject: [PATCH] i2c: ismt: validate the received length reported by the controller
Date: Thu, 10 Dec 2026 15:46:35 +0100
Message-ID: <20261210144636.147123-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ismt_process_desc() copies desc->rxbytes bytes into the caller's
union i2c_smbus_data. rxbytes is written by the controller in the DMA
descriptor ring and can be up to 255, but data->block only holds
I2C_SMBUS_BLOCK_MAX + 2.

For I2C_SMBUS_I2C_BLOCK_DATA it is not checked at all, and for block
reads it is only compared with the length byte, also written by the
device. A buggy or malicious device can thus cause an out-of-bounds read
of priv->buffer and a buffer overflow of data->block. rxbytes is also
fetched several times from the descriptor.

Reject lengths larger than the destination.

Fixes: 13f35ac14cd0 ("i2c: Adding support for Intel iSMT SMBus 2.0 host controller")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/i2c/busses/i2c-ismt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-ismt.c b/drivers/i2c/busses/i2c-ismt.c
index 463f22c73a6f..cea07f5376b4 100644
--- a/drivers/i2c/busses/i2c-ismt.c
+++ b/drivers/i2c/busses/i2c-ismt.c
@@ -57,6 +57,7 @@
  *  Slave mode                       no
  */
 
+#include "linux/minmax.h"
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/kernel.h>
@@ -350,13 +351,15 @@ static int ismt_process_desc(const struct ismt_desc *desc,
 			break;
 		case I2C_SMBUS_BLOCK_DATA:
 		case I2C_SMBUS_BLOCK_PROC_CALL:
-			if (desc->rxbytes != dma_buffer[0] + 1)
+			if (desc->rxbytes > I2C_SMBUS_BLOCK_MAX + 1 ||
+			    desc->rxbytes != dma_buffer[0] + 1)
 				return -EMSGSIZE;
 
 			memcpy(data->block, dma_buffer, desc->rxbytes);
 			break;
 		case I2C_SMBUS_I2C_BLOCK_DATA:
-			memcpy(&data->block[1], dma_buffer, desc->rxbytes);
+			memcpy(&data->block[1], dma_buffer,
+			       MIN(I2C_SMBUS_BLOCK_MAX, desc->rxbytes));
 			data->block[0] = desc->rxbytes;
 			break;
 		}
-- 
2.53.0

