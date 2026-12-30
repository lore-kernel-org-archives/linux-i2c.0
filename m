Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642155;
	b=2WKz71pmZcRCjo8nUV/BGGSrFvQldYdwyNa6ZrzJFYOuH6rsD2Jt8yDeE2fhdcLoM/jN
	 3w/E4VmRh7YfJvU29P+BQiNvciFO4dtCjkUkxlRq1nOnZ0OCOwaJ62Hw6zsVfNKccvQwW
	 084SWLZ4qxvs735cWGj39lfeGzqnN9V9zuMaHc3H72IZP6zxaTTajMfm5Cv30T2GJaWB/
	 ALjGxIcXdGa4UkfoilUdvHjTvVifNzpTMEncLDOuICxV9hVuUI0/hfzEI2qfiUz0uwje8
	 xWjlse3I6MBksexmVVu2iOXquUNyC7zk2ewCEWKO3Q+W1mNVWftYuRCZO4jYsdwGCnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642155;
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
	bh=azlz9tCnDOlwM2FSUE7w2ZGwoCpoNx4ZOhC+qY2YjUw=;
	b=OXjod0N4Anl3i6HQ+GvwwD7VNyosgit/EG/B68k0UMck3bfgZdZh79NvaRdqEhUur79D
	 wLFDFKXNTizMEH7EOEYlgQzsMIoazaL5GzA1uFixU+/AfllBQlxj0VamW9wWg0a9xwvDs
	 zmfqzaP7bQE31ElvpWtkQcuRczA4cz1E3jh6K9ISdvV68kULFdxC1Id0hkWtHhDtdjfu8
	 WWUR0XdfbHctIgmv0OhvQZbzUGEjwgzlnS0ThnKIXJnFf8FMdUgXd1XrcPx+e/RXcp81i
	 Bj/oRSeUiCXLNe0Uu/Ib95Orc98hsB7f/TXHb/GcPXbOdQZvtEtRMdQxcR+E80XAnjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jw6gEbtq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B0B606A31F;
	Wed, 30 Dec 2026 14:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jw6gEbtq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=myVeKtEfdaKeEEYFAMQxbHtxfqKjfAC0mxbfPOhBX4E9QmzyOgxTSaJggHTu0lYg/N1iCWTpoIFxTyIGvZWBZtS2r8deaHW+Dmv3zTmusVE2hlM9sT93b+pFA0dCOMoM7dQWwEVu0sYWVpjGNl81puPCMTN3RMNAJ2J5ZMMayIsY5QdwwNWONNBXx3xWxrZW2/eEnWrkyg1jy6yE6587owNG44uyFXR0yYE+OrL80bo/VujpcJm7hlJYJezdHZjWk5WIT4d0CHDXeJxa6h9r96jMUXuoOJpRgDtEgrxDuxtU4COdUBvkfFR0CI8q8qQAGewBhJtQ9ij62e6aQdDcZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=azlz9tCnDOlwM2FSUE7w2ZGwoCpoNx4ZOhC+qY2YjUw=;
 b=NmKNDLbi/sYMND1m0JQYjqWTKf/LmOP7KKAOaZMbqhJQr5T1SJYCQJ4/bfaTos9RT+s877t803bhOwOS0S6Je30Dp+dv0h0EDcBkvoGojbgx9sKZuM05Ov26RF7n/2z/ksVwMgi1d0etrp8XXKFwoZ8aoEGu4ZR5FgoLATfDS1bPtK0tBT/iNlNZtm1JLom92ffYJeoaoSrBpYVWjbZ5HsSfYnm3jkS7AKwcvR6lL55E4J59mfxPpuAk5wJnNnaTwOurI57capPhppNlIRvZJKsBQB6fAeaFWx911SFN3B/KZrceDuKnnofgnD9QsldoTYA4xaTKQrLYk7ZEAsax8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=azlz9tCnDOlwM2FSUE7w2ZGwoCpoNx4ZOhC+qY2YjUw=;
 b=jw6gEbtqgMPsCovuDwanZwq02dlRH9B3ZQwTJUsSzp5I+pp5FP+keZzVjJuDFfEO/bCr5JGDhOXBhIHpq0KHKFyugttNNHp8TjUejHJqrgHixcjMSo9n7YEOGpU3kaC6JtSperiTUeflRQDBgq+h2Z2mnDaFbEIUKm5A0v3ZmRcLrGYmpN6wEID+Gn5+mZmc5b8Gbsg9YwF8dOQROjE5MUdbLUrAQtozDqOGGyjmE1gNejuqQDed5ilxnsS314AdE3nL5NWqyxsMs5cuVvKlNkhkLz1U/E1uJIr4THKLKhQVVtolO/BNPmoIAIfTPcpOncyuODr8WJTJ+SKxUttCEw==
