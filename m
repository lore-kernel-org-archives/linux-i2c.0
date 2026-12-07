Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646032;
	b=H8dEoS/sB6PebnRZHMtOYTLl4ZVjx9Cf7g2fDha2FtGC28Tc6IYyliueGBBuNbSENStn
	 B2wqTOLrFlNq/R6lu1EJuwK31Ifv9eOPhqrUA8OPenXxpHCoS+Q6sl7EjudSANiqOaPa+
	 RkPSjsXHvmyfUZe+RGXomiq6duKYFVFXQwigPHLJDc1xB90bRjtOE2rpz26XtR50vpGUc
	 Dt++khpBy1yIi/jfbmpBEhxQNCzWHy7/SWkIkeEZediGaiF9Jv8c2fP2It/8BbX9le5Nt
	 bB7ntvGBTo4EcFXI1EWMln7O39Af1BnPvkgTAWGjyh2agDNBpT1puJuZki3K3J/ZhsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=Id+9g5fPN8jDBUP6che9xyDQ0SgiY7w7w4EVXAsiRuY=;
	b=4y/NPw8LuMp9tTn0/pOXXN19ka9geTo0gxt+tppflPX12vQ91sebHrbDPSXtyL4FzAA6
	 GpAp4PMTtaqkUBXSw3Vz/bAhIsMcGH/af7gR1kIZP0Y+asmQ8BwGGCC/dQsvbiXaYjJgk
	 RC3Rh44q9harueu/C/mLTbQ9ot8bRIc7NNi/r2ZkxkS3wbMkU3g6pwevFSTyayNKx5kgc
	 krnpK+FEaWEiRqwladgm2TB/un61w9glhCY9eTbGG824cGg1huPT7Hs/cMCU8GL85YLaa
	 hZxLTDG+VCztY1tldZinr9e54e0RtZZywI43xnTyqPIeOJpbf10eSEw9OxrxY6fgXfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KOY8VSXB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.50
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010050.outbound.protection.outlook.com [52.101.229.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87398606A332;
	Mon,  7 Dec 2026 12:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87398606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KOY8VSXB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XMP3SPYelmvoJ56BMxqMMjpciCoY1GiqvA9SP6k1ZsMqwqKioyYPMIaRveShW5uRGYO3WlDzdW/+ARZGzyrQxey535ro9HSUNTL81jv2Jbh+9WlgFANIm8QPBDiwA1S/1b8LVVLwDrdYqJA3o5MOSi2oaErwIueHy9IzotHfUlaZ3g91pOUqA8xORfA0fZatBjr94KlMYgRleFY6ItVXHohxspA3iRgA241o0JTCkOee3wTwl/2uA4/113/epTTMzR04Ftr0bL6wS80D2PRjxkeq9pB3s4MKko8I6m26ycRV/FC0H27lgu6JkHJpcvgJ/dzGzA4Jv16I92Qkk1wdoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Id+9g5fPN8jDBUP6che9xyDQ0SgiY7w7w4EVXAsiRuY=;
 b=SCPViRPDBJwAvH7bL+kRMMruiv16M8vRrlOKmuQDFz7SJ8wKr/geuhRwycP4PRi9sN8Xs+D/jUd+wwujpN8rYL18pOeDJ1DMPXw42TmrliwwX4gZ3WHD7M096oV4Y8JxhXdsN3Wng7LcKJtuZMRVhlfdYzQVZR4a2yJ379WtGJgc6MsW90w3y/2k1kh/1ef+xxwmlhDJf9/GjDH9GRsmhzz6vxUu4oDr9tkfhPfGdf0h8gDfxm34GFjOeDDNhlpMG9nmoPaNT+OtK2XmxOEz59rB84OdZbNn5eZTT5ZYUChg9HVYbSLT3FKDPpwzH5tknDGBpCGdMfzJoWbRwE7yLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Id+9g5fPN8jDBUP6che9xyDQ0SgiY7w7w4EVXAsiRuY=;
 b=KOY8VSXBm41hMlDvguEBc/A0yuPc9udFdl/neucKL8BpHaYvAv4AoB/vTUP8laS+yyPxr2upHmFa0i4tDU0tqgp3F0+6miHpeavkYOkE6SqVCzALsNs38+2FgOQGrR1GbNjbHoT+uxg+ekHjB+wHM6ebra1fkjVl7Klx/2trtB4=
Received: from OS0P286CA0097.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:b1::12)
 by TY4PR01MB14434.jpnprd01.prod.outlook.com (2603:1096:405:23c::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:20:28 +0000
Received: from OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:b1:cafe::85) by OS0P286CA0097.outlook.office365.com
 (2603:1096:604:b1::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:20:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D213.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 12:20:28 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (gbr-5cg2238q9s.diasemi.com [10.24.0.14])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 243C63000240;
	Mon,  7 Dec 2026 21:20:24 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: chris.brandt@renesas.com,
	andi.shyti@kernel.org
Cc: wsa+renesas@sang-engineering.com,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
Date: Mon,  7 Dec 2026 12:20:16 +0000
Message-ID: <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D213:EE_|TY4PR01MB14434:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a2838f21-f370-47d4-48be-08df545c7ad6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223327099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	qWxxl3ToZMDBqrOLjv4VMdDBsRKKGUurrVinLlv0GhcToSndSFbhsR8YoR9KSyvIQ/GKQTz8NgihWS2esy4Ip1VTWE/PjY6g8PF5vvVSCS274rYDMVeybxww93aonzI2BtyOVrHH6yJ4jpjYDfPsx0894he17ofLpIeBLxsioIslndSoHAFbvbIoODQcwo+/qbbnhEgj/HGpl92fQp/ClkwX6/5bL+59v9m6iV4aEpwiwJzn9GpL9L+pcV+4lNfAxQOZ7BNVsJZd/e6rWhtKuU8LaMVrPS5GN2RZlh7ilcMG4OyaVc2s7yThSAW+oe2gikee8syQT/zLQOlj/wP1fTxwSSrUmiJvoQd14ZdgVolVMU6q82Mj2U4pwVFmKZspLN1Cyqrb/vaWqeiH5WHyX7vc4Ga8yhZtddLZItADafOnH8ZTlcg/miNihyRgaKsP5A0eMWCN+vgpknQuKdNEhPFaIF4DSzZ5b1gsvnHFgwKicREuUaofpkPq2I/OY1jLNjAIuknqXX+x1wUyMumzb1scbGHctPvtFPUP8dGR/7wZr1FYd7TPodXRVcBicUhoaXEtBMTv2ciSahUtyfLkYIPTeP0wurlY/IfACaKa7fKYqFp/OFx0r4MRgcrZ3OBE7vxZvKJyc1LcIWhdm4SBs9utxSC6Uo3/JNgSUEekyoGg4ziEUxo7I20xdGzzjtCizlX9pONX2wsOI+NctAlIOg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ai/Wau54iwGkrc28hlXqe702sz0NXw+WXCVaraO4VnmP10Zn1Qcx565nyfUGgOsUr0SUoR6eq/SQuY0j8Dge2c7IWd0J+Y1+3BHqk2cXAy0YMYrShkZbHm7ScOr+mJHTTPPzvRYRPm3GYhKX4xbpZQ4xEIwKdOscF+kHm73Ub+ECkgfZeO+/qUoiAJv56bBCShwFy/puGVkNgVcXrCDAIRiF6O4sai+C7j0lUuRk3L4nwthvOI/scrb6wbYnoVsAvpZfaZaueXnyf6CFiht+bLi2rPR//a7nDMIRJlltVCGVpFBK9/msCFAoN1r1rNHnBAsafo0CXQdhNoq2upw5Vq3uk28W+IeaRKero6DNOwtz+QgRHQ9YzeIzZ4vsrRDDosMEDuLg/rv0qBOFlOB0QpBmmKkW9j4N1Oy+ve5tKoyXbX33xFqMeUK5OZNYMM3N
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:20:28.3846
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2838f21-f370-47d4-48be-08df545c7ad6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14434

riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
STOP condition, but the controller clears ICCR2.BBSY only after the bus
free time has passed since that STOP. The hardware manual says ST must
be set only when BBSY is 0, otherwise arbitration may be lost.

This is what happens after a recovery from a slave holding SDA low. ST
is set while BBSY is still 1, the controller loses arbitration
(ICSR2.AL set), drops the start request and BBSY stays set even though
the bus is idle. As the arbitration lost interrupt is not enabled, the
transfer just times out with -ETIMEDOUT. Every following transfer sees
BBSY set, runs the recovery again and hits the same problem, so the bus
stays unusable until the controller is reset.

Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
before the transfer and after a successful recovery. Return -EBUSY if
the bus does not become free, as described in
Documentation/i2c/fault-codes.rst.

Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 drivers/i2c/busses/i2c-riic.c | 42 +++++++++++++++++++++++++++++------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.c
index aa5092d10ac1..69526e46f91d 100644
--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -145,24 +145,52 @@ static inline void riic_clear_set_bit(struct riic_dev *riic, u8 clear, u8 set, u
 	riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
 }
 
-static int riic_bus_barrier(struct riic_dev *riic)
+static int riic_wait_bus_free(struct riic_dev *riic)
 {
 	int ret;
 	u8 val;
 
-	/*
-	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
-	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
-	 */
 	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
 				 val, !(val & ICCR2_BBSY),
 				 100, jiffies_to_usecs(riic->adapter.timeout));
 	if (ret)
-		return i2c_recover_bus(&riic->adapter);
+		/*
+		 * BBSY is still set, so the bus is in use. Report -EBUSY
+		 * rather than -ETIMEDOUT, see i2c/fault-codes.rst.
+		 */
+		return -EBUSY;
+
+	return 0;
+}
+
+static int riic_recover_bus(struct riic_dev *riic)
+{
+	int ret;
+
+	ret = i2c_recover_bus(&riic->adapter);
+	if (ret)
+		return ret;
+
+	/*
+	 * Recovery ends with a STOP condition, but BBSY is only cleared after
+	 * the bus free time. Setting ST while BBSY is still set makes the
+	 * controller lose arbitration and leaves BBSY set, so wait for it.
+	 */
+	return riic_wait_bus_free(riic);
+}
+
+static int riic_bus_barrier(struct riic_dev *riic)
+{
+	/*
+	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
+	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
+	 */
+	if (riic_wait_bus_free(riic))
+		return riic_recover_bus(riic);
 
 	if ((riic_readb(riic, RIIC_ICCR1) & (ICCR1_SDAI | ICCR1_SCLI)) !=
 	     (ICCR1_SDAI | ICCR1_SCLI))
-		return i2c_recover_bus(&riic->adapter);
+		return riic_recover_bus(riic);
 
 	return 0;
 }
-- 
2.53.0

