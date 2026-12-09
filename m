Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810515;
	b=JAm8MvPOTokQoQBpBrwGDlC9NsLE2391Jh2AI7W0axCgQfyb6LtR7QemNxQFeNomLLGj
	 Rma3KEYtVMcIB5AUGYvbRbi1Y4Cu6JbAgbOyNyT/PmN+DeBakemPFB1XFWYBoe0Yca2wo
	 dZ4m8OJz2Csx2A0vmaUbm6lidHhH9NqZQ3gjug/XNFDBw0FAFKu9IkEmZQ6fHj+vrYYO4
	 1Nt5Cm3UukDJzkVOxV9uIfQ1FGtCr3xj77frz1uLGcr4hZrI7/QotH+6srvgB1jMqYHDj
	 IkvgF5AzC5JnLSLdf8x/0y/yTGIyq7Ngbnuou3wGyo5l0DXz98W+ZgCyB+yEtV2dxaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w0+sPI7WI7fIAGntHeXOsddWQz4HYCSNLwhoyhHxkuU=;
	b=C2bAYVy9EiowuKO5Guvm7MVz3N9kljg1xDx1WfiyxM4f+7HzO07NrKYwCyEP8KaLmj/R
	 QdEhy39R+dNoZ4NtnevQrQirEG3Zj7XV45ixq5wGDup9SDdbP6fmvrb1UI9QFXoSCH4c6
	 Qf34TAXtpSi05MqGGcMCtk7EQrdZA+fxRCDK8ECCrCSUfGBu9L43SI7xF63Y0RKPgxWyv
	 iI/Vs/NrnCNO5hP+XzAI5QbOP4Y7IjWuiSwn0mKy5tyopoNwK7leW4YYw9VU2s8UrQOON
	 1CyaOi9xtYe7AbzdypzzIvgNv41B0ddmCNXAZewsDoEuSoIggD6HTKbBNhEUQ8kNjBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bI7eTeLb;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="D5/WcWs4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD3E606A330;
	Wed,  9 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD3E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bI7eTeLb;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D5/WcWs4
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a4j8435599;
	Wed, 9 Dec 2026 04:01:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=w0+sPI7WI7fIAGntHeXOsddWQz4HYCSNLwhoyhHxk
	uU=; b=bI7eTeLbBaiDSVHUERJBqzoPumOw5pCt9LzU4tNlPrp2Lf4xZlk8JKNUV
	As6IhoEJCaP0Kol93gcEhulvqo18S5+jD8S9cfxYfXXYOcUeqjIVDAbums4YoFkC
	0P2jz0W8WDnZ8NND87ociYZyOLc40GIKvdRr4/k1NBoTUU1uUmcT+SUYErzIUfCC
	ukWtR+8F5TmAH3zzPVjwzVvdj4nmmocX0mhJrK85k/Sleuw0s0KhRFZcYsWRVYJd
	P2CBZ+uVsDubri3qXup/2SSb4yan7KPv0AGw+AaWwqAoaYgARi9FfKSrxGGrZIq/
	EbBUOponMiJZHUJCqm/9YsDW0gXuA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011045.outbound.protection.outlook.com [40.93.194.45])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jeur7tp3c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 04:01:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LGIgL4Hyj2M+N5XjXwKIBGP4+ozA+uPJYhPNYSWuyNR45ujsOCTkNLiFSUOqg0gQdg9dKIuC0wAYPmK4pzm7jLczaPNbZVRUPvAsSUNhu0gTNOMx0Mtz0RKhgAa7DCcZmKnmWxeQw2S1umTxPur5xBC4Mta111bBHsSz7twtVLMeCn8Ti1d5C6g4ae7vhO+hoBgoUl1KgwiCOI/SPPcsHajvZ9TxjfC9GLpsV99ZVkz8OOe58bp+sKXW6OItBcgKJXf4g1IVtRUIQUn6p4/tZJW2nr23896XrQQFejlwROkPz+RCucBXxsV+O2lzxa1lrjxWERPesHL5pjxjoTwtJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w0+sPI7WI7fIAGntHeXOsddWQz4HYCSNLwhoyhHxkuU=;
 b=JBI30FmSRwnkx6uhg7ZOpkE8tVXGE8ruT6EFHiQP5+gT6FaRLRsDE7fCasuVzwFuoKEf+aCLFTMSq0Y892IcZsRk4OfHdgESXBrzivo8E6TPOlznZHbmUnDzrTElzZ/6gPVd4Ex0gA3Op9uNcTjQYz+Rw3XkEFES9IPeJdOerO40Ug5BTplWROcn+/npyZs+yTWV9cL6pDgffrI0bTPmvlH/yFNb9fbY4H10dWnpCjA5S/FubmCMxns7LAlhyictAvGhyxeJotc6l7wcmk/meTDGBfNIQP6DwZzqEgz1Ld5/Kk97pY5xgcCKY6lUjiLdY0Ahmn/hvgT+aSm3cU94Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w0+sPI7WI7fIAGntHeXOsddWQz4HYCSNLwhoyhHxkuU=;
 b=D5/WcWs4cKtqbkgkbEdn/FUxNpY6WFFpyOmrdD6x1C0ws83RWjwRYLyVulYtKQFpM3NYcRyFrUKynNyfmTMaSBD2dEbXsN6QMzU4EmHNK2jY7aQmvbS0ffpnrVetgzNyIHNskBcU3G0PhN0LVULy8G58BXfNdxgnMzlUMIEC2ko=