Received: from BL1PR13CA0009.namprd13.prod.outlook.com (2603:10b6:208:256::14)
 by PH7PR12MB5904.namprd12.prod.outlook.com (2603:10b6:510:1d8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:49:09 +0000
Received: from BL4PEPF000003F5.namprd04.prod.outlook.com
 (2603:10b6:208:256:cafe::4e) by BL1PR13CA0009.outlook.office365.com
 (2603:10b6:208:256::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.1 via Frontend Transport; Wed, 30
 Dec 2026 14:49:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL4PEPF000003F5.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 14:49:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 06:48:51 -0800
Received: from vdi.nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 06:48:50 -0800
From: Chris Babroski <cbabroski@nvidia.com>
To: <andi.shyti@kernel.org>
CC: <asmaa@nvidia.com>, <cbabroski@nvidia.com>, <davthompson@nvidia.com>,
	<kblaiech@nvidia.com>, <linux-i2c@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND v1 1/3] i2c: mlxbf: Fix master GW corruption from unmasked SMBus flags
Date: Wed, 30 Dec 2026 09:48:29 -0500
Message-ID: <20261230144829.45646-1-cbabroski@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ay7y_B2LAC9Oj4-O@zenone.zhora.eu>
References: <ay7y_B2LAC9Oj4-O@zenone.zhora.eu>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F5:EE_|PH7PR12MB5904:EE_
X-MS-Office365-Filtering-Correlation-Id: ca539b78-bc05-423a-0359-08df66840f3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	jpe/Yr9jRRO4azNS3pfDvuDy1vrsfTZGYt4M2a57W++Ak8qpEWTxdd+0TcWCFhHSS7HutnIhkC8PeFy4J9egORc/e8hl+uwGEL+R+AWbpM6hUr5gk+jnwiZD2wheIo9QP3h+HCcPqj9bHOQni8sS/JFPUJKM3FyDZdvFnpN4z4QV3VRALhsGgf6x4HbtJY7goBIY3uHpLRFZFvyR9wEIfeFp6Ljt7ZaGpLhAUdilzmOUGP2KLrygMLkSxpGbnThlex2LH1YPXQUywhQzv91xhi94Lup0Dx5n7RhOzlWjPh8BlDq4IADGlNZBvpZC0wARTAnVLllinjvx2r9yyZDS97lvC6VsT1/46yZzvnqZ7AN4/0ssW9p5fegaF3CCbe+zK7YOBmKQ0UsIt6hXdJ4+BCZ08oZAnYEyBCpoVNwdd0EzVhQnzDrxPugOwm/9wvo+WdsicxgFCApHs4Ta0DYxD4cSL0VgSZdLGIMBgZzKVk55jL7TMM27iR0QrAe0Jnz4sWvheQScBwwAiZAHGP84ReqzNj+XMw96QTOHlq4CsKru2wXOLjasvDVxpHSoMOMyimVkraWnT0tN8x00o/KptFXCnPObl4efCyRKl7bK9dbjA43sPEUBkr0McRwhCs6c2+u6BxhNku+Kt2DKVUC9hNADjd18m0KiSyyLqsgda1eYYVB18vMRuBalRKhwcdSp5eYNM02oHelw78aCF9QZaQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZU7oT/T6WlMFNC+x3X2mC/jg7It1jifVQ869EgzCg2U4gRCM05WuveMCADdLxtg+wK+8iufgAw1Gt5HfozPS41o6a5aCHWB5hQpmvHsxpCornnpfifRk8/hyw7i4DubGJIDOSlKse33mWFtVL8714+KYYoev0o9K7FJr2lAZbUfrZ2GtW5GidpcD0rbiocQpe1PnIufYGoXovt8gXx0MHmu/KkOEf92HNYPiwat9CdU3sx5byXDYhqEyJCrbwZ4mvBQe0d29gS+7/4rqqI5QNhEIxBzdDXjSGtMUfoY4Limz6bZtxupvNornOwYN0/DD4kmOYffJisboCp5Brfqso/6hrOoqpIl0U79dtd1oKu/rLIxCFMqMAtb1J0uBeNq6UvFiexX4wGrzk596TGVcD5KLcO02B1WZ3inV2T06uDNNvclZvlOlQSIJBIy6eGot
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:49:08.5487
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca539b78-bc05-423a-0359-08df66840f3e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5904

Hi Andi,

> I think this deserves a Fixes tag:
>
> Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
> Cc: <stable@vger.kernel.org> # v5.10+
>
> I pushed it to i2c/i2c-fixes-2, please, let me know if you don't
> agree.

That sounds good to me. Thanks for merging!

Chris
