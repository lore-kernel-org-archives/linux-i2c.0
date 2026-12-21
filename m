Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842131;
	b=HquZQuIkXHfO7ig3pZwyOuaTbqKV1syJfe67laD7serSbC5I4zK7UCSiAtUCga7TGPEF
	 1j5mfVx19mXweMuk6X2moC3nF2wjKx+KxB22aAcABxi/0/pd8oHav/OT5sHpI9V1bIA6M
	 njNgHlhH0vTUpIJZAn5fPUvY31LtT145kLPPr+KH9b6ifgdyihjxaB2FHBe/xnfo0nx85
	 WNkoOta9Z4jRc2awl3TVhS8K3PcUylwXdvGu5QDKv2m5IsVN7gz8K/E05Ek9wbuJgyxf+
	 5gY/XkEln8w+Eogi8MmY0PHDP+XN2AVStYl0Ni5DYDiKUv8XeupS1MxadGA7lR9IhBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=gyq/T6KuUrGRFRajoOs/yvEwZ3XyB6cqLd0O6VsJ8A4=;
	b=AWu7xCikRhslGFzidvMO0e+Gf0g9GBwsi5d82fO5g+/s+EpG9U7IeFgASH20EBnuQ0Ff
	 vbg/ZlV0a/2nQvuwMVaO8DgbDG88mN4+B+A53L/PGg6m8AwXkw4fMLHOh6dGIQnDVHIGp
	 Lo3wlvfUDododTnwU6iB7U9XC2A1v7cPJapKOa9J6q8BRJ35eg493F92aeIwAcUkxyHtz
	 tAHKNHFh+HuXFlr9nMDJCo9gwK0JozVU9drSxdHhfxaCYwICXKdfItUVjigVMaLKckuvd
	 bwrF8KarO3DDY6hN14HRx6dN6MPkOL9hedcIK4JWMug5tfqmo4om2CHsU3G3vl8kpsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=kNgrgl1q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.47
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011047.outbound.protection.outlook.com [52.101.52.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57BA606A31A;
	Mon, 21 Dec 2026 08:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=kNgrgl1q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gnQbtCE/bAxUAO8AgOy1o9RshQfk692e7tb1uDIKdFJuMSluuq/dCsCR4B4HYUBDrIxyPRajnVT6ueH68iwJfA7bM7S/W9wgpmEI1jb25IX57IdDquiFULeOtRruiJ/G3rptm5F8QJcQk8w6VvuNbLQRIuBKJqnI0A4klrZq85f8Gt/j9FYdB3cCc4b02mzF6iuYos8igdHDOVRTcwtXrnRNYVgArFZXag0yiEkG/eJmPLFfSmdrWZWataILyTGKOYSKKXX7m9paPdU1eq7XI48UodTysOeobXqXCTuxCivcylGRCrauDSc8ztjrAJHgZxnEkv8FJ9bK9vYEJPBNCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gyq/T6KuUrGRFRajoOs/yvEwZ3XyB6cqLd0O6VsJ8A4=;
 b=A9Ptv6R+l4KSH10qP/nYmNa86C/Z+pENyKANagV6fdiDd60L9EQUewiYsnAblWushC5k8ZnsNw1lcBttpMcvsU8lVLZv3RhJlaxtzMAxhjl+B2pWAWSD8bNuQWUTnQEu9jRec1m5taSWANeLcJdXdlgHaXONFBQZGzdbZmGfGwJFuaElAGfvFA2BU5aAuFNmqVKFzQVa2/vmWEc7KBcDrVoIhrEPi/0alBXH83L91qAo5FekaDuhuCjuiXWNLyZCVHibzeDL2gtWZYdyipV4Cs+aQL5P+6vOX2TLxqNoXpu/xQmfQdAnnM5eV8DIo6jr83xjpwU0dfE7Z6oc4O4aUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 69.31.5.41) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=jabil.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=jabil.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gyq/T6KuUrGRFRajoOs/yvEwZ3XyB6cqLd0O6VsJ8A4=;
 b=kNgrgl1qMmMwLeLp5JvivH9dVNqpYoDiHO/tCS3UaBRy+PSTmJFDj1rmH6baStzMCP4+j1yvTq+tW4hEhkm0AhSL+e4mjX8mGoGhOOOynTQGlu1CPUxPBZ/Sx+rdYRqBSsi9Yc5CtdethrbQ+kLEr2fAfj8eZCo7R/k1iU3He4/92NVX7/MrhwjShia8ORi11/kzcCZHW9BVwkXeVQF0Rm9H2neoU6nmLXJbwW7hTlUWrv0HD/N+F5qKG/42sxVHyMjIeFE36g6FvAAla9YnzP2zNXKD0N1fq2HX50V0CmAxOMb82bSC3jnyLWGB9eOm0UUokRTUKS7z65SgPytDIg==
