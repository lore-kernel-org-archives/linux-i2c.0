Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635520;
	b=ppRvHdKR/X3jpzmjl1wYPi8K9zI3Dch6gfA+aC1rHuE5NDfjRMstaF6lidxwAArkw/zT
	 AZk0Gveq2n8wkfoEzHf9kIgoWzPdyfhvslxq6gcGffI3YQc7OBgIBS0xC5tHR5dUBt/UB
	 WrEG9fFa/pnTU6nxgoia6k6lb3whBxZrYmsc0p48GNz4l0wDoqWP6AkZwoiNmw6DYESfe
	 AjHAHk7DirtoLth4N1kYDDkfDWLZM0tDeq+M000rrN2XV4Wkk8412enVSd8SSO4SFMryu
	 G49RDtVtVZOADvB2Cs/SNUIVIAoWOoPBtHvxC66xyWIzMWVaEesWKtFOWDcdBcmor0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635520;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7gj1vwuimHuOYoSBpwe5N0Uqpwq73Elm9KyuSXgYttE=;
	b=2lOlEJl6zFoVTiA2GTMPGY2+6QhlfQ4wYSjuWQrktFjvw23UkVypT+5bDl/vTNC6HzcK
	 0UkW/rlcJBVLicFhXV5A/O3yZEafJy15PeVnda+HBDlHf/2e49Nvwg4xNHnarh9Cbzd5L
	 Df/Rxv+n5VYuH43jrh6mG5A6WVL37WFC0UBr2OOX4V20zLXdxXumtdU7mhnEBE+3kMNRp
	 cckK6+fveDKcZJ1ddCUrThKjgHLIhAV5Y/m5OUzWCbw1u4pP6KAo8Ezl34lAbj7mbIaSK
	 DnzpGegnvBijgRiRXdRlWdCoDHbEQqTvhsTP1YRIxeO1uIcNIoCy0a5ES0gRkJhAXFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E8GC54bn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013056.outbound.protection.outlook.com [40.93.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51292606A31D;
	Mon,  7 Dec 2026 09:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51292606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E8GC54bn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xY+Auv7VagxeMLafZABdj2VVyrWHra7XNfiyMLrMbx2PEdjuMeolQu1qv6v35aYXWlvcZpdO92I2HPzmSnOx/Z7k1x7DAni2ENhSsj2QQpxQTQ4watveP68VnvK3c6L0OqGmnsHX5bU013fq6zqkXUYVaz6RLB+bw9/9I3K2uiEP4nrpMwBzmvLep/ijSvNIry6ipxBkzN078FDv+ZKyATQEFLMnAva5qiZZp0jRRmUzcZglgLhsy0nS+6W/diI3iSm3nISffk6hNt/PiM/RIasIuc94tEewJCQGiueDfqZVvH/aU5YEqCRFgAWZgkBzSbbtKSlcCtWDGzFAWLAt2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7gj1vwuimHuOYoSBpwe5N0Uqpwq73Elm9KyuSXgYttE=;
 b=HOTAnqSDE1jOUTzCE/MdgjlQKfJ70bLGbIIFOPmozx7oy0S6YUWAPQmzhNT0k4KyLX0z62EFtg0jlEFQrSXHZcwPIN/zuAcqb6K1bNK426BJHW8PV9d4eA+GPVaHA3t31tDGBO43iUZTeQPJmcYByiDhDEgG9H4eL6nc2LSGPdkXTMjnVG0+4f8ctXoh9za0m5/goh7JnPlRv4ugliZPg+fCixArLUeaZeeLs64polEOnO8EXH/+IZypjjjIYm1iYB4yCAsIc5+ZHaYgYG5CdxkXI9itwmmoJbEAzy0y9qavkVcYs70PiOV8xNd98R8CKFXjzyZkoLeCssN3haBDAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7gj1vwuimHuOYoSBpwe5N0Uqpwq73Elm9KyuSXgYttE=;
 b=E8GC54bnmXbhVht3BPukoFolgD0gGhhOJ3FD/20LgMLlbSqIfG3V+/h7E+bK7Z0atOp6GLl5E6IW7Mizn/kGIlcbbM/J4lVavXg5Z4VeYkTJ8XgYUy8D5eSjNt8KHkitr5UGH5FXkFE+V71KcqegdnNxR8AJYnAtpfFFV9dIl5U=
Received: from PH8P222CA0013.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::15)
 by SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:25:15 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:510:2d7:cafe::e) by PH8P222CA0013.outlook.office365.com
 (2603:10b6:510:2d7::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:25:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 09:25:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:25:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:25:02 -0600
Received: from xhdvtandra50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 03:24:59 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Date: Mon, 7 Dec 2026 14:54:51 +0530
Subject: [PATCH RESEND v2] i2c: xiic: Rework dynamic-mode RX FIFO drain in
 xiic_read_rx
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261207-xiic-resend-v2-v2-1-322c854dba49@amd.com>
X-B4-Tracking: v=1; b=H4sIAGJ7FmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3YrMzGTdotTi1LwU3TIjXQNDYwPLtFSTpCSTRCWgpoKi1LTMCrC
 B0UpBrsGufi5KsRDx4tKkrNTkEpBpSrW1AFoD0Kp6AAAA
X-Change-ID: 20261207-xiic-resend-v2-01309fe4bb4a
To: <shubhrajyoti.datta@amd.com>
CC: <git@amd.com>, Vasantha Likitha T <vasanthalikitha.tandra@amd.com>, Michal
 Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	=?utf-8?q?Richard_R=C3=B6jfors?= <richard.rojfors@pelagicore.com>, Ben Dooks
	<ben-linux@fluff.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-i2c@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|SN7PR12MB6862:EE_
X-MS-Office365-Filtering-Correlation-Id: 02645755-b7e5-4af6-6c3d-08df5444003b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261009223327099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MwkLTEw+p4QPrQRTZakB3YfVjTKTWB79i8ZtONgt+nQUHGUxyjQytUsw3v7odrlQITGV2cDwlgKTePEZMyv7y2Vays7HpIQGQBuzl56qGpRvui6A5Z4D/sqQ3KQsuSK4qqWjQk9XgG+TjVGjaug2PIlwrII+p98VMEsuUqEQN2ayL2jz4CbUDfasv8T5RyZHBnmeqNxVO/r871G3YzMvZqjJOTUfNFEs8zbX/L2AQyuQ3qtsVpnfoFCyVSLkjs9km5/hjapWPkkaLl/M4koxW5hT1OwadGSMufw+6y/1/s/ROS49/wQbVXyFdtRgfOUs7yhqgeUodCMk1uzzUKHWE0uf3QkMaVPQRHvkr3RtwhJ9wU6c/JntauNVap7MoV0j3grl12n1HTtBaTsh/iuzF+yJzMk2tuoJQpXmoAEJmMfxn1ZQ0EMR0f0M7XfRcByaesRUP/YyqFHAtLS++gO2E+qZ4BkNXcTs7k78FEqFZFPfXjwUbxFDfE0+qxsOhkft80i+aFSyEkJW2/tg5MB9DkD6gIyQZeKhSjL+FVt8MVi20MFIxcRtu/Kyn4dyU49+mZd30XK2q0jW5Y9IqCmi6tOjAbmLCy2lNeTCCg1GmWbOSTjoVGKjJI6k3AWp7mwQ5fqx4yLQNjcPNklaL4ouZpF04JsUTPGxP0v9fr/huLLxwoGlwHv/T9kzeCyy6lQCcNjBK4LdMVQ6zzCigG10gA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5iftx2R1Jnj0YitN78B1qqBE/HLsxjLjKHGEqgZ74JmrPjhNKrEUgkSN37di60L5EPu5meV6cRwaH6J3fz1qm8ngmz9YPeOO/HNm3/yCs2fTW/Pi+FsJ62qbuSNkJ97v9ckANkq9TGFS+HZWObJKhCxND66H8TPQabh3Vws7XeBq0Zp042UOjYud4dgtWvtQmzeod6VxnhSyy5R7O+68YTMQMKe94LfB+86EAoHsCl8M3T85Fo/JuRQxi/+FaT6fmfoDUXogIjQ7CPVh7a5U5ev9qno/y6PC40YnS6vS4UsPu/dBLYtXohM5IYe5WXDD7Z5N93B7/rCzEjZpFI8ntk/hTVokAmiX9HZyzxFI4zwqQsxiIQkW8zt4j+iG9e58gqo+DqHaVtOhHsgv3tX2OZ5vXDx+TbovtOLHSzBwUV/ITbU2vX0WpsUg2Drk+MJI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:25:14.7492
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02645755-b7e5-4af6-6c3d-08df5444003b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6862

From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Programming the RFD (RX FIFO depth) threshold at runtime causes a
spurious SCL clock pulse which results in the STOP condition being
missed.

Fix this by programming RFD once, when the receive transfer starts, and
handling the final-byte sequencing in software: select how many bytes to
drain from the RX FIFO on each RX_FULL interrupt instead of
reprogramming RFD after every read.

RX_FULL is then always raised at the same threshold. When fewer bytes
remain to be received after the current FIFO contents are accounted for,
drain only that remaining count and retain the other bytes in the FIFO.
The retained bytes together with the bytes still arriving restore the
FIFO occupancy to the fixed threshold. Otherwise, drain the FIFO
completely.

Fixes: e1d5b6598cdc ("i2c: Add support for Xilinx XPS IIC Bus Interface")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Co-developed-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
Programming the RFD (RX FIFO depth) threshold at runtime causes a
spurious SCL clock pulse which results in the STOP condition being
missed.

Fix this by programming RFD once, when the receive transfer starts, and
handling the final-byte sequencing in software: select how many bytes to
drain from the RX FIFO on each RX_FULL interrupt instead of
reprogramming RFD after every read.

RX_FULL is then always raised at the same threshold. When fewer bytes
remain to be received after the current FIFO contents are accounted for,
drain only that remaining count and retain the other bytes in the FIFO.
The retained bytes together with the bytes still arriving restore the
FIFO occupancy to the fixed threshold. Otherwise, drain the FIFO
completely.
---
Changes in v2:
- Updated commit message and Fixes tag
- Removed dead code
- Reused cached rx_space
- Improved comment wording
---
To: Michal Simek <michal.simek@amd.com>
To: Andi Shyti <andi.shyti@kernel.org>
To: Richard Röjfors <richard.rojfors@pelagicore.com>
To: Ben Dooks <ben-linux@fluff.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: git@amd.com
Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
 drivers/i2c/busses/i2c-xiic.c | 39 +++++++++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index ab7916745ad3..28e8dd258f11 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -602,7 +602,8 @@ static void xiic_smbus_trim_len(struct xiic_i2c *i2c)
 static void xiic_read_rx(struct xiic_i2c *i2c)
 {
 	u8 bytes_in_fifo, cr = 0, bytes_to_read = 0;
-	u32 bytes_rem = 0;
+	u32 bytes_rem;
+	u32 rx_space;
 	int i;
 
 	bytes_in_fifo = xiic_getreg8(i2c, XIIC_RFO_REG_OFFSET) + 1;
@@ -614,13 +615,32 @@ static void xiic_read_rx(struct xiic_i2c *i2c)
 			xiic_getreg8(i2c, XIIC_SR_REG_OFFSET),
 			xiic_getreg8(i2c, XIIC_CR_REG_OFFSET));
 
-	if (bytes_in_fifo > xiic_rx_space(i2c))
-		bytes_in_fifo = xiic_rx_space(i2c);
+	rx_space = xiic_rx_space(i2c);
+
+	/* Do not read more bytes than are still expected for this message */
+	if (bytes_in_fifo > rx_space)
+		bytes_in_fifo = rx_space;
 
 	bytes_to_read = bytes_in_fifo;
 
-	if (!i2c->dynamic) {
-		bytes_rem = xiic_rx_space(i2c) - bytes_in_fifo;
+	if (i2c->dynamic) {
+		/*
+		 * RFD is set by xiic_start_recv() and must not be changed during
+		 * a transfer, because reprogramming it may generate a spurious
+		 * SCL pulse and cause the STOP condition to be missed.
+		 */
+		bytes_rem = rx_space - bytes_in_fifo;
+
+		/*
+		 * If fewer bytes remain to arrive than are currently in the FIFO,
+		 * drain only that remaining count. The retained FIFO bytes together
+		 * with the bytes still arriving restore the FIFO occupancy to the
+		 * fixed threshold. Otherwise, drain the FIFO completely.
+		 */
+		if (bytes_rem && bytes_rem < bytes_in_fifo)
+			bytes_to_read = bytes_rem;
+	} else {
+		bytes_rem = rx_space - bytes_in_fifo;
 
 		/* Set msg length if smbus_block_read */
 		if (i2c->rx_msg->flags & I2C_M_RECV_LEN) {
@@ -660,15 +680,6 @@ static void xiic_read_rx(struct xiic_i2c *i2c)
 		i2c->rx_msg->buf[i2c->rx_pos++] =
 			xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
 	}
-
-	if (i2c->dynamic) {
-		u8 bytes;
-
-		/* Receive remaining bytes if less than fifo depth */
-		bytes = min_t(u8, xiic_rx_space(i2c), IIC_RX_FIFO_DEPTH);
-		bytes--;
-		xiic_setreg8(i2c, XIIC_RFD_REG_OFFSET, bytes);
-	}
 }
 
 static bool xiic_error_check(struct xiic_i2c *i2c)

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261207-xiic-resend-v2-01309fe4bb4a

Best regards,
--  
Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

