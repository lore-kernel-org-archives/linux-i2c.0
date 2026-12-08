Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695844;
	b=BnyLizHN9ya24UOfWn3mkt0qoHTLhE6Fq0oCLc1egSv31zLHw0vQcDK9pvv6a4oGv8bt
	 Ufl9bGST1hq06LoDQ29XYc+RWRNdZh+d4oCpdkqJdytGk/zjVhKUz4Q+VBIxw3XwXH//H
	 uUV4SmLdJWp2qUJ6IlRCYSX2bsV02Mzsbh6HDSXT9c74aFRQ6FJcC2wROaPWVSQRaBL8g
	 +5Kwft+kMbGjt5q34D8CIOWxEGtNXnkMaaUAfGSeRL2bbvf7yuiKbgncitiFDvaY2QsZd
	 R8h8R14pTFzaNokI7SEeXaBQLPGzpUeEyhD1QUblN1s4cxUm7ByoImI8ZLFDOk4r5/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695844;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=;
	b=zryVhHiM+TSor2Zj8+9XdBQNN3mwClq3HTQnc9qOsujzh/kR9pcr3J6x61IWCGpCARcd
	 dLEKe//fSldmaqMEp/2Nrf12Y1LcQ3UMcECvO3cWiPXqlXq2JW86GzERa1wvVVuFM8C4f
	 RLqF1yJhxbtjY+lZEiYFs7EwQbIwvvRRRkf9tzCTBMqWYattd07oN6KUpdFPR1K7DvkOS
	 HI/6lM6Jnt+M0gm220SwITTJAryDYgpTV6s5rpem78FKRTPDlpo88H4/mySSarl20Ktuu
	 ScLEBOfdKYHVygjQJIhs21aS7MhFEgf2hVjuDYYnbqvWn50ir7WhkEjAqjdY6zvXTzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZvwtImDl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.143
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022143.outbound.protection.outlook.com [52.101.43.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA70606A32D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 02:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZvwtImDl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+OGC/Dzf9/v69MfEYT7S5RUWqxafuTwscLjZKBibvT14XOt0FH8zzPBhfvf3aplsraTGik0+z12Qd8231GR+nfbeRp0LXfK5aKMCx2Od/+j1IPr/0CvtiEv/WrhGGdtkaxwGt4GgjhuJFgzDFcSNcLsrov/7GBYGJ++fGQHDRgxpGgJwcopQyl0py62WrAHDbuoFosSzeRdXewhSX1o6XMs+19oX7Si4Onz9prgu0OTYlGmS8b4jV1I7IEVtphD7nTsA5ezAdiE475+d8EzUZWMEFMFdo08UUVCPJBfGF072aruxMySvqknyjsEdDxtSjJyk+l6kY6oD4lAX3dWbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=;
 b=sfa2Btkru6w0kOOPbnqg3Me3xkcsjwbcMqAd0EaeyvhZBWtlcM3MOItl/X9EKTeqZOKNRWyQKEI/jZljLn7BlFjrxrcrlGdOiu0RZerHJwkVu2Vc13bGCS1XJyqrIFCQtmxSRL00Gx/U44wvkNfvaHqqqkdOn3KQNOM3wsoiNnBVuHZer/1W09qK5lHsv17c3n4XPc6M9VKQVZLKrWdYwYoKbNzZcFRKGaanGHQEooQh3KJ01SINRsO2C9/zupnmnU4y4Kw5SalPlGbTZwMFxMM/QuYL9rpgi+RAmHv+G2NhpiqABgKPeF78tC4y8Zs1hhlSUQmD7+D+1H0hRIfkfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=;
 b=ZvwtImDlBBSCVB8v2O3jzHRbuh18kwyqpGgQ0iIMtGd26axhcWn7JTfPbKLwT2ldL4qXuIOyRuLAzzBpxgruiefsxs/q+lTzjEbED2vWsRgFgiSAuRab9IGNXE+TzSiP95sm7vIBIgwUI2nOEVsm95S0Jw6xfSaSe+djWqDIpzomqnKrtJve7GpTlSv2IJLeWKgMjzPjfotevT6qmLEISGsYD8qOV5qaK/1PaMFefjJXZjKQZPWQmgGbEN4H/q/SbhkIZgNw2fVBqvT1NtYlLWn0jeMPyN05jgQrAMONpgsHdvHFljmFOJa5/++uBTPSxwy6Ef+bblrLHNlJiG/J/w==
Received: from BLAPR03CA0133.namprd03.prod.outlook.com (2603:10b6:208:32e::18)
 by CH3PR18MB5570.namprd18.prod.outlook.com (2603:10b6:610:1a4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 02:10:38 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::c) by BLAPR03CA0133.outlook.office365.com
 (2603:10b6:208:32e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 8
 Dec 2026 02:10:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 IA0PEPF00000042.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 02:10:37 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id B1B3F4186B52;
	Mon,  7 Dec 2026 18:10:36 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Mon, 07 Dec 2026 18:10:31 -0800
Subject: [PATCH] i2c: cadence: Preserve control register settings when
 clearing slave FIFO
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
Message-Id: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
X-B4-Tracking: v=1; b=H4sIABZnF2sC/x2MQQrDMAwEvxJ0riC2wYd8pfTgKqtEEOxiQyiE/
 L2il4EZ2L1ooBsGLdNFHacNa9UlPCaSvdQNbKs7xTnmEOfEUlZUAY+jnGA1bY4vp3fRJArRnMn
 Hnw7P/+Pn675/gLUJKWgAAAA=
X-Change-ID: 20261203-cadence-slave-fifo-fix-3baf3cfecf66
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, Chirag Parekh <chirag.parekh@xilinx.com>, 
 Radu Pirea <radu_nicolae.pirea@upb.ro>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1840; i=syang@axiado.com;
 h=from:subject:message-id; bh=e7K2y+JAm2Jxf2PF18Dd3ZHJiATf96gGaHeE4rHuCUM=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmzxdJnQM4l3m0/397Zy2YuGXZt964P9ZdG2lVX354Swr
 Wd6kODTUcrCIMbBICumyPJV51v+yVzte517V5bCzGFlAhnCwMUpABNR7WRkePhW4Ej0DrNrxxbf
 yOCX+x++letczdS3vlIlfAt23riyZTPDX9nbiaW75iw2kcvcbC1rJRzmru93/MuWLddVNnR1HJ/
 /nwkA
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|CH3PR18MB5570:EE_
X-MS-Office365-Filtering-Correlation-Id: add99273-e5a6-484f-e4ef-08df54d07372
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|261009223027099003|261009221227099003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	qnkurI9UirPyqvQub5EajNec+vixVW9d5VSpHIdyUCATEwfRKpA8Z1dX231Fm8Ytd5Zv8zky9bx4+jd6A2VNZieVa0zdDPcqVyyHtuCqI8lspgDCN/PlEeCpWdgeNxBiKMJkVeVrLIXof0LftoEPpf3xG/m3O77J7xdy8Qr/wEPKKYABiyjsM/n+Sim2dWAg/duvObaOllBUAnx40s56AfhBos1j7QV59Rm4MIxjkrWsK0y7lUu8F0c5sKrD74hQpe0uTErUOKM2GBEdWg0wganlREFNef7Ogcloyk7RU8GCyNNrxhVhh48+nLswAgF10yu9Ip2c7mesphCVNBR+0SpGc5ud7seWwn3VNGZRG+BloTthlK+Rd7ZNLCd5f8LLA6jK6pw97etWXx/+uOSgjTn0SB18pjz5Tn5DSqnm3a8N3EAxpCd5kz6sONKBv/otmLtSA4IqLS0sul9asKRqOyaUski/fUxrJRIpRcQMnft6LWnO5X17TD7g3LFML11eMhBqRQ0lnPIyCPprHQ8dw4BB6MsTm3VDOVfC2F8zzeW6PUYUPQwYWr3XqlvoRPjku6SLxOB4X+JWw4o71nGdcIKJSk+LdFMPa7p7lCB/IIr+08Z6DADKiX2Xcx8CmxTdlqAlmALjVzBnOpLWj5LO36wfM68xdLr2ngLIh6pNN/HPddIcoLCcSG0fvSgi8AP2
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(261009223027099003)(261009221227099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kXN4+EzEfJCUhOLkYuN1hYWdMM2U6PWtmNS0uA8yDS4ZBN5QAqQCu8a69BKAYTmOmETpDON8kFzStjnctHMUSTZNEI/sqbifdPHMv+fqfRc+9AY27w7WYPcaC0ggYsAreCclijcCnMZvMbIoogfulrTiZeBzwPAP3ouy6FbDvFjpoPKw24QIYlegzlgLXijQtsdPJcBuurLTStHmPmoKP0TFhjUW86fN/NtWZI+WQjaPuUudL6gYTh502poVhscqBkOdTSqC17WJO20vL+jkmB5Bu3HTPIPuPMjgfiONGCuSik7DhT1biTwsd14c69k6ncsV/I8UkFNAGlXwhFlnDiLgrE1j0M/nXz2cYN/yo3VWQHOF0SkR+Xt2yr3QqUBtQdcgh5GnWOwvac/fsJxAYrX/a/IZz+/qh/Nvf0JQim7wfT/B9QvHcD3E6fCodvJN
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:10:37.4974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: add99273-e5a6-484f-e4ef-08df54d07372
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR18MB5570

When the slave interrupt handler sees a NACK or a FIFO overflow or
underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
control register. That write replaces the whole register, so it also
clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
when it enabled slave mode. The controller then keeps operating as a
slave with both clock divisors at zero until the next mode switch.

CLR_FIFO clears itself one clock after it is set, so a read-modify-write
of the control register is enough to flush the FIFO and the transfer
size register while keeping the divisor settings.

Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
Signed-off-by: Swark Yang <syang@axiado.com>
---
The slave interrupt handler clears the FIFO with a plain write to the
control register, which also clears the DIV_A/DIV_B clock divisor
fields programmed for slave mode. Use a read-modify-write instead.
---
 drivers/i2c/busses/i2c-cadence.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..9861ca6582f6 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -444,7 +444,8 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		cdns_i2c_writereg(cdns_i2c_readreg(CDNS_I2C_CR_OFFSET) |
+				  CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;

---
base-commit: 956c5bf1c83eb222b603187cf5ded87215db7cf5
change-id: 20261203-cadence-slave-fifo-fix-3baf3cfecf66

Best regards,
-- 
Swark Yang <syang@axiado.com>