Received: from BN0PR08CA0004.namprd08.prod.outlook.com (2603:10b6:408:142::22)
 by SA0PR02MB340043.namprd02.prod.outlook.com (2603:10b6:806:af::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:35:25 +0000
Received: from BN1PEPF00018072.namprd04.prod.outlook.com
 (2603:10b6:408:142:cafe::6f) by BN0PR08CA0004.outlook.office365.com
 (2603:10b6:408:142::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:35:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 69.31.5.41) smtp.mailfrom=jabil.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=jabil.com;
Received-SPF: Pass (protection.outlook.com: domain of jabil.com designates
 69.31.5.41 as permitted sender) receiver=protection.outlook.com;
 client-ip=69.31.5.41; helo=jabil.com; pr=C
Received: from jabil.com (69.31.5.41) by
 BN1PEPF00018072.mail.protection.outlook.com (10.167.245.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:35:24 +0000
Received: from USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.49; Mon, 21 Dec 2026 03:35:14 -0500
Received: from 0BMCAMI.corp.JABIL.ORG (10.11.27.252) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server id
 15.2.2562.49 via Frontend Transport; Mon, 21 Dec 2026 03:35:10 -0500
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: <netdev@vger.kernel.org>, Jeremy Kerr <jk@codeconstruct.com.au>, Matt
 Johnston <matt@codeconstruct.com.au>, Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, <linux-i2c@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v7] mctp i2c: add sysfs control for mux child netdevs
Date: Mon, 21 Dec 2026 16:35:08 +0800
Message-ID: <20261221083509.162474-1-kenny_hsieh@jabil.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018072:EE_|SA0PR02MB340043:EE_
X-MS-Office365-Filtering-Correlation-Id: 85546733-eda3-42b0-6cad-08df5f3d5bca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|11063799006|5023799004|13003099007|18002099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t0QLw8awFzbdaNCbTCrTr2xje8pSpIerq+GboLUDF8MnLvvSX9KtwbFp2cIbvEH1m8HibxA7pdnFEvnJCRF/JhcpKW5ROCTchpYshM2eRmA5UcfXC3gZQPEmqsq3qtxcCsyu+6hszqN2bJRnRXth08hjMZlguP1xcTaa77JRDVuXJD7036uH7re0xJc6puLhIAHn7Xold/EQXgeLOf2LRO3anyJxAHCub+lLYrWKdBQuGopmGq0W9My+27/R6cUidettZ+DTe+KSEpuBQpHaA3iMeJTqKXBLA7jgZxOsna93NAKE47deDUp0f3D4mnaPv3q9ECC24QMeEbqdEJoD+MV65j8wKAFq2EOexSS5AHx2444/3FlOc9KSyEvgXb8S8mLfBnXiLXACr4eQlG0QWHrj2OxNEYpxmxmx7kspmPylg0tSqOl0ICAuWl3tS2Vb9RD4yGqFRa3QDSbcZQZFGo7Oh0NVisJ1xss7byou2nXKr1ZPtg3n+Z/HTIwNe+kmCzNW6fBaV6kuB9RAdfBf5lArkgwnDjnZpm3yPPtdoGtVeoqhjVk8pN8QDAEVRc6k3y0hd7y5UjDDce++CpDLRl/1vDH1oOKlpW+IZa6TNnC8BgpGAh/XrVQ6XNX42DuP9dFlItzDnhGN7jzjeoiedA==
X-Forefront-Antispam-Report:
	CIP:69.31.5.41;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:jabil.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(5023799004)(13003099007)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cCp8tjydgEAkOuJyyziGQ3BwQhICsT5oEw0xb2wPgwyjQpN3RP5GzerrJAKE0z5N/PftaeCyIo1EP08ekxydfsPW2wcwNt/BmmvxwmFFoPhnu9MRIiE0hA2zNTfV3q3Gqnc3zgTh1oJ+ao5WlIov6aQb06xO/MAt3tdCgLtaxf/lLBLZyBmGzyxFogUowBTr+tPgeSSegswImQDFvm/LGK71Y1pkCseL8/vL6EF5z6pNudZ348kFeZL/zj8Oz0uaqP2Dzt8m27oAsvysxio8PI73NAzC8NqjBnx7g8BNOIvRC7wlTOHQcLX3mXfL9g2RGShhJmNtRZNqRmUq4OeL63A5wg14EjHOj8JcjV6sFfkEPHJAkAHJRxfhfP6GyUdz4bpy7eLEBUhCyNWfKlbiEHTa1/box4UEd4s56+9mv/VX5dapUfmpDv8MHtgtmOqX
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:35:24.7328
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 85546733-eda3-42b0-6cad-08df5f3d5bca
X-MS-Exchange-CrossTenant-Id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bc876b21-f134-4c12-a265-8ed26b7f0f3b;Ip=[69.31.5.41];Helo=[jabil.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018072.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB340043

An MCTP netdev is created for an I2C bus, root or mux channel, that
carries the "mctp-controller" devicetree property. A mux created at
runtime through the I2C sysfs interface has no devicetree node, and
neither do its channels, so they can never get a netdev.

This matters when the mux topology is only known at runtime. A BMC
that ships one firmware image across several chassis cannot describe
every chassis's mux tree in its devicetree, so userspace creates the
muxes it finds over I2C sysfs instead.

Add two write-only attributes to the mctp-i2c-controller device:

  echo i2c-30 > /sys/bus/i2c/devices/9-1010/add_mctp_controller
  echo i2c-30 > /sys/bus/i2c/devices/9-1010/remove_mctp_controller

Writing the name of a bus in the controller's mux tree creates or
removes the netdev for that bus. The netdev is created in the writer's
network namespace, and a remove finds it in any namespace.

The attributes belong to the driver, through dev_groups, so they exist
only while the controller is bound. Netdevs added through them are
removed on unbind and are not restored on rebind. The devicetree
property keeps working, and both can be used on the same mux tree.

mctp_i2c_add_netdev() now skips an adapter that already has a netdev.
An adapter can be reached twice: by the probe walk and then by its own
add notifier, or by a sysfs write that lands before that notifier.
The notifier also handles BUS_NOTIFY_REMOVED_DEVICE, since the probe
walk or a sysfs write can add a netdev after BUS_NOTIFY_DEL_DEVICE.
Both changes also close races between the probe walk and the notifier
that predate this patch.
The notifier also checks every controller on an adapter's root, not
just the first, since two controllers can share a root.
The notifier is also registered before the driver and removed after
it, so it is in place while the attributes exist.

A write requires CAP_NET_ADMIN in the initial user namespace, as for
mctp-serial, since the netdev is for a physical bus.

Tested on an AST2700 BMC with a two-level mux tree: add and remove on
a channel without the devicetree property, unbind and bind of the
controller, and a loop of both while MCTP traffic runs on the channel.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
---
v7:
  - Added "on this controller" for EEXIST and ENODEV in the ABI doc,
    since the checks are per controller. Found by Sashiko.
  - Described the notifier and driver registration order in the commit
    message, as Sashiko asked.

v6:
  - Check every controller on the root when an adapter goes away, not
    just the first, so a netdev owned by a second controller on the
    same root is removed too. Found by Sashiko.
  - Register the bus notifier before the driver and unregister it
    after, so it is in place while the attributes exist. Found by
    Sashiko.

v5:
  - Said in the commit message that the duplicate check and the
    REMOVED_DEVICE case also close existing probe walk races, as
    Sashiko pointed out.
  - Documented the netns in the ABI doc and the commit message.
  - Rebased on net-next, which now has the double free fix,
    c502311f8d57 ("mctp i2c: fix double free of midev on netdev
    register failure").

v4:
  - Check CAP_NET_ADMIN with capable() instead of in the writer's own
    netns, as Sashiko pointed out. Any task can get CAP_NET_ADMIN in a
    netns it creates, which made the old check no gate at all.
  - Fixed the commit message on where a duplicate add comes from, and
    explained BUS_NOTIFY_REMOVED_DEVICE in it.
  - Listed EPERM, EINVAL and the second ENODEV case in the ABI doc.

v3:
  - Moved the attributes to the mctp-i2c-controller device, as Matt
    suggested. The driver core handles their lifetime now, so the
    tracking list and the races Sashiko found with it are gone.
  - Repeated add returns -EEXIST, remove with no netdev returns -ENODEV,
    per Matt.
  - Also remove on BUS_NOTIFY_REMOVED_DEVICE, so a write racing an
    adapter delete can't leave a netdev behind.
  - Dropped the stored netns, since get_net() kept it alive while the
    controller was bound. The netdev goes in the writer's netns now.
  - Dropped the midev = NULL change, the double free is fixed separately:
    https://lore.kernel.org/netdev/20261118090515.3390034-1-kenny_hsieh@jabil.com/
  - Rewrote the ABI doc, rebased on current net-next.

v6: https://lore.kernel.org/netdev/20261214043546.922299-1-kenny_hsieh@jabil.com/
v5: https://lore.kernel.org/netdev/20261208023659.2221949-1-kenny_hsieh@jabil.com/
v4: https://lore.kernel.org/netdev/20261125025411.986998-1-kenny_hsieh@jabil.com/
v3: https://lore.kernel.org/netdev/20261118100231.3827609-1-kenny_hsieh@jabil.com/
v2: https://lore.kernel.org/netdev/20261015081341.1262695-1-kenny_hsieh@jabil.com/
v1: https://lore.kernel.org/netdev/20261002073156.759005-1-kenny_hsieh@jabil.com/

 .../ABI/testing/sysfs-bus-i2c-devices-mctp    |  31 +++++
 MAINTAINERS                                   |   1 +
 drivers/net/mctp/mctp-i2c.c                   | 124 +++++++++++++++---
 3 files changed, 138 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp

diff --git a/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
new file mode 100644
index 00000000000000..eab8ed8681107e
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
@@ -0,0 +1,31 @@
+What:		/sys/bus/i2c/devices/<bus>-<addr>/add_mctp_controller
+What:		/sys/bus/i2c/devices/<bus>-<addr>/remove_mctp_controller
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Kenny Hsieh <kenny_hsieh@jabil.com>
+Description:
+		Write-only, on each bound mctp-i2c-controller device.
+
+		Writing an I2C bus name such as "i2c-30" to add_mctp_controller
+		creates an MCTP network device for that bus, and writing it to
+		remove_mctp_controller removes it. The bus must be the
+		controller's root bus or a mux child below it. Adding a bus
+		that already has a network device on this controller fails
+		with EEXIST, and removing one that has none on this
+		controller fails with ENODEV.
+		Writes need CAP_NET_ADMIN, else EPERM. A name that matches no
+		I2C device fails with ENODEV, and one that is not a bus in this
+		controller's mux tree with EINVAL.
+
+		The network device is created in the writer's network
+		namespace. A remove finds it in any namespace.
+
+		This covers busses instantiated at runtime, which have no
+		devicetree node for the "mctp-controller" property. Network
+		devices added here are removed on unbind and not restored on
+		rebind.
+
+		Example::
+
+		  # echo i2c-30 > /sys/bus/i2c/devices/9-1010/add_mctp_controller
+		  # echo i2c-30 > /sys/bus/i2c/devices/9-1010/remove_mctp_controller
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac65..9b06aa4f971ec4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16098,6 +16098,7 @@ M:	Jeremy Kerr <jk@codeconstruct.com.au>
 M:	Matt Johnston <matt@codeconstruct.com.au>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
 F:	Documentation/networking/mctp.rst
 F:	drivers/net/mctp/
 F:	include/linux/usb/mctp-usb.h
diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index f9a8c4e829e66d..fc3a164b3e6bda 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -897,6 +897,24 @@ static int mctp_i2c_ndo_open(struct net_device *dev)
 	return 0;
 }
 
+static struct mctp_i2c_dev *mctp_i2c_find_dev(struct mctp_i2c_client *mcli,
+					      struct i2c_adapter *adap)
+{
+	struct mctp_i2c_dev *midev = NULL, *m = NULL;
+	unsigned long flags;
+
+	spin_lock_irqsave(&mcli->sel_lock, flags);
+	/* List size is limited by number of MCTP netdevs on a single hardware bus */
+	list_for_each_entry(m, &mcli->devs, list)
+		if (m->adapter == adap) {
+			midev = m;
+			break;
+		}
+	spin_unlock_irqrestore(&mcli->sel_lock, flags);
+
+	return midev;
+}
+
 static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
 			       struct i2c_adapter *adap)
 {
@@ -916,6 +934,9 @@ static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
 	}
 
 	WARN_ON(!mutex_is_locked(&driver_clients_lock));
+	if (mctp_i2c_find_dev(mcli, adap))
+		return 0;
+
 	snprintf(namebuf, sizeof(namebuf), "mctpi2c%d", adap->nr);
 	ndev = alloc_netdev(sizeof(*midev), namebuf, NET_NAME_ENUM, mctp_i2c_net_setup);
 	if (!ndev) {
@@ -960,19 +981,10 @@ static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
 static void mctp_i2c_remove_netdev(struct mctp_i2c_client *mcli,
 				   struct i2c_adapter *adap)
 {
-	struct mctp_i2c_dev *midev = NULL, *m = NULL;
-	unsigned long flags;
+	struct mctp_i2c_dev *midev;
 
 	WARN_ON(!mutex_is_locked(&driver_clients_lock));
-	spin_lock_irqsave(&mcli->sel_lock, flags);
-	/* List size is limited by number of MCTP netdevs on a single hardware bus */
-	list_for_each_entry(m, &mcli->devs, list)
-		if (m->adapter == adap) {
-			midev = m;
-			break;
-		}
-	spin_unlock_irqrestore(&mcli->sel_lock, flags);
-
+	midev = mctp_i2c_find_dev(mcli, adap);
 	if (midev)
 		mctp_i2c_unregister(midev);
 }
@@ -1070,11 +1082,10 @@ static void mctp_i2c_notify_del(struct device *dev)
 		return;
 
 	mutex_lock(&driver_clients_lock);
+	/* Several controllers can share a root, and any of them can own it */
 	list_for_each_entry(mcli, &driver_clients, list) {
-		if (mcli->client->adapter == root) {
+		if (mcli->client->adapter == root)
 			mctp_i2c_remove_netdev(mcli, adap);
-			break;
-		}
 	}
 	mutex_unlock(&driver_clients_lock);
 }
@@ -1117,6 +1128,79 @@ static void mctp_i2c_remove(struct i2c_client *client)
 	mutex_unlock(&driver_clients_lock);
 }
 
