Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161477;
	b=aEJ8MJIUZOe4ev1CNfvKxEfSqmupsX7+CccAzB2BLBYOSIMtq7WnZGFbCPVoQpW2fOqV
	 wMrlr6rKx/4bWZcc+JCsiQcw61i0YJjanJbMdcVOKciigMbk5OoL+6p7FO9TrvH9qmWBu
	 f5Yi3hGqhLgAwOuezeHpSe4V/WPTpVW32S0XCyEpbe4CSF776vvq0DKKAdP0vBJhx5Q+6
	 zOhs5piLaOnidmIjwvCS7WN/zmBUbdiotEeBCLRo+AAb+LkHwXQkaChq+jDn4BmbuG0+A
	 3EJsfRZd5WFApP4z5Qtf7LCAjs6uDoZKM4ftewcv1uiJ9l5tMCnt/czazK1ivn8aeYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161477;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Zx+gX+SX3VUNF4blUm4y/SwGMO4cFDM5Xtgv9do90EI=;
	b=ee1yLa5Lty2EPVCgCNtQUxcjcIlnvwy9kHuR357i+vMX9hxlddGtX5uB3AKV8iTQII57
	 ovT5ih4yI8Q46yBgMCbeCUYrtrDB3DvibBsn/jcLTryelqFL4p1PDdnVba+BZ0SqBgafJ
	 7rpPehAU68zj5Fh16VfbXMsv13+3CJASfsvVDgGvmBiMbBpcH2DdKr3KEowF1RBDnS8Fc
	 DKWyE9k6ZfJOujkx2Gsj+re0QBPPcsaMq2+XXltVPJAusQN8BL3ML0OhlSRb0UfcDJsHw
	 c8cWCk7IS5vu5eTSajbd3b+BiFXVRzq5DH9bD/eOXD2SaPwBWRALf5n+5eYO4i9j50g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sfjKfHKg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E84606A338;
	Sun, 13 Dec 2026 11:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E84606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sfjKfHKg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xyJiYMleXBi1ILHKHJpLubKwboJGwTEDRrojWiPlVd1yc8YAlfgcwQb9ko+msJt+ldvSq+ICxpMd1w8qZxg+DU98QA+6nF+6/aZsvdMJiXMMOb4Ymms1U/VAR57J79/3+OkCLRdW2itY6c/fGtrSSAnoMGRtDa12hs6qBhXalONy/fOjh08vHcpmhaW83Ow+91PBn3xLjzkZURO572h6kVWgO6UDzhonVFsQhqUAeCjIUUMETNCMmQqfZ3QbPQejQPsOCW7jFlW8w03FSszzQE0XbI8F4cx8c/FliKy6ZXq7MH9rQqxvIrY5Xy/CtRdGQW8rb+z7JKr4Vrc/MLskJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zx+gX+SX3VUNF4blUm4y/SwGMO4cFDM5Xtgv9do90EI=;
 b=iUs/X/jq+Vsz1vOakLL8MJvWyvTWszilibmfIBtOOIiG06q27Z8J+usWf53zzzfvlCScqZFOvEB1/mS17MDw+v33y9e+yOnA+QApA86G7a35/18U6jrqB6bLDKP6WxpiMEgxla/upGmW51duNn8/wayvPs1raaB7nzpfDlTYh26EQl2LBTt4PPwfQVbDxVPitVXAMRyXs2xreOMSo0jrQ6/2VHyO6syw3YvNnS2xtI+YLzCATRwSRwcdu+0TSAgYAZUkzsbFogMqKEtNnmdYdzOMqK4tyY8woqe+4OeAsHQeSpcY+zLRTAlYaLDSt0hCNadlC2VfxwPQJEpiqHKmbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zx+gX+SX3VUNF4blUm4y/SwGMO4cFDM5Xtgv9do90EI=;
 b=sfjKfHKg4hLz0Qztv/ODPPXdEts5V0Ew446xiYGyXfz4BByjJOEeUSIiSH0jWCMAaDRkPAFdjNwjntsfsNL7tLH2z1BxTFA8zLX/ju/0Jo8Zuvbuf7HuYl2t6UD3uGX5VARE5s4M/nY0bvMGrXzW0aK0Le1TfWkKQy0py4L9pMlKSc53d4SB24+26oU7RqkRN0jsFURf7NXJkDn9u/aXO5H2BAc+Dko/6E3qrTe2QBXmzz5FkNFwYWfPvqTV8L2So+UcEXfrVc27RB6b2OQD2ZKc5qqPigCHIoj5p98pwyWxkHkYgC0trDuXiqweMXbtlNDfqTo5yCOV4ZNPySYl5A==
