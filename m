Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393504;
	b=eX7FYliYhp/E1mph/Xh1UhOVS7//gTG1Mm55KeJIVvlAgYq8Z5rbvejFp21Bgm1FNWG3
	 4mCpaldwtBqB65HsUC3DC2XiDNSMbZZNQ3y48Hasw+pQ5NrTUGedWEudurDiENkreS2UB
	 2v2eySQ9Gy57UEGrYbfPKTz83cQIAiN7xQirrgjCWJtjX8IEwbOK3oCHarhmExZhucj+i
	 Wrg069lUqu8XjQZzZkZKnZQPV3vti7UNA2DioM3W3bOtn+abLt499ZtER2woKelo2qJI+
	 umvB7pQavJPWBsua0nUj8QZ5ABm/1VmdsV0VOLcKQpPIZjqrF0QMIcygSvp3bnjc9mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393504;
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
	bh=TIVn4+jqKRNCG9KInD09w1LiRjbyqTIqI0exCHk3qHk=;
	b=KFvgauY6C8npKEFB5ffVTuKT360tWesFgSJFT35qhlYkJ5ad98qs5muZAbpgRjYmWof5
	 AggmJtOtOQyKfIbDugTu5xNmJSDwkhtx/q/K12j13qjusD9g21xUHmOntQvQIqoNbEan3
	 H031GBM6iGsbLto1IbVnERe6ueBQ7f1U9xri83DVKpcFSO6k5HewjrmsS2U6Mtwjf1ezW
	 6GyBXRWH1gBeoxpPKmeIsICLUZVgeORUJxFFKIjlvZURQMS+gMf4P2MQoFiKhRbeY7eZW
	 6ZKPvSEPnU8mdJOZ9OHbpfJqN7O3d2Z67zsyRPCMAnN7nv/bOW2d+S6XaVgcehqzowA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GuIdgKSX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.4
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011004.outbound.protection.outlook.com [52.101.125.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4B4606A32C;
	Fri,  4 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GuIdgKSX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNOWYRbUQbbIiPpVCds0Rhaoq6ViY6eCK+MrahMJ4T7sZ9hSyYMoZQcYjCptb8tI97+USLph/S0g9OmHmY3QZdi1hOUgcBz+ZJkLvVlMPhISCr6zYSFsDzJU2UpjwfnWforTrnVWd4ixgOrL3ViME5HrQg3SfVTL8qCBhtdtgPn2TNAWWxLniyDhUKERTDsESONzV9BERlHSYHH2F/fHLGFn/0170gnWmEQxzjqPD1GLFYC9+bLEj5aj/Mbz0WCTyZS4xdFhlMD4uOOuQPGOvDRRFLk+I3XYhM9rYVW+jBX6svwmTuFG4Seg7/pR8anXWu77bfS8EL8s367GSlFkPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TIVn4+jqKRNCG9KInD09w1LiRjbyqTIqI0exCHk3qHk=;
 b=MwkiC60erp0A+V5g3O7jH44HJ3gY9lvFL6w2yt03NNoxBG8M9EyoAGb2ZUkXk8JZ46//uBSUTS8U8sQ+GHn1ZU7weiHqztq7PdVq5tAmhV+QoLbfwn1u7EZbuV8P6l4iJ8mQvOmuHRLbBlZsGZNbWWMouFzbWH0BzO5HWW1WBpRi1NzcYxXaG8KVO5W+48PMHieZL7p1JYJYGxpgYAA/QeIy1NDO89zoIRCT/LVhge5wIHGfLJYiRhEuqmamCHmR+DmI8cVacIHUku+HdsPATWMgIyzVeYguIBHVMfc85yftOGXzP2lyfVpEJ+OHOiSZesrMriVyIZGfyGOy0De0qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TIVn4+jqKRNCG9KInD09w1LiRjbyqTIqI0exCHk3qHk=;
 b=GuIdgKSXkhn8A2dCWQoNGicFrdbQb1XIANS6RvVeCtdzoddirESis02xNJfIkLJrhZGJvPRy/yVkBFJhwtgk5Q/1c6b2xlIFD9qe5/SPWuoIJzczUkj2SvQP8HUA1LR3gKKklWW3SEpFzFXfoJFeJFNTmMUiTWGOG/eywineJwM=
Received: from TY4P286CA0014.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:26d::8)
 by TYCPR01MB7895.jpnprd01.prod.outlook.com (2603:1096:400:184::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:11:39 +0000
Received: from TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d:cafe::32) by TY4P286CA0014.outlook.office365.com
 (2603:1096:405:26d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:11:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005020.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 14:11:39 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (deu-5cg1076prj.diasemi.com [10.24.1.38])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id ED9B33000245;
	Fri,  4 Dec 2026 23:11:36 +0900 (JST)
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
Subject: [PATCH 2/2] i2c: riic: Wait for bus free after bus recovery
Date: Fri,  4 Dec 2026 14:11:29 +0000
Message-ID: <20261204141129.65937-3-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005020:EE_|TYCPR01MB7895:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 742af116-743f-4f6e-65ff-08df52108409
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|11063799006|261009220027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	0aFyTZkhC0o7j8iMD8cIuW6tI9W6ptyfaXKGu0fgUOcLOvdQ6OC5y6Hi6pKdfSPN3El5DEcYakIuhrq7+DisHWJCGzTBljxSJVhJ1fS3Z0EJDuOZQIAuRUQ+sR6FZB/rEF0RQi/kquhDfYf/gyZFWPvwVjZGRltWNJcm2KJ16rgnurSvqcQCFixRGt0RqrONV4K1V8j9ZLuSNHIm1o7xRUxpT68vaoYt7+2E1kJq9kVvI/YwFQq9ODU7XwMkXJHLl6Ctfx3UkAzyxyxCKm2D/wsYMQQTmlG398AlA3KZfW5uIiJ0M9CK+javwtzEDgiOBda1yMjB5hOUTadDjXf1+UDow6GcN7WFXlnzOHWk/zHbXOFv51a4gCPNk89cmfTpLO/ceDbp+p+52mee5Z4f6cF5tuI+Up19hsBIMrlPHbclQXlUL7htW9Ry6AlsB0CSCfHp3GtJcwEIZNZ9tv+AHCC7bKIFixS+coNCM+dqvdD9lL/ro0JceAARnrw38UqiSX1ocsQrNzgVwfsxPOkXPExieNEQNeWBkcvRQkQ8PVRyta30lpqGTfXIJKq+gt/Dk+rQfccbEQWn31n0EeynSu1wwG6kOt0X5+eEaKo1NvKBvC8zHIlt/8venU3LZNwLHjQPfidvl1HUmPpr6IPVUqsmVYmEl/lK9WvSMeMYYjhtJ3cmDwM1sVUC5XKZBBcGzv+K/WhGpwxFoh5+BEOoVg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	P8KJwDaR12wMwWWVqCTFxmO3RauOTkGkn4QWu8VzLRc309QfzoCd6GZdgrBpb1i3WDvEDTYi3XicPfywHR+Xa4s2hTtYXqTkcI4eOasOBFTL4RkUC9reZh+sgwwTUWGZq6Ntyxdrr0SQaVk7g75za1v9eZTpLrJ61m9NtnJSmnZ0mFLtR8Sg/ufosKRKQaiU8wOBbMIuLv6Rjg+CvlcDYNbn2S6IJ+CFpclXYZ2maEV+MF4ZaqNrNB+wDTIVOAQC4AweHLK/yjve/xNsSMq9XMZixgEXXnqE+qjZbG5mMpr+wHIRnV18KWUvZtVJey7f7krF2xVOXuBI13F9lYtXoOOMbSM+DeHNzpyAHYQnL9SDi7O2xrB9IKn9f5eEPztF3aLl+tAOa/xWviNjh2BqFQwfyYFcxw1txHAhzqUF8XrKa07047x5VrkddZlAK1Q/
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:11:39.7549
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 742af116-743f-4f6e-65ff-08df52108409
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7895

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
the bus does not become free.

Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 drivers/i2c/busses/i2c-riic.c | 38 +++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.c
index 5fb32dcd2b30..d263f5861531 100644
--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -145,24 +145,46 @@ static inline void riic_clear_set_bit(struct riic_dev *riic, u8 clear, u8 set, u
 	riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
 }
 
-static int riic_bus_barrier(struct riic_dev *riic)
+static int riic_wait_bus_free(struct riic_dev *riic)
 {
-	int ret;
 	u8 val;
 
+	if (readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
+			       !(val & ICCR2_BBSY), 10,
+			       jiffies_to_usecs(riic->adapter.timeout)))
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
 	/*
 	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
 	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
 	 */
-	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
-				 !(val & ICCR2_BBSY), 10,
-				 jiffies_to_usecs(riic->adapter.timeout));
-	if (ret)
-		return i2c_recover_bus(&riic->adapter);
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

