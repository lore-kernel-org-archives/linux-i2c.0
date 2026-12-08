Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697431;
	b=xuQwhki2PEKslEjIQLu2XrKtDZ0fVgyX3ljlD3uDGuanilxzDIu+tNX1618Jp62byK7E
	 +Pb9T3qjWl0hIzAqz51CwrqVohOJM6EgwNGKCjffqabn+4uhAaEtBO5eoD14Gbu7BTTj8
	 9Z1jNvYo6X2WCfoZK0CSHSW/owxTIs8m0XQKVca6s/dL+vpbzoh65qVGzpe7YsKGtnifY
	 KrcQwagc6BwUD3AkQxf96bipwAIDv1t3/2vXPiWxjaI6kbfCqMjwhotVnZ3udlO4tNLKx
	 9JxF0m2nXyYFPBXvU7YHyjdb937VYun4qdC2jVsXsaqFeBfPR/9SzF5gFeb03q3UPiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697431;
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
	bh=wbpA6tz2BwsAbAW9IKC5cT9qSTI6brw6Wc9g1SPvAQg=;
	b=izzhJNBhy6QffA1KtR0RYZv5EgtDPIQ04lwMqUyVfsOqJRbUX/FyEFjr6iEHxYerWrIG
	 PjgP4JGoZbUokD5XNk3ygSUo05hf4JRGniP8v+uljECxv4Lkk+koimXf3ENWSZr3aLkx3
	 A4zGBnF8vSyehf3W4xcTcwEa+Du25LN53f3V0yU3g99U1nmrEyMw9ex1O5rurRQSBF6Uu
	 3ZOjEG0hy8wXqAkSBDxwI489jB/TPDKBPiHCX3uWCCFhXhHw7eQ0TxrgVp94kiJAbz767
	 cidzknggsb6+Hkty1XdvXoeqAh1/djsCcTgfOAO9lSl4gadWgyN2EhiA38B8pyiPr0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=id6hJvqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.50
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012050.outbound.protection.outlook.com [52.101.48.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E71A606A684;
	Tue,  8 Dec 2026 02:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E71A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=id6hJvqn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mbilh3niWFqwtxO0xe0G4ZiP7+2tTf/bVtuudMLgbweXnpKnPyhhIhXYiy5UPVARMonjdwncwl2CNjIMhPGtbbveyR1M5MbR00PJelK6/68+XtSzPKp2gQ1gPrqNiM9UYTsy68228VDGT3ZsSKn0S96FmqxAi9+Gs2PjTQ2j5lBvh8TQFp3ISBuOBwyOMYFdAtKxNvLjp2E9GdDpZUGZYav5usLMI4JvKDFNcu2YQHe/jxrV+bFJqvvfRmq+I/9djfEJX1hvlUdUFOXf9RTTZnNka2FErjH7xQM080sWZ3S6+HylCerZD+Uw6WwGcpcogZwydCywcSUc0+I9qiAQHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wbpA6tz2BwsAbAW9IKC5cT9qSTI6brw6Wc9g1SPvAQg=;
 b=K3rdaQ6rGyMPweOYTRFPTafWUJTlLtuR4GmZzgom5XihMc5wPdyIhF9k2Ra5RZN7hDzuuLDlBNoMreCrG1sYqAtY2hx/4a//WRzyRlRYjPsmjO/JW8V+2z2inkOEgNvtQRW4j/TH8dy76gG8wNRW5LkvmnKxwLmfpeNiCAidPAqCSN4m3/buhzwsXLGbq5dd0YDmuqmH9e1xecwwi/VqHgDosRGjI1YJ3+83YRfcdEJKFi2dAlWRR3rULB5M5I+dyOYYs+Dxf9h4A2NjMQH35i7JCUnATNVlaRVXA9TD1T6vFmsV7wW20qOiUAJMfCJ+ZP0QdMx9dK2Z6VgcN230Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 69.31.5.41) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=jabil.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=jabil.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wbpA6tz2BwsAbAW9IKC5cT9qSTI6brw6Wc9g1SPvAQg=;
 b=id6hJvqn3sTH2C2SuusaRyG/naBM1yQ6Xo+jhHxannsbEPi83I6L74kWAAi9yWFdIMAzrv8elRRmZfwXcdXtAgPTVKPTs2abvand9qx6BLnJel9iQ2eKvkCsn0d7XnfEqWhKYEvBvzNTx+A0xDZtcoJnQPQ+6mBL0ykCZh/NNKXrgBXl1F4RPN92+3c93LiQLlK2UL20gF6B09gfW4W9L3kX9MAJfC05FHAQrlMjRnPg0LDNc56IScV1MvpRRJ5AaJjPKToCRFIaZsIgeV+ow7FzwKG58SGTN7vPIfGsf7XAMr8/KhQZTsTEwiOfafHPUGROkfemXjPhlAp1DEVhFA==
Received: from CH2PR17CA0019.namprd17.prod.outlook.com (2603:10b6:610:53::29)
 by PH0PR02MB8647.namprd02.prod.outlook.com (2603:10b6:510:10f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:37:06 +0000
Received: from BN7PEPF000000A8.namprd05.prod.outlook.com
 (2603:10b6:610:53:cafe::18) by CH2PR17CA0019.outlook.office365.com
 (2603:10b6:610:53::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 02:37:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 69.31.5.41) smtp.mailfrom=jabil.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=jabil.com;
Received-SPF: Pass (protection.outlook.com: domain of jabil.com designates
 69.31.5.41 as permitted sender) receiver=protection.outlook.com;
 client-ip=69.31.5.41; helo=jabil.com; pr=C
Received: from jabil.com (69.31.5.41) by
 BN7PEPF000000A8.mail.protection.outlook.com (10.167.245.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 02:37:04 +0000
Received: from USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.49; Mon, 7 Dec 2026 21:37:04 -0500
Received: from 0BMCAMI.corp.JABIL.ORG (10.11.27.252) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server id
 15.2.2562.49 via Frontend Transport; Mon, 7 Dec 2026 21:37:00 -0500
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: <netdev@vger.kernel.org>, Jeremy Kerr <jk@codeconstruct.com.au>, Matt
 Johnston <matt@codeconstruct.com.au>, Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, <linux-i2c@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v5] mctp i2c: add sysfs control for mux child netdevs
Date: Tue, 8 Dec 2026 10:36:59 +0800
Message-ID: <20261208023659.2221949-1-kenny_hsieh@jabil.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A8:EE_|PH0PR02MB8647:EE_
X-MS-Office365-Filtering-Correlation-Id: 27752e61-96ea-498f-ab1e-08df54d4253b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261022115727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	MiFDb4fFTNkWbzplfnlr31vByEY0hbCga1EeGUhyhbQKgH8W26UegrHD/zzKp6rBWr2i/9igoeYqqkRLdatBXn+2h5SCw2ohUCRPLGfugnwpT4P0PF1zdGlgYq9KoUupVWI1PipDMeLpesjICYkfD8OqMUwS0F/zqpiHBF18ZG3wJT6O7OBDRsRM8CrUgAJKDJj1+5FLZjOB64YMbwUww34upVcDxYCBay9L19xk0pD8pX8Kjqnvoy1nMIG4FVOqCQdFbrdLmqMXOY42PsQdHkti4SA2C+FnA3NZz+vJQUlt+MMJLu5NCp/CP3T0Se6/V4LgRTPSe1DGgHaDXlyu3QkuazwHN3TJgyVkYZJMFIjq5o5D9cBm4BwmUtgny8QWDD0F+HeALsPD7c/H4hDW2IP0cAp/hkFHb7BbXDJXU4mRYWUeDnReelD6it+qDw1bpJONDpfs105bDSd0DUb8MkXtHGJb8Qmui90lXTQj+mgLw68T3vSRQHg6abAJhPmk/AG00Zadbyst+dE0R6qQIa+T4tU4gBfXVW3tQlif4JV/nnQwgI2YmEFwNThqPTdfH/Jsxh/2qYKt0GXmyj18s1ZRZs7u344nyedsRbIQuMuCU382aMSR5hgadPh0dU4YvdChPeQKRZd1H9tYH1lMx5U3tU72Ot6hOTselj7wqdU=
X-Forefront-Antispam-Report:
	CIP:69.31.5.41;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:jabil.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261022115727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A7kDvzqmatpwIvXQiJnrhWDb9Hkfx4qCXzPACTf1+QyGZ1QeA4y0VIsdEpFIruXYOxuFMUWz36MilYW01ROP7/j4Q2tmlpT1n+7e4WDvcT6Qmuih+JHWdWgdvfz2FgUX65IPbhWcWcd/Moe0blOKv+B3ps/ESET30qfEBx3Yqs/xNGSn3RzhTVSrugpKhR3Jz5u+C8FYmLCSdDF9VIbeWBIYKRLH1q/4zFXjvj3G1eS6wxqhgO2+sb/vYvV79wFkcHAO/GxPzCUjWzdf/JbRwS6/F5Ik66l+RsWd3Y88OMbudscocWXmna27YvNC98Wqwe6y3LlBvUlvLBYces/QcfsARHbKPinEJ3L9+uSQKWKQQJYb3U/avYEIvLrKcSpjtLRJcQQful/bsgQPhpOy9zU83iFMOJGTxzPFVyt05TFV/HhbpXVLN+Ei+tIGpoUE
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:37:04.4128
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27752e61-96ea-498f-ab1e-08df54d4253b
X-MS-Exchange-CrossTenant-Id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bc876b21-f134-4c12-a265-8ed26b7f0f3b;Ip=[69.31.5.41];Helo=[jabil.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB8647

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

A write requires CAP_NET_ADMIN in the initial user namespace, as for
mctp-serial, since the netdev is for a physical bus.

Tested on an AST2700 BMC with a two-level mux tree: add and remove on
a channel without the devicetree property, unbind and bind of the
controller, and a loop of both while MCTP traffic runs on the channel.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
---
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

v4: https://lore.kernel.org/netdev/20261125025411.986998-1-kenny_hsieh@jabil.com/
v3: https://lore.kernel.org/netdev/20261118100231.3827609-1-kenny_hsieh@jabil.com/
v2: https://lore.kernel.org/netdev/20261015081341.1262695-1-kenny_hsieh@jabil.com/
v1: https://lore.kernel.org/netdev/20261002073156.759005-1-kenny_hsieh@jabil.com/

 .../ABI/testing/sysfs-bus-i2c-devices-mctp    |  30 +++++
 MAINTAINERS                                   |   1 +
 drivers/net/mctp/mctp-i2c.c                   | 110 ++++++++++++++++--
 3 files changed, 130 insertions(+), 11 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp

diff --git a/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
new file mode 100644
index 0000000000000..ccd5139e62230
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
index bfa5a7248973d..b28ab458cc200 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16096,6 +16096,7 @@ M:	Jeremy Kerr <jk@codeconstruct.com.au>
 M:	Matt Johnston <matt@codeconstruct.com.au>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
 F:	Documentation/networking/mctp.rst
 F:	drivers/net/mctp/
 F:	include/linux/usb/mctp-usb.h
diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index ef095028143a8..968284079905c 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -893,6 +893,24 @@ static int mctp_i2c_ndo_open(struct net_device *dev)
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
@@ -912,6 +930,9 @@ static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
 	}
 
 	WARN_ON(!mutex_is_locked(&driver_clients_lock));
+	if (mctp_i2c_find_dev(mcli, adap))
+		return 0;
+
 	snprintf(namebuf, sizeof(namebuf), "mctpi2c%d", adap->nr);
 	ndev = alloc_netdev(sizeof(*midev), namebuf, NET_NAME_ENUM, mctp_i2c_net_setup);
 	if (!ndev) {
@@ -956,19 +977,10 @@ static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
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
@@ -1113,6 +1125,79 @@ static void mctp_i2c_remove(struct i2c_client *client)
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
@@ -1126,6 +1211,8 @@ static int mctp_i2c_notifier_call(struct notifier_block *nb,
 		mctp_i2c_notify_add(dev);
 		break;
 	case BUS_NOTIFY_DEL_DEVICE:
+	/* A sysfs write or the probe walk can add a netdev after DEL_DEVICE */
+	case BUS_NOTIFY_REMOVED_DEVICE:
 		mctp_i2c_notify_del(dev);
 		break;
 	}
@@ -1152,6 +1239,7 @@ static struct i2c_driver mctp_i2c_driver = {
 	.driver = {
 		.name = "mctp-i2c-interface",
 		.of_match_table = mctp_i2c_of_match,
+		.dev_groups = mctp_i2c_groups,
 	},
 	.probe = mctp_i2c_probe,
 	.remove = mctp_i2c_remove,
-- 
2.50.1

