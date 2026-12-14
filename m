Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222959;
	b=cKibOtZrNZKpum/bEOZuV4OH8HDgnINxS7qR9mbn6pwrBMNZMgtYs0kJeVS96OqekHRa
	 Qvc/Ak2SvsWurgC1XpFFcw0z0O4YAW5xOwJIACdr3r7vF1s+P2kmMvW8n86FFKfGmB0vz
	 C6t72lK6nDQGHPuqjKpu+fjHhrUf/T35vaRAz9sTfvCE7rW4+rq1ZGJsAX+ymcp29p5ZX
	 qIDxdwWIa2JP+xsa1nXUDmY19v3utyrPpRn0HsnRCyhlf4oWS4c07d4fSVNStehPK1N6C
	 MMiKsJV/Ii0+eMPefEj2juOv4n05gZ+Kz7uamxtc8sgJBvXDTGUAPrMW/mxyRPm+qGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222959;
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
	bh=zSXAi3ZRgyKhaW/mqNcQa+nKaYrykhKTQudopkdP4n4=;
	b=me2pY8v6p+3vAbcxz7oli2nzpBRl5bgC/20waigMUJiC+yTcNx2098BvMaHfFQuMfXlx
	 2buRyBi+utA7Dpjl462IVCV8giYocOSd3MLhogOa1zG++me5cJFWz3/E9Q5d83WGqV/x7
	 wof804+/zEoHRZK35jCBAnsOG2OBkftiBmGz57SK9ozdMUBCDIG3jWIUdjJSNtpS2C8h7
	 TBkilDGUHBMdxuoHqFxoeVBLUSI6cNeDW2a6xgfzHkOEiitVJlmkBchaah1BILT9IUt5u
	 BZvqkbaX8iXf9IadeU0PeBQl1L+jTg2H/VpRE2cgVel0q9KeimN291QqRuykE3Pitpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=u4kgc9dN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.47
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013047.outbound.protection.outlook.com [40.107.201.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA9C606A31D;
	Mon, 14 Dec 2026 04:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=u4kgc9dN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nkPOsTqcU7N8qA2Fwa6ahzWwcO0RCryA7L9f9OvZGJ+qogdAEJSHKIr9++EgvYk3q6j72851t8ZpcoKSswUR1pSzS/gtIHc3SMMp8j8u4/TfQDk4HUNBpnMfxezN149baj7lv6z2xXwgVs4WE0qlCIPcHF9KUnjTeoirhvgJww+jNlxTh/mUcyzX1YPHaQXbJ2gW8kBh6kktpQ1jvT2RxgS3zLkQm+yjUGgvcGI21P1kGj9CH66o7SOlOQAqy8RI8nhS74w1copar/+EuiL1sgyi1quMCU//Rxf5VsAi2hVCB7wEksFL97qkbom9hrTlEElx9h/dCwDYR2Yr1RByJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zSXAi3ZRgyKhaW/mqNcQa+nKaYrykhKTQudopkdP4n4=;
 b=tXESYHTf2gl4QIo+ZMIx7OFr0BEFs5mS1XLX97N8Ige9XlBvWhH4YQ5JAgAluFgprjk2yHQV0Ym6yfn+JtU+64dIbnr9PE87Q9sNrPk7q3tCkCdmYvBKOsGCSLgYejpbeJGVpf0p2NCNaD2G7snIHQNESS/eNk7djc1DYrfrcfKRnEbCaUNme1y0r1LJUi0xHerukJWlFWOh5eCJVMs036hPNLrlBUns5UOCjOoBiRcK9tt6CwcmCd3saLIOzBYcQ22+UCIz4UyILitUQRc+29SHaJVJwUm+dP6tZ3QxPOXkRKTgP9fo/Es0w/yDMoKKzSg0hit9eWpLr+La/U4wnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 69.31.5.41) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=jabil.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=jabil.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zSXAi3ZRgyKhaW/mqNcQa+nKaYrykhKTQudopkdP4n4=;
 b=u4kgc9dNdvbMRj/hajHTTfUPImEYBqlCuYqMJfpnCx0MfEpbp8mMftLREA/cRA+cQeAmRS4goTVfiy6ekmAzHaXkH1pD9Nfjz5J1o2iZ72o1zq41abWYVnQl9en98zd4q8rAMwlMbDO5zBo/3DQ9uqFWkRoHkm8AbI04p9BrULg0F+hcSEwTWbjum3TIYZMHWrasatPeRLnr/muqe0KgWeYtxKR3tJkh6SvukdwrZpoLVny2nfytbwTWimxbzmYdDj76efCXx4bWwwGh5Kq52/cZ+/uCXtiS9ZQPGL4TYL0m2p9jtAQazKmA+t+lweWx7b44E8f0tD1Hj9WgtQNddQ==