Received: from DM6PR03CA0155.namprd03.prod.outlook.com (2603:10b6:5:40::41) by
 DS7PR12MB8369.namprd12.prod.outlook.com (2603:10b6:8:eb::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Sun, 13 Dec 2026 11:31:11 +0000
Received: from DS8PEPF000000DF.namprd05.prod.outlook.com
 (2603:10b6:5:40:cafe::75) by DM6PR03CA0155.outlook.office365.com
 (2603:10b6:5:40::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 11:31:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DF.mail.protection.outlook.com (10.167.23.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 11:31:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 03:31:01 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 03:30:58 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <andi.shyti@kernel.org>, <peda@lysator.liu.se>
CC: <linux-i2c@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 0/2] i2c: mux: register map based mux
Date: Sun, 13 Dec 2026 13:30:38 +0200
Message-ID: <20261213113040.2344520-1-vadimp@nvidia.com>
X-Mailer: git-send-email 2.47.3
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DF:EE_|DS7PR12MB8369:EE_
X-MS-Office365-Filtering-Correlation-Id: cdae190b-213e-4f0d-4dc3-08df590c96ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|18002099003|10067099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	gzISrGQ930/0ihDBmeZCTbG5ZGJnImNW+YxnX/O+TiGIDAX27K/4IMHkkhteij8qyf1wbQ573JDkxvJ/X+cN5YkRrKeu8qpS7uOJnIRbVynfxER4aawrwLv3qOnQSt/Okt0lZ3EmLOVr/qUWjDSoxtOXuXv/sb34pBsgZ9mwMRCVfUDTJzGczEiAVJHGzDRynWPCp5N6taBdjFS7P5KjCXjB/SXCGge0/E/xFVjwwb2DyzU1VNDSJCUH/ntn9MvoOmFAqImwUbotZPpn/JttTIqwhtvAO8teAVEafL9uIxZW3yoj08fNfKjQO79ft6jMfWnUEAVjKjrxKtbBybifQ9YWtLiP4Gvq5wOMPvGCWEBHJBzLTM31P/YYRf53jnjlyN72PZiTIuC2eZ3wLGht2vLJLgKfrZxRzPnOoZaX05QiVu8TuOgD5p25Ofyj49uFcY4lleeZvKF25T0iLNvDialG1dPqtvWnhfjKCxtIpkPEVLgvjnu2YK8rqD+z1bZ7AeQBBVUHzHciG6WD/UCHGrxB8zNepDb2O5ikQoCMygD9odoJnp38+4vpBp4H03UzYcVoRaPBpKOGqXmw3WmK/zDufeYX1MLANPf4RUJdXhh1o9raZ9we82U8JNgGDudxlTPjoLptg2j8SeY8zN+bOs+Ypn6Rggo2wN4G7NOGzzCf1MxwP6LaEhEbTadPAicqlaKt/RlNMEsCsc3x59B6bw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	V7zprKVJZPw5aZvavgHBu7UTXFMMdj4nR8euIWXNl575EejPyB9/npZHw3GO184d8Gv6Y3fhXZdvD+kNURFF9M7giN/7aoJINw+Spbc5BCY/d0MYb4zKpGK6n+SxhWAsN1qjiUSNX0seEf0TitPo41ou3rC5taOpWYAgiD5O045mO21yQJGpu0qi6HIZLfMMjVtPy39YJDmcjYew+XCik0dVcjKHC83pFO3VDoJzqEfLcJ4XV1yARbYHY6P6GDR8bw+2cEhWP8hPZHkbu2k/ytUPAzoTUhBFyCXREi4vH3zLdMsItfaRqNWXURdeabEknYsbNx5XIk09Qr218r7m2B3HMTZt/3d/qJXDVKGosVDMWvTIWQF+0CfwI7TjqZPu+QEIJbei3afQMIUPB+oEMCb4NStvL8qpztig7Mmt82Rc4qTUK26ETv6vXRmeTJnl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 11:31:11.1877
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cdae190b-213e-4f0d-4dc3-08df590c96ba
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8369

Add an I2C mux that selects a downstream bus by writing one register
through a regmap the parent supplies.

Motivation is to support mux selector registers accessed indirectly
through transport-specific protocols. The regmap read and write
callbacks implement that protocol. The register space can also be
reached through the parent I2C bus while the mux selector itself
sits on a different I2C bus. The platform driver that supplies the
regmap is a separate series.

i2c-mux-reg programs an __iomem register. mux-mmio with
i2c-mux-gpmux needs a devicetree mux consumer. i2c-mux-mlxcpld
requires an I2C client parent and deselects by writing 0. None of
those match a parent-supplied regmap, and channel 0 is a valid
selector.

The first patch lets a mux whose select() may sleep reject atomic
transfers. The second patch adds the regmap mux and sets that flag
when the regmap may sleep.

Vadim Pasternak (2):
  i2c: mux: Reject atomic transfers when select may sleep
  i2c: mux: Add register map based mux driver

 MAINTAINERS                                  |   1 +
 drivers/i2c/i2c-mux.c                        |  27 ++-
 drivers/i2c/muxes/Kconfig                    |  13 ++
 drivers/i2c/muxes/Makefile                   |   1 +
 drivers/i2c/muxes/i2c-mux-regmap.c           | 173 +++++++++++++++++++
 include/linux/i2c-mux.h                      |   3 +
 include/linux/platform_data/i2c-mux-regmap.h |  58 +++++++
 7 files changed, 274 insertions(+), 2 deletions(-)
 create mode 100644 drivers/i2c/muxes/i2c-mux-regmap.c
 create mode 100644 include/linux/platform_data/i2c-mux-regmap.h

-- 
2.47.3

