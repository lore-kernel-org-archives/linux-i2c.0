Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646028;
	b=AwsbRFvnV0dxK4zKvSET0mKzv0yMoUOXf6ouOiBkhtwn04/e7gtnjSoNxIdHRc6qYSIY
	 JsbSqKR8KfgQIRz3fZzEUFYGw/1/aevl76d+ZeGW+wqzinQ6CtPXqn0eVL9ow8KrC1qOJ
	 V/efzzV3tm7vTAcuiipDBK2wKZTaY9aHKqcnooHRMMmoIqtgL5ZDqbAMoJ3saNGyupEsU
	 AItevzhoAjjC1PufrQ8sZXAgWzOSFVu7Cwi10JK3Vu9qZCDGB++Hh/B0lUDE0VMD5biS/
	 c5LmPXNnaEIW8h2Y4hlCafKW112ZlbN6UHcK3d4OYhIydQyl08ybzEVA/aLi7Fo7kIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646028;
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
	bh=5zjAr03e8M4whwRsglwo2zB6xwq4N6S7Vd+Qa4SrAZU=;
	b=RsNQUlUFyyR/WOKwGkFGi1iK3GZQPmg5WEpRAJd+AxoXSJtncjkvab1ZU8YzoN0wnePN
	 0sR6RZ9L+ECtHcWDPeeZ+5S7ji+HTqbC9IYoEc20eYwpZRXGbi5QnRFOCazMnQiz0vjU4
	 PLqd5KUZDUo3U1YPgihpQ5dzWhQdO7Znpuep83H3IVRyJLuxlxUZNBQTzwdAIsGo/f2M+
	 XYldkrMiGkMtjlpGKO+gX3LPSc93dH2XP/SXDD8J61yNpPlCZ/uMbtXLCoBfx0SwIsSpC
	 V8Jzk/pE2bwk3Cf7h4h6OWaejjwO+EtCHsxSV3eU+eA5KdU64TLafhx01vfQfWVf6/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gcGEx0qE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010026.outbound.protection.outlook.com [52.101.229.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F0D606A332;
	Mon,  7 Dec 2026 12:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F0D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gcGEx0qE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+U8zZapff9qw54mriF7gl1H7jG1eRacq4YT9ktZvgi/8AwM2cJ3ydt8yW1Vc1GFCAJEfVGbjMpdXmWonkMuZj0Krm8THRUPJGvKbTfoeW7qA6fGHlJ47I+nw0nfHU0tU6uNuwWj+umCz0KuSaX4vrHDkpyqNGZ6ZO4CdidlGVbE3NewubHhZbnNNR2I8nA2xkUsPnqJdCxRdqCZTVvdHEsNHm/1Ooh9UTOCjdVjqOC90IFLiZ/BtbYH8B+dEvjMgr71xIqOr+WRQaKYMIjsizqdlY3LQuG9cmshSJYaJzmDKzWAbjZdM/ilyYZI2kXPgWQoLYJ7RpEE8xR+zAeFVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5zjAr03e8M4whwRsglwo2zB6xwq4N6S7Vd+Qa4SrAZU=;
 b=ebJPwE7uU3hAPIA0zthYPk48tdWLrenuS5hjwp947U11XMKqvJyZQaqOCcvLulAGYJRpVgzDrn5KwWkHkn5RcnB50EKhW6Rqz+RsrggGRnu9xdFzRofR2jL0YNR6beRIq1fQptmb7SwTW6YU7brL7fnCA4LQDnywlCbYebOml8EIgrP56JNnFHK2XGQyvj41+zbQv2FPzmf8Vc6MbdmGE5OlSHRx+HPWAK7WqXFKxsNAmkWLzCIlvCVZCGNpP28i/zzfJAXU77TR6Ujog1gpF+Pu6vrK9PTdgBJnY8rEFUe3qAiRFIHfdF8JwCP7xkbFNaCgR02ILQrm6gAe3RmrGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5zjAr03e8M4whwRsglwo2zB6xwq4N6S7Vd+Qa4SrAZU=;
 b=gcGEx0qEj66wQ0umAwViADomvkYVBVF02yVITYwn/dg2/MYlkmOqkr4s9VrHTo0xh9/juytWlswJmuReLPp82bd3L6OwvhF+08xF/NCNXGxvTjpMjjEDNlrQJo5nVxtfbgy9TIn0q/wpNYfpPlb27M9f+I3q+n0jB+sITGwQGx0=
Received: from TY4P286CA0065.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:371::7)
 by TY7PR01MB15388.jpnprd01.prod.outlook.com (2603:1096:405:243::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:20:24 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371:cafe::9a) by TY4P286CA0065.outlook.office365.com
 (2603:1096:405:371::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:20:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 12:20:24 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (gbr-5cg2238q9s.diasemi.com [10.24.0.14])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B90343000240;
	Mon,  7 Dec 2026 21:20:21 +0900 (JST)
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
Subject: [PATCH v2 1/2] i2c: riic: Fix the bus busy poll timeout units
Date: Mon,  7 Dec 2026 12:20:15 +0000
Message-ID: <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|TY7PR01MB15388:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ebbb1c44-ea4e-4f9a-64b2-08df545c78ac
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009220027099003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1G8vSY7CQnivZcW1nVZOVl2bhVm7NtXzJxXWmgeG+dso9qaPEluZtVPsC+gI13A3seWS7uyxgjjsR6ZxeWHVWNoN8M3ZA6D+YsMXniaVzYzaHTuXvQpzJKHiPudNwpD4gy+9wH4EDX5DyRAnn7cM3+bp8t1VfoAXCAVqucBFFSbaeacflpENPMIWFK1CKeca5r2iD7rWjvfKuZwDQgDXq5yGJRH5YtJcKASzs/ErMKR0A+PXg1WqXpOtdV7aBK/NAqZXBwrt3ga+8SOeZlVWMFBKKjg7RS2tl75NWXthvsvxvpNgRF6btilWynkMS+gbPfRMpSQ8HPzEfyon78+aFY8CNpFvY0YdkZNRv6mxM4KCCcHCJxOh/Gy60K+vbBnn5tBbeJKNTELjf7eZfz+l2Y9guUUQ3kavWPJa2d6WnsTYazRXVEZ6n512p2r6bKqRoA45vMATmZhOeHPKLR31HZ12IJQWaW6yDtFTpwQYG3oLhZJorUD3mOhebgRP6IcHxCqwLMbLrXS87b5gui+jbxZKLBOCMIUdGsCTCQu58S9M5/G/+LHMiHVrAcUl4nLvFnHZHPxGtmPUiJ1OEwTBylaNGdr7j5rAgvqKNacemZU86dgP7dIUJ8D3N10hdbt+HYtihmP7+P239Bk0QlmsGACH5DWVXsBq8oIUEjH+08vwVXyskJ9iRibuT8b1kuCwY85AUb2XFKcBqWYXOnwHRA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009220027099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	asyxoPd5CsQDGWHvO9SShJml2uND1UZp6D/X8XKUhj+qqua1NT/cRay1noD+L/BCXEJhLedZShLMYBx0o3t7TymrQ8m5wZQZAfZg9Wg2RUQCKtx/gqMrtvMaiXBNJhvIb20nPx6xEOd86Dlx6ER7kcBstvHZasbiljGeJokOQFXomYeSahTDtE29amfYUAdrQByjiGWEF1Y/lrs5P/Fh8CNevXmJPzteTFhdSb6gq1X9PZzO4HIcscAdvb7jH/99MzN1Rw7xFB8TshQhNO3jcwblGQAEb/UJaUfPpi5fLyJdXyZcKsWD6m+b93Fc0oAHuA68LlGtSNqfmtx1t+Q6p59aKWKF5ucp3MoBHfzMH8979zNrsSnhzvEJIU66dLiQevZryZjQl5pGzbAs/CZ23SOhtkClksvWI0Z+AbSCO4ug4roX/7Gmtv9eh4bQIFvC
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:20:24.7681
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ebbb1c44-ea4e-4f9a-64b2-08df545c78ac
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB15388

The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
expects microseconds. At HZ=250, the default one-second timeout is
interpreted as 250 microseconds. If another master is using the bus, or
a slave is still holding SDA low and is about to release it, the driver
gives up waiting too early and starts a bus recovery it does not need.

Convert the adapter timeout to microseconds before polling BBSY. With
the default timeout, the poll can now wait up to one second before
attempting recovery, including when the bus is genuinely stuck.

As the poll can now run for up to one second, raise the poll interval
from 10 to 100 microseconds, as i2c-rzv2m does. The flag is checked
before the first sleep, so a free bus sees no extra delay.

Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus availability")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 drivers/i2c/busses/i2c-riic.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.c
index 26b9d608fa28..aa5092d10ac1 100644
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
@@ -153,8 +154,9 @@ static int riic_bus_barrier(struct riic_dev *riic)
 	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
 	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
 	 */
-	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
-				 !(val & ICCR2_BBSY), 10, riic->adapter.timeout);
+	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
+				 val, !(val & ICCR2_BBSY),
+				 100, jiffies_to_usecs(riic->adapter.timeout));
 	if (ret)
 		return i2c_recover_bus(&riic->adapter);
 
-- 
2.53.0