Received: from SJ0PR13CA0151.namprd13.prod.outlook.com (2603:10b6:a03:2c7::6)
 by IA4PR02MB948037.namprd02.prod.outlook.com (2603:10b6:207:143::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 04:35:54 +0000
Received: from SJ1PEPF000037AB.namprd03.prod.outlook.com
 (2603:10b6:a03:2c7:cafe::5d) by SJ0PR13CA0151.outlook.office365.com
 (2603:10b6:a03:2c7::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 04:35:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 69.31.5.41) smtp.mailfrom=jabil.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=jabil.com;
Received-SPF: Pass (protection.outlook.com: domain of jabil.com designates
 69.31.5.41 as permitted sender) receiver=protection.outlook.com;
 client-ip=69.31.5.41; helo=jabil.com; pr=C
Received: from jabil.com (69.31.5.41) by
 SJ1PEPF000037AB.mail.protection.outlook.com (10.167.244.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 04:35:52 +0000
Received: from USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.49; Sun, 13 Dec 2026 23:35:51 -0500
Received: from 0BMCAMI.corp.JABIL.ORG (10.11.27.252) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server id
 15.2.2562.49 via Frontend Transport; Sun, 13 Dec 2026 23:35:47 -0500
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: <netdev@vger.kernel.org>, Jeremy Kerr <jk@codeconstruct.com.au>, Matt
 Johnston <matt@codeconstruct.com.au>, Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, <linux-i2c@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v6] mctp i2c: add sysfs control for mux child netdevs
Date: Mon, 14 Dec 2026 12:35:46 +0800
Message-ID: <20261214043546.922299-1-kenny_hsieh@jabil.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AB:EE_|IA4PR02MB948037:EE_
X-MS-Office365-Filtering-Correlation-Id: 71d6aa4a-17ce-4155-f812-08df599bbc55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|5023799004|11063799006|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261021121427099003|261022115727099003|261026140227099003|261026121527099003|13003099007|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L4zzCSkgVNObu+ksom1c/yCSlDLwlqkKWOYflO0JlAvoXPZJErZgo8inacGLxH53SC7PYHpLTjSIGWN9LMZYnRBsMvmLBl9wRAfBZPx9ihsc0L9hELseWGWZOLC7ibNXKT2cvrqUeSI00SAPu1olx+gGRpzY/MPFTju3J9ATobCm2Qfq4ZBIwan9MKAi+da8/4Bsvqs7eQ1kgkEMPZlIJ6nyv+SeWxlmC9guZ3Qhj9XwlPwuYmKYQeKWCOb2b8Es5D2T2IFYD53JIcUysanhQt3lTEgmKWi8cBirJ1yOYQY6IWIzZqxDhfFpjab1TV5ONrS28O9Qd4KBeN1c6BdbG2tGfYO898ZRs9tDSEZAYt/ag9S3nXOXX6qO5cd2KPCJ0MO6R11n4yQV4qMTsQq0/eDTpSJ1pIF1d79NMegTDELhJ/dZl6r6GTtJ55cW/qtWOJGfX59hrNtYrgagoyVFYpqLtZjvJ45f60Kh9i/5xE4QhqLTkTWyMrJFTiTBUKKwlIfnUik9ML2v0VKUuP/wtxt6kUveunYE1oThn4D9bQ+3SvJgUg6+5oMx0E56wbckeE4kzJIihq4PuFz55tpYKO1GOjWa4hFWZIcEfc3mLlMSAGmr7cs2g703r+ma6Q9pImmzW2EM/uB66UfniskR8w==
X-Forefront-Antispam-Report:
	CIP:69.31.5.41;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:jabil.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022115727099003)(261026140227099003)(261026121527099003)(13003099007)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sfzVcuLaUsFBq5ACYhSIIcZteY+motIg6oMDYpyuaWuv5lTXUkKxhU9zxpdyE9hYXi3jt7oMEvKwfclY8k5nucDwthntPXVoqBfpSKJqPvHm9TUNIWqDPt/Pm1kO6IZ8RWnJyLai8BZadfcPMTqDu8xXa5mmSMDJu3jXoGKgeYOpX70sRRqj7uUKa57N4fpgzbKhgtSmdxiYmYsvJQiLlLXlevBdrcuOPGcTvRbzhjP34BV4DMKyklPRT9M3fnhU0Zfe1ECcsW4BDbic4qWdQsKQk4cKNxWUJ5N2I7cdhd9Raj80pnJ6vuo8AUwSMAanE54T4l+t+NsbdxTWDglH+t02RmrxzSgEr2JLFUB/3XRwmnB2hxFArxRHolrti6tgJIGeeFlykQVqPyp6TpNS3dTcuDPMkifoGCIGe625X5HB142HZwkFJz3TIxI4cMRD
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 04:35:52.3338
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71d6aa4a-17ce-4155-f812-08df599bbc55
X-MS-Exchange-CrossTenant-Id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bc876b21-f134-4c12-a265-8ed26b7f0f3b;Ip=[69.31.5.41];Helo=[jabil.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR02MB948037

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

A write requires CAP_NET_ADMIN in the initial user namespace, as for
mctp-serial, since the netdev is for a physical bus.

Tested on an AST2700 BMC with a two-level mux tree: add and remove on
a channel without the devicetree property, unbind and bind of the
controller, and a loop of both while MCTP traffic runs on the channel.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
---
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

v5: https://lore.kernel.org/netdev/20261208023659.2221949-1-kenny_hsieh@jabil.com/
v4: https://lore.kernel.org/netdev/20261125025411.986998-1-kenny_hsieh@jabil.com/
v3: https://lore.kernel.org/netdev/20261118100231.3827609-1-kenny_hsieh@jabil.com/
v2: https://lore.kernel.org/netdev/20261015081341.1262695-1-kenny_hsieh@jabil.com/
v1: https://lore.kernel.org/netdev/20261002073156.759005-1-kenny_hsieh@jabil.com/

 .../ABI/testing/sysfs-bus-i2c-devices-mctp    |  30 +++++
 MAINTAINERS                                   |   1 +
 drivers/net/mctp/mctp-i2c.c                   | 124 +++++++++++++++---
 3 files changed, 137 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp

diff --git a/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
new file mode 100644
index 00000000000000..ccd5139e62230c
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
@@ -0,0 +1,30 @@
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
+		that already has a network device fails with EEXIST, and
+		removing one that has none fails with ENODEV.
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

