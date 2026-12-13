Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161480;
	b=FfMPCcXxmT4H6iZJjJlwQz2XxCM0iuzNgqJPmpFxq46nXdOBdDOuOXSIxGD9e+plxthZ
	 3dP+mkapOMROVcJRsXI9vLKW2Cp17hlqfyJyY8BVHWl1Pc4TfIYLN8Pc9vWo0Q0ugHOPb
	 JKPlOsNDpESflYubYzTKDXK8I/ar8Noqu0PZxneg1NuARW5+6PriJeM8UnL7Q1qWkNJR6
	 PyzzAXX9ROj/KrIXI3h1azNZVXL/ItMR8OBqyq11yaM/1Cqd+pVlKsQh+8oHIahYLO46m
	 GZzr/6D0nnUIsPwwWtqyLDcgi8f/YywpVx6lST5fOh8Crb2Fukb/eXkIAzUDoRwrTqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161480;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=z86cEU4/ovh+pqgrps6+QvtIt0V699cSbA+nLTaR8JI=;
	b=teCG5+xvl+hYMVbnSGD4iUmqqYD0Y7Vkh//aeIuqMk1JcW80Ba70wcYY0TBceTc5oHQe
	 DGNGRy75qWRVpyeg0REVDWEtVtCCZ4nQ1Z7PJa0WyLiqOsAuNC14Tux2ZGsBSsTBg6MrX
	 lZFpy46+skStEbmFk+oWTobvYY4t8m3ZkA1yuJfJobb47cWYfp2qfb519+ftmppTOCUC6
	 hPDjhCLbjtP+vPlzkzOEcm86p/yGrW+XVGZqu5h+I7JO362Ikk5wlKDJ3p+p7B+cJ8ni9
	 Z27u2DpomBxHjaT3qsdVp0PbJPalFKc7tphzDFfqNJTW0j1F0KqPUBnP1juUWfcWrHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bEBY0nAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010027.outbound.protection.outlook.com [52.101.46.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CD9606A334;
	Sun, 13 Dec 2026 11:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bEBY0nAk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vya2UrZVgiUKVD9vv/QcISt0+h26ptISqtaz7CE6S1suAbZVkKzvRGJJ4fjGvuOaMAGghWKxPzLcJU6iEE7BEyn2mBy6VEg4RVXdLwrp+jpx2NymKRGpy6bplFnbuapGiAgBqo8o9SCrj72E4smC0kBz1UIoHphaTavPuH/EhoX10+BhwRdaFiO8gYt/63b7OAe2W33mtJKHQNE2wqvwquRCJw7M3eRg27VyR7o8BhvfRXsi/SFM5XrzE+N9KrQvm9dd7VfsnlJcvcNMQuihNtnI+GtiAKGK96dghLwowlAm/PVfUCKMDBxdVyl/c396bShBhVnDgVJ10uZqup1obQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z86cEU4/ovh+pqgrps6+QvtIt0V699cSbA+nLTaR8JI=;
 b=e09cRJ95OoezIbXoGKsGxkfZzjgCWZp8HDFPQcMMzKIDL8yLm3+jNyRQpkkOzlgwS7x4XXxES3XTXN3Oe+O30RAkOs8lQ9x9tzAcmvt7r3YtzeOc0snNblWM6gxQg5bEb/My+oMqL211qdt3ok3VB7ncyJ04U47L9sjoWI1PODk+//Q9ZwGThVG31MTbCfPtTXIy0DWx7ki5wLiAki8/SfxBhFrkLKwrNBsZJVKuBqVYUskCNnNRbwwNOTYq5BnY3ig1+VN+IzvaqdU1DDab1d8Z3Nv1299W2yJ9Iyv4XLp7flHUxmsdB+ZHKEQFENoKaxgG45GBuL+m/HzCkQE4AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z86cEU4/ovh+pqgrps6+QvtIt0V699cSbA+nLTaR8JI=;
 b=bEBY0nAkqgv2CLDoFaWUj+YGS0jUl8XOT/X1136g9VqX/mqnww3kMs1nL7ESjhudRMuIaajllAgpiaw8rVinhts3EPBh7oSUcpEuvuepk21U4e4XATlo2603pPDyl2RNGlN/i7Hw7xBf7KT7SuyUq4pg/565QqZz/plFI2SZGj7jVQIWnOd1z2F78bgHGjb7fJHEd5dYriXK6LTd8aKsWRo0gSUsLRld0rzCU7Gof6dyBvg26v6Ec7MoUJwIp0+BaOeikMxBQzpdo7x6PdW4TRUJAUNMOEoDIxyMANxfKw8x5Dl3BVl0ZL7AVoUF/lC/Nnq/3wFUr0zAv2k3QjY+7g==
Received: from DM6PR02CA0114.namprd02.prod.outlook.com (2603:10b6:5:1b4::16)
 by LV3PR12MB9401.namprd12.prod.outlook.com (2603:10b6:408:21c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 11:31:16 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:1b4:cafe::34) by DM6PR02CA0114.outlook.office365.com
 (2603:10b6:5:1b4::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 11:31:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 11:31:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 03:31:05 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 03:31:03 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <andi.shyti@kernel.org>, <peda@lysator.liu.se>
CC: <linux-i2c@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 1/2] i2c: mux: Reject atomic transfers when select may sleep
Date: Sun, 13 Dec 2026 13:30:39 +0200
Message-ID: <20261213113040.2344520-2-vadimp@nvidia.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213113040.2344520-1-vadimp@nvidia.com>
References: <20261213113040.2344520-1-vadimp@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|LV3PR12MB9401:EE_
X-MS-Office365-Filtering-Correlation-Id: e579d51a-9266-4818-52d1-08df590c9995
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|23010399003|36860700016|11063799006|56012099006|261009223027099003|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QSqx+CYrl5F/iLrGWYF3Rec64wqowaFSYKvJWIe+oPracKbv/mHAy0ac3ArxZpLLioPjAgKknvQ7+hQudRxiDIA2/oBDxrk3T9e7W0PCHtacxwVp285cgFeP4E/8NLNUj9W3dogFHOmKrnYxnfhMWlV+5IdoKMjuHbNYt5guibBT1xvYKkjBmpDp3NdylFexOLkchiZJdmoXZpOlR0PSrEWN8SALsxkaSsavcH21yiijzPb9x68UYsdc6Wpp9bE0S9dpX/hfMJpLyR6j4IryV4A5RXj3E74D3iISD0mwyxDdGhACFX3x1+jf5Z7nFsb8gcjqEw+ijzgor4rez60bpPyd2y5rjgMONxpWtnsJfGm7fMyzEc+AtyLIZfJqfwm9LF38tMSTyBbac86mnPBdddLZPfOyPoJ9CtB3cyoQJUPvn5UFvdUpx1r7yhS1XlsX5K9qmMaIw3gSLKLqMhi7Q9+Vy5oXyCkLKe15wOkXUNOAhVbnEqAr2/C4hR1CCImAxqLiFZkUCqPfu2D2FRErlHpcFSs24sDqy6Lvez5wQ3nJE/tCN3kenpvtfGYTaXyKx73vQ3ItcejN32vISkcF4FkI52okt7kNMoHcRLBUXD8V/Co+Ll7YF64uFRR7CzLr94w5ooW4xuJW6QG5BbIYjYAygS7f4bLOWViNlbJdHODHyU5+Bo8os5VxnFQXoADTZgobhR9xCRpaajvk/M6ajQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WXo7Ki/WGhm2FPhvr3RjozoSk61k215zcPHB0rG66YFqivkmqx1chOHHb2EaOQVlaOkqIvoecN63deNrFMhb/5jYHIU0IH+RP+9JyHagVqKqO0zWIkOgrQuBIEPMty28fD8CRIfGL6mkOK3FG/76f+uF12iayFk7mQqmowabjYdsCI+PtLYa770vzOMfVAlnZVo8sGHveXG0wn3cqoARTGAdRi6eu217F3/zpaKuTSpwAZbKlBkNeo+lwOUQmFrgE3vsZzlj6KXws9rGca2v1QuQg4BVC70fILT78b23KuKT7bdyubhg7U38H+xHNYuw2T8O2p3rTzezcE85GntcmDDtDV9GbaWsF15nGPmj+EaNKDPhLxnoAusHSF4JyzkKjPmcBj+TgRCDzJeeGtN0cZ3EeKEA4EtIbCnrDh8uMLUOHfneRIOvXa0jNWMdidgJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 11:31:15.9763
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e579d51a-9266-4818-52d1-08df590c9995
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9401

Child adapters copy the parent's atomic transfer callbacks, and those
callbacks call select(). If select() sleeps, late shutdown reaches it.

Add I2C_MUX_NO_ATOMIC. The child installs its own atomic callbacks
that fail immediately, so the core does not warn about a missing
handler and does not fall back into select(). The SMBus callback
returns -EIO: -EOPNOTSUPP would make the core emulate the transfer,
and that emulation can sleep. The I2C callback returns -EOPNOTSUPP.
Muxes whose select() can sleep can opt in. Callers that leave the
flag clear keep the existing behavior.

Signed-off-by: Vadim Pasternak <vadimp@nvidia.com>
---
 drivers/i2c/i2c-mux.c   | 27 +++++++++++++++++++++++++--
 include/linux/i2c-mux.h |  3 +++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/i2c-mux.c b/drivers/i2c/i2c-mux.c
index 53428098ddc7..585027dcd27b 100644
--- a/drivers/i2c/i2c-mux.c
+++ b/drivers/i2c/i2c-mux.c
@@ -37,6 +37,24 @@ struct i2c_mux_priv {
 	u32 chan_id;
 };
 
+static int i2c_mux_atomic_xfer(struct i2c_adapter *adap,
+			       struct i2c_msg *msgs, int num)
+{
+	return -EOPNOTSUPP;
+}
+
+static int i2c_mux_atomic_smbus(struct i2c_adapter *adap, u16 addr,
+				unsigned short flags, char read_write,
+				u8 command, int size,
+				union i2c_smbus_data *data)
+{
+	/*
+	 * -EOPNOTSUPP would make __i2c_smbus_xfer() emulate the
+	 * transaction, and that emulation can sleep.
+	 */
+	return -EIO;
+}
+
 static int __i2c_mux_master_xfer(struct i2c_adapter *adap,
 				 struct i2c_msg msgs[], int num)
 {
@@ -245,6 +263,7 @@ struct i2c_mux_core *i2c_mux_alloc(struct i2c_adapter *parent,
 	muxc->mux_locked = !!(flags & I2C_MUX_LOCKED);
 	muxc->arbitrator = !!(flags & I2C_MUX_ARBITRATOR);
 	muxc->gate = !!(flags & I2C_MUX_GATE);
+	muxc->no_atomic = !!(flags & I2C_MUX_NO_ATOMIC);
 	muxc->select = select;
 	muxc->deselect = deselect;
 	muxc->max_adapters = max_adapters;
@@ -340,7 +359,9 @@ int i2c_mux_add_adapter(struct i2c_mux_core *muxc,
 		else
 			priv->algo.xfer = __i2c_mux_master_xfer;
 	}
-	if (parent->algo->master_xfer_atomic)
+	if (muxc->no_atomic)
+		priv->algo.xfer_atomic = i2c_mux_atomic_xfer;
+	else if (parent->algo->master_xfer_atomic)
 		priv->algo.xfer_atomic = priv->algo.master_xfer;
 
 	if (parent->algo->smbus_xfer) {
@@ -349,7 +370,9 @@ int i2c_mux_add_adapter(struct i2c_mux_core *muxc,
 		else
 			priv->algo.smbus_xfer = __i2c_mux_smbus_xfer;
 	}
-	if (parent->algo->smbus_xfer_atomic)
+	if (muxc->no_atomic)
+		priv->algo.smbus_xfer_atomic = i2c_mux_atomic_smbus;
+	else if (parent->algo->smbus_xfer_atomic)
 		priv->algo.smbus_xfer_atomic = priv->algo.smbus_xfer;
 
 	priv->algo.functionality = i2c_mux_functionality;
diff --git a/include/linux/i2c-mux.h b/include/linux/i2c-mux.h
index 1784ac7afb11..3e2bd1cd31cb 100644
--- a/include/linux/i2c-mux.h
+++ b/include/linux/i2c-mux.h
@@ -21,6 +21,7 @@ struct i2c_mux_core {
 	unsigned int mux_locked:1;
 	unsigned int arbitrator:1;
 	unsigned int gate:1;
+	unsigned int no_atomic:1;
 
 	void *priv;
 
@@ -42,6 +43,8 @@ struct i2c_mux_core *i2c_mux_alloc(struct i2c_adapter *parent,
 #define I2C_MUX_LOCKED     BIT(0)
 #define I2C_MUX_ARBITRATOR BIT(1)
 #define I2C_MUX_GATE       BIT(2)
+/* select() may sleep; atomic callbacks fail without calling it */
+#define I2C_MUX_NO_ATOMIC  BIT(3)
 
 static inline void *i2c_mux_priv(struct i2c_mux_core *muxc)
 {
-- 
2.47.3