+/* Returns the named adapter in mcli's mux tree, with a reference held */
+static struct i2c_adapter *mctp_i2c_find_named(struct mctp_i2c_client *mcli,
+					       const char *name)
+{
+	struct i2c_adapter *adap = NULL, *root = NULL;
+	struct device *dev;
+
+	dev = bus_find_device_by_name(&i2c_bus_type, NULL, name);
+	if (!dev)
+		return ERR_PTR(-ENODEV);
+
+	adap = mctp_i2c_get_adapter(dev, &root);
+	if (!adap || root != mcli->client->adapter) {
+		put_device(dev);
+		return ERR_PTR(-EINVAL);
+	}
+	return adap;
+}
+
+static ssize_t mctp_i2c_controller_write(struct device *dev, const char *buf,
+					 size_t count, bool add)
+{
+	struct mctp_i2c_client *mcli = i2c_get_clientdata(to_i2c_client(dev));
+	struct i2c_adapter *adap;
+	int rc = 0;
+
+	if (!capable(CAP_NET_ADMIN))
+		return -EPERM;
+
+	mutex_lock(&driver_clients_lock);
+	adap = mctp_i2c_find_named(mcli, buf);
+	if (IS_ERR(adap)) {
+		rc = PTR_ERR(adap);
+		goto out;
+	}
+
+	if (add && mctp_i2c_find_dev(mcli, adap))
+		rc = -EEXIST;
+	else if (add)
+		rc = mctp_i2c_add_netdev(mcli, adap);
+	else if (!mctp_i2c_find_dev(mcli, adap))
+		rc = -ENODEV;
+	else
+		mctp_i2c_remove_netdev(mcli, adap);
+	put_device(&adap->dev);
+out:
+	mutex_unlock(&driver_clients_lock);
+	return rc < 0 ? rc : count;
+}
+
+static ssize_t add_mctp_controller_store(struct device *dev,
+					 struct device_attribute *attr,
+					 const char *buf, size_t count)
+{
+	return mctp_i2c_controller_write(dev, buf, count, true);
+}
+static DEVICE_ATTR_WO(add_mctp_controller);
+
+static ssize_t remove_mctp_controller_store(struct device *dev,
+					    struct device_attribute *attr,
+					    const char *buf, size_t count)
+{
+	return mctp_i2c_controller_write(dev, buf, count, false);
+}
+static DEVICE_ATTR_WO(remove_mctp_controller);
+
+static struct attribute *mctp_i2c_attrs[] = {
+	&dev_attr_add_mctp_controller.attr,
+	&dev_attr_remove_mctp_controller.attr,
+	NULL,
+};
+ATTRIBUTE_GROUPS(mctp_i2c);
+
 /* We look for a 'mctp-controller' property on I2C busses as they are
  * added/deleted, creating/removing netdevs as required.
  */
