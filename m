Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393501;
	b=QVKlma9c2zjlwSXULp9yKKU8BgSo7yudIuFwl/wAyoytW4eQqPcyRhvSqsbC3QyMHLyh
	 AzeIOweslgdpYmzJoM/2BWaqhQ+4CCWsX6mb3peP6Slm8yGC4FvChWu61vXU4NlCj0xC/
	 hAO0Cd2Zl35f2Lt5AhG2Z/KPb5KE+W+PiC4ugsZbglbylhbAt6fNZYcDR3yffdTjEbC60
	 X+95f/f/RjLAB2tFMInX248qLenyYvE6idw/UALoFEOolA5dnXh0RCYPCA7TheE39YXp0
	 KesUcTBpg7dz7qKUi3g02uDmB3wRv2HR0Lk1K3Zs/RKdLjnpYey+t60OHg0CEFaswEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393501;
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
	bh=kKYnvDDX6N2lhZFAZyfz5bzR9tGYbEBdK6d79qoD5WQ=;
	b=jYqwfUoq4gsUH4zvjz+TeMAagIEfiqgiIz6EyP26C5p2mi8NxvD42ZRZqrqaaDpHSLCi
	 +rnj0/CGaVlSyAU2LdVzHTC29WXLE2oZbQY0TjyrEHA0vkUt7HkrBwUfVmxKRR9DQtfu4
	 84AvHgofsVyf3OL92JKvHw2hhbLQmuKU7Q23/RbER0euWns/PS06I+0fryYlUEb4mhLWk
	 YKMzJpXAoek9DPpeBEi/+gWO85Fbp+BxDu02rJtnr8Af1APj4jBFI/A0+nySl4UuqbrdN
	 vp/C4dbhpGj/JYRnNV/Rq0P3IGRvF7aH1isDu38+V+MLYNZvm5MTgOEmVfffN/ZnDnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZUi0EmCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010039.outbound.protection.outlook.com [52.101.228.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B93C606A330;
	Fri,  4 Dec 2026 14:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B93C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZUi0EmCV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dlZWTPKYGw0+Nv3DoEChVO1mEawMmhz99hV34DW1K5h7G1I6TyPMxylurAYpdipB8Rnt5TE3l2QaxcTHNoYE9uOY6Gl9NCyjd7oOuecIklVspbK4kYjp8W286vi+JySH04rmSFLVFD6sy8/phk1QBjCiaVgOSex403YJElwKVRtsAC/L1/Jl1vd1cQyMdzyJqyHiwZcp8s2OVdfwdRL0GW11BJqjyowCpFYYFYbm1I2Tz8TdTXGfSBFM6aQViZ8tRRS8G6d6NT42L+awOx+SDxzxMP99Y27jxZ1kGBIEERIYH3aNntcihT3uN8WHJPM3kwGrlz2gIr2Sh26+GP8D4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kKYnvDDX6N2lhZFAZyfz5bzR9tGYbEBdK6d79qoD5WQ=;
 b=eLAMSyjFV1eIkqcIvnY93IZDZ43mfwMJFsOT2IsNkBFxwsEU8WuLb1Iy2Ij+tGxl9EkbUaPvQCCU/f4XuEjNVgfyj31iaXxl+D5xi22gbgZuTfE3riAIRxHCW2hPUKaYORua34p7OOzvhe8oE6w/Ljfe3uBq4zi/nVFnTABRgfGqHl0hUA6gnIJCBQPUhzUvD5SDciWOBAPLvQa5TxO8wdbY9EnRdyQr3V2WfJFpodYHsFxw+IWCijbHeb5jdPtpcra0T/Ytt4sq4jdAXrw9QE5WydSUtDf1YykJ3cbHDISPDb2d/l7EiRyWeKi2FlBpFt50SshqFSNF/c0TQwMV1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kKYnvDDX6N2lhZFAZyfz5bzR9tGYbEBdK6d79qoD5WQ=;
 b=ZUi0EmCVK6FkP0z28kY6qR3zFrPbClrFA2PEWPMTXZpJVpPumXa2CFVu/zQjo7Pvs3ttkZNY88cXc54NI0DBveR2b+r/XYH7tnZrWm7Ht37gmNGG+IJxXD+ZLVS+WCs0gqvZMOtOWiHzOdoGrbNU3tgPQQsZR97CQKGQDLVHG8g=
Received: from TY4P286CA0014.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:26d::8)
 by OS9PR01MB16184.jpnprd01.prod.outlook.com (2603:1096:604:3dd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:11:36 +0000
Received: from TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d:cafe::9a) by TY4P286CA0014.outlook.office365.com
 (2603:1096:405:26d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:11:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005020.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 14:11:36 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (deu-5cg1076prj.diasemi.com [10.24.1.38])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id C0D273000245;
	Fri,  4 Dec 2026 23:11:33 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: chris.brandt@renesas.com,
	andi.shyti@kernel.org
Cc: wsa+renesas@sang-engineering.com,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	andy@kernel.org,
	geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: [PATCH 1/2] i2c: riic: Fix the bus busy poll timeout units
Date: Fri,  4 Dec 2026 14:11:28 +0000
Message-ID: <20261204141129.65937-2-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005020:EE_|OS9PR01MB16184:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: cef2fd94-2440-4555-009c-08df52108225
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	6/YgtjaKDqBAoqp//uAn5Vkt97Zj5jLEQNagtAHRj3ESLNGFYNlEDd5X1nDNDPQS8SWJwVGk0LQLtXn3SkloxNlWQr+3CaYAmnwatcEQrF/lcicO6XExDirdiYuR+Q1X7XfxMPgLeUUFzqNH8OcX7Gk2V6+5f1EWwJjnVEZUXqBvlx4HLtyvWZrJCJ41A0MmyZrfdujQ+B7mFo9bkBAzDLzES7cH6WfRGG7IdZDI+5/A7G4vSh91Yb4oVS+tfAg1nfoBSiQDO898QWWnXGfYpxLo1phjDHJ31nZGI9GFsVlcU22afWdu/GZuo+hgdkc5dWoOChqwCZjFQvPcb+N2E1Y1S6rD8ft6uzGFytjCX1pnq1JfQ0/5pwN3mA5YNer8yTCXVyrYFyH5BmTheyit1Ihcd3bjTGfSxncK61Y2Xticb7PIzTNyVrVImtIkPZwx3f4gYmiK6oPpto9keJARmr3b4aRauVFHuXR9DllLvscblr5mBPGz2WN2jwhJAHU8ARyG1fOmDu9G4ufQTSv3PvXk5c6IbJda15jQNRfm5sr3KFF5k5xKgH20XI9UPD5NIU3ZqzkypHIjlIVubmg3qZHOPQAOsVYWio6TL2AreAphxkg1ljYoVzDSF6zU2fSqhX1cU8I9WuwhTfyFj37S65XuLNsgVnLvnzhOshnkaRwSl+LVdyij8IMENYzRgRHHB4RiulWhF24Vev45Rq0kFw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bGwVrL0WT7RuEfbm5i8JeDdaVSiK/JR53GfFTa6WZu5Vxybr3J5uteRx9P2icNbWx6K3dkVcqyDuimlyGOSJchUyxweyTNETANgRdX9bMNCQan72IOCCPaVSjScAWtwBrmd73Bkia09/em67z+slVlqxXmOMwaSn+qdaeZ7XXMD6Cr/8CTa+5oKMMO+mioC6LXNy/pjzsgYwx4viAmvT5jLeRqsZj3SuMQX0gaYLCopXAwd239OVvGOMFshpiIemiAcbfh/HKO39qLqzIEU938z3dRwRv4C/5Qbyii0qrWFVVzgwZXdZKev8ZK9UOVlPT4PNdPsUaUeowL7iiRTkJq1sKudKNIl29RDAlY8wDwnvXkBKH/87+4KoEZSexKuMD9BcmjEVwHgifiv4HehcGUd2um3IHONzdSroi9gNtS6oUIDbiDy3M+gLU7iSo4iT
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:11:36.5818
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cef2fd94-2440-4555-009c-08df52108225
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16184

The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
expects microseconds. At HZ=250, the default one-second timeout is
interpreted as 250 microseconds. If another master is using the bus, or
a slave is still holding SDA low and is about to release it, the driver
gives up waiting too early and starts a bus recovery it does not need.

Convert the adapter timeout to microseconds before polling BBSY. With
the default timeout, the poll can now wait up to one second before
attempting recovery, including when the bus is genuinely stuck.

Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus availability")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 drivers/i2c/busses/i2c-riic.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.c
index 26b9d608fa28..5fb32dcd2b30 100644
--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -42,6 +42,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -154,7 +155,8 @@ static int riic_bus_barrier(struct riic_dev *riic)
 	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
 	 */
 	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
-				 !(val & ICCR2_BBSY), 10, riic->adapter.timeout);
+				 !(val & ICCR2_BBSY), 10,
+				 jiffies_to_usecs(riic->adapter.timeout));
 	if (ret)
 		return i2c_recover_bus(&riic->adapter);
 
-- 
2.53.0