Received: from CH2PR20CA0017.namprd20.prod.outlook.com (2603:10b6:610:58::27)
 by CY8PR10MB7123.namprd10.prod.outlook.com (2603:10b6:930:74::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:01:26 +0000
Received: from BL6PEPF0006C3DA.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::aa) by CH2PR20CA0017.outlook.office365.com
 (2603:10b6:610:58::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 10:01:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DA.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 10:01:25 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 04:01:00 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 04:01:00 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 04:01:00 -0600
Received: from [10.24.51.24] (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9A0uWn2101902;
	Wed, 9 Dec 2026 04:00:56 -0600
Message-ID: <af910e71-4f7b-4f27-b659-4c5875d6dce5@ti.com>
Date: Wed, 9 Dec 2026 15:30:55 +0530
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] i2c: Add Synopsys Advanced I2C (DWC_i2c) driver
To: Mark Brown <broonie@kernel.org>
CC: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, <linux-i2c@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <lianfeng.ouyang@starfivetech.com>, <s-jain1@ti.com>,
        <andriy.shevchenko@linux.intel.com>
References: <20261111-tda54-upstream-i2c-v5-0-280a4a779b24@ti.com>
 <20261111-tda54-upstream-i2c-v5-2-280a4a779b24@ti.com>
 <9c6d2830-f502-4b88-84fe-59f2dfb4e71e@sirena.org.uk>
Content-Language: en-US
From: Aniket Limaye <a-limaye@ti.com>
In-Reply-To: <9c6d2830-f502-4b88-84fe-59f2dfb4e71e@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DA:EE_|CY8PR10MB7123:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f13448f-9d65-48b9-e4c6-08df55db631f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|261021135927099003|261028144727099003|261022113327099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	I6gPs3sfyayxqYD6L2CQgGn+V9Rfl5sZjodiae0YLx52+1s5jVYzQZbkw4mtcadz7+ZxOenMUGGLlixONXXfGJw9UFLSRK6P8pHv4jHwRIoILDz2hfBgkiAaZ0cAnixvpcxnKDHkZWyp1Bc9woq6MyQBf/fXTibiwtJu5ueQQbU4odTS1TTpWk563v6KlG4yUbhpch/TmewHVas0d5l+ZdkCc+uSBNg3DXBtEdlV2WqT0+sloMxqPtxgWGVLDAu9Bhd7ougvz2ddbKPd1KZB3QWYFXgbIFc/Mp/nIoHOGXM4iqBSBG0uZo7hMvoXUmlmPIXzZ/89tx4wbffLZ+JdL4qjY8SlB7/ct9asG3gJf2W8XuDtbAkQjW9O2lEpFFSG5KXVIC5TLNaEwy2ZgQBM/EuNb5kmaCOLNygmsZunTamtXnZPjQQjBxlZidU6VXUICSdbtPp748YqKas0041mKuwSJI8QhM7d5BalHgeG1yzojG8qI6WylR4UmfClVHVvnvqVPD2Q8hUSv+IwaLikA60xemM6C+UfutBgjb8w29ytB561QIrqVp+zJ6cCIzNk8FkMw0TOjjWEhEobhdWxZPy6OJzHLKar+JOAxQCYC2EwkdDJr/eblzkgVC8dRu4Qs56atlzkSFivRRIMmIP6SpoMn/7Npjy5pd6T4to6W796+oGbi961Bgg/u8GS0UuORg5ZLadlGxOlFe8CPHa4Kw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021135927099003)(261028144727099003)(261022113327099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mrjk/2m4lTtjoTvTJBLsMJ1fTb4PlaabFk5Yu2/+XlME+BN7hidJlO7fM05uBXL6f/bW9Hjv2qdehyfkyfqYj++JnGJ27mm5FvkgESd4AeU6Pt9L4iY+s1g+D3q4rv2GFCpyMIDiDhZxs6V5UxoF+545AdGoKdGV/tfPf30dYaWYKyeysqFABLlEZeLKhzzHbCkLuEcjcCmIC7c6KHY7NUx80jOpQp28Nwo4kJGj0zg3eJkUfG3p4tls+2R60PseZTBIcWwx+wfXqJCBmakci5soQU2eVki1RjD5L4sUT0+gNjIX35ooGaeUOvT2IaSjATw7oPMqTKwvdPrvH2DHkDm+50S77EnW47xWuc7kgsfE6DR1uj89aQoqQdhb1YP8NBPHk/oz4GxQoPXa6fixe6oaFqk3R8d6mpajhgailazkVb+k6G/NvvHxsj1kz6wk
X-Exchange-RoutingPolicyChecked:
	M1FmTw0B5Wfg3qZtgNYEqCb8B7pOMgIZW/HJjmkjwu6wB0OzC9ovFIlvH1/pN63/H2b5GusaGQ0LTE5KDoQ/GO/VzQLLg8+kdA5US/V2y2Pknb9ipvvnfA6Vt3ADpjA9Gx/PGczDVRzvMXURbUiH0sKtYiXPZRsJkGVCC4IToxPtMuysb28OcGzd5PcxrzsGxYWcfl0noZM1U8JUzSZJQ831laPb/GuhAqhcam0um9Xene8KnOzSuKoL2XSVwXgj5li9QQ7Ee5aYLFZ9HDZrvAAdlOoUIvO7JCRhE+W8uP5xh69IiZk0XEnO1mcim9KBqK1KrXk0KI5inQLVgMfrUQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:01:25.7958
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f13448f-9d65-48b9-e4c6-08df55db631f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB7123
X-Proofpoint-GUID: BBXfNRbdjJhu--FfG-8bb_fT_0s82maV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX5pQ0wVOWbweh
 OXHir1pDQevHZYn4Awvb05u7NtHP5fxiUM93bPRkSN4OCW+WOcP8acLaRSqFdsPbUT4v8UQfhkx
 7lpAS9AIp22lZq4SQZWJaxRf3kZk0So=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXzqSi3T9TQ2bm
 vCHmg8PWSwUltHIFrTJB/eaiTmLEWQfT2HrQjk+IdrGVbBP9uvpypjNiBW8gQU9Fq10amMr8vmz
 srR7t1sC0MXNN385beqlc8ingWItrovUZmEnGLn83MpUYPpjN6jI5H5Q0zixZlW09/qQ0WjSDLP
 XyrXZK/VbqDD6Cb+8I4tE/iMseYaOmi4t0wgcM03ADrtQ5mob2CImxlAXSqef2APFdimREcFL+e
 CJ+H/yEfHcLAt1FsyeuNmxinS6TWkgek/E0DuKkzKGyQ5hYpHDTkUGTNPm4hce3JLVIQTz+yo8K
 7QwTkJiopWh3XCnzbWR+mlYQ2ob0ktZpJB0RHn8o3eZOazCiGCslWXD3V2ptDYJOB9fkY0+KXIh
 WhFYx0mLLuWkyYqFg77BEIVxIF4KcnOJIdqx4QP+dwnxOgIlRuuG/Wi0I29xIF8NN/zWVfRhwkO
 iP9P1eChaRSaVOCCWDw==
X-Proofpoint-ORIG-GUID: BBXfNRbdjJhu--FfG-8bb_fT_0s82maV
X-Authority-Analysis: v=2.4 cv=IesSymqa c=1 sm=1 tr=0 ts=6b1926f9 cx=c_pps
 a=z/rjtr9/JqYX5j7IdmSYkQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=rR9gtsKBi-2mMxjxE-8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036

Hi Mark,

On 01/12/26 23:13, Mark Brown wrote:
> On Wed, Nov 11, 2026 at 02:05:49AM +0530, Aniket Limaye wrote:
>> Add a new platform driver for the Synopsys Advanced I2C (DWC_i2c),
>> controller mode only.
>>
>> The register offsets are defined with respect to header registers for
>> each block. These header registers are discovered at runtime by walking
>> the block header chain.
> This is working well for me, the needs of my platform are not really
> demanding so that's relatively basic in terms of stress on the driver
> but once I'd got the platform integration sorted everything just worked:
>
> Tested-by: Mark Brown <broonie@kernel.org>
> Reviewed-by: Mark Brown <broonie@kernel.org>
>
> I need to sort some non-technical things before I can send the support
> for the platform I'm working with publicly, it's all extras to support
> ACPI enumeration and add the relevant device specific data.  Thanks so
> much for doing this, you've made my life a lot easier!
>
> Apologies for the time it took me to complete my testing here, it's been
> very hectic.

Thanks for your reviews and testing the patches.

I will incorporate the backup-compatible suggestion in v6.

Although I am also working through other commitments, so will only be 
able to send v6 by mid next week.
Hope that is okay

>
> One minor note:
>
>> +static int dwc_adv_i2c_xfer_one_part(struct dwc_adv_i2c_dev *dev)
>> +{
>> +	if (!wait_for_completion_timeout(&dev->cmd_complete, dev->adap.timeout)) {
>> +		dev_err(dev->dev, "controller timed out\n");
>> +		i2c_recover_bus(&dev->adap);
>> +		dwc_adv_i2c_init(dev);
>> +		return -ETIMEDOUT;
>> +	}
> We should probably disable the interrupt at the kernel level (not just
> the hardware) while we're recovering from a timeout, PREEMPT_RT means
> there might be some rather delayed interrupt handling still in flight.

Noted, will take a look when preparing v6

Thanks,
Aniket