@@ -1130,6 +1214,8 @@ static int mctp_i2c_notifier_call(struct notifier_block *nb,
 		mctp_i2c_notify_add(dev);
 		break;
 	case BUS_NOTIFY_DEL_DEVICE:
+	/* A sysfs write or the probe walk can add a netdev after DEL_DEVICE */
+	case BUS_NOTIFY_REMOVED_DEVICE:
 		mctp_i2c_notify_del(dev);
 		break;
 	}
@@ -1156,6 +1242,7 @@ static struct i2c_driver mctp_i2c_driver = {
 	.driver = {
 		.name = "mctp-i2c-interface",
 		.of_match_table = mctp_i2c_of_match,
+		.dev_groups = mctp_i2c_groups,
 	},
 	.probe = mctp_i2c_probe,
 	.remove = mctp_i2c_remove,
@@ -1167,12 +1254,13 @@ static __init int mctp_i2c_mod_init(void)
 	int rc;
 
 	pr_info("MCTP I2C interface driver\n");
-	rc = i2c_add_driver(&mctp_i2c_driver);
+	/* The notifier must outlive the sysfs attributes, so it goes first */
+	rc = bus_register_notifier(&i2c_bus_type, &mctp_i2c_notifier);
 	if (rc < 0)
 		return rc;
-	rc = bus_register_notifier(&i2c_bus_type, &mctp_i2c_notifier);
+	rc = i2c_add_driver(&mctp_i2c_driver);
 	if (rc < 0) {
-		i2c_del_driver(&mctp_i2c_driver);
+		bus_unregister_notifier(&i2c_bus_type, &mctp_i2c_notifier);
 		return rc;
 	}
 	return 0;
@@ -1182,10 +1270,10 @@ static __exit void mctp_i2c_mod_exit(void)
 {
 	int rc;
 
+	i2c_del_driver(&mctp_i2c_driver);
 	rc = bus_unregister_notifier(&i2c_bus_type, &mctp_i2c_notifier);
 	if (rc < 0)
 		pr_warn("MCTP I2C could not unregister notifier, %d\n", rc);
-	i2c_del_driver(&mctp_i2c_driver);
 }
 
 module_init(mctp_i2c_mod_init);
-- 
2.50.1

