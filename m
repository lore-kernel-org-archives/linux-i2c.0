Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598486;
	b=I5sOKrntHdooBQZEPpqnghQNJZ8xpZFv84+VtxFD606HDdsj3QdHmmolbq/JC16KhXng
	 6/CIZVelpBWiI9brNkD53qlaAU45IvRPzjooX6mxOi+J+89aLnIMiIMbNzVaYDJUdpake
	 GfvzKNxENDQMTiYOJ5/aWfplEVXcV+EtExsErgee/ikiBS2A3q78d2C1nfs/kjAaDsCsv
	 nINL8Z5kjSgKtJkt+wZECGoOtbFVsMQGKlWURmhwjuSP2Kx6IPdrk56FhhvxYkbwHR8fy
	 +F9ZF114MoJPhWEg42GUv0s8OYzTauE3BiEoF2Nj8h54HURZuwsvjRBFS/qkGVNoXKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZNuJFVOE5R+oKhEpaES9QmXwrM4gADikmEK3uHS1Cb4=;
	b=0Z5IUcRz5x2Sbt+6/aHRLWJR4ROBD16tByeMz5yOfDnxglWH1p6GQUjadK6rUkwLPv3j
	 IdGe1AwZTF5471+rjMsQnG9jtyqAyq+njF+Y90xlX3VrAzkDmN19XwEWjppVG9ikTYeQe
	 WA5X8PE+WrSJo0FgrsJm9Q3RYFcqsISvBLwniu/o2mYPENuk1ahenoagQiBu5zn3dfyB0
	 IXm8cwEKtJWcr3tqFQFJuJLZeqgmjf1s7JeStVsk4eOFgSRColf61KYkwdNrXBcPQezNQ
	 w+SWLrMaLd9nA8dYxtYK2ffgNN+/XKrZEexgJMKRqyhis6LvW8UmaaK1iJyb88CAGvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XjC85Nhv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DFnaflhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BDD606A696;
	Fri, 18 Dec 2026 12:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BDD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XjC85Nhv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DFnaflhD
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgb7J3535080;
	Fri, 18 Dec 2026 06:54:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ZNuJFVOE5R+oK
	hEpaES9QmXwrM4gADikmEK3uHS1Cb4=; b=XjC85NhvE8OzXsCSmL50Js5JCY6Lt
	bYkU1UJ0IP5pxAjQ4MOjao9yhpITZf3ual54wmp65yIBh1ZCGdCaCd09JOKjfzW+
	UOVgFhpWgrTaaqJT02ZEwDS/LaUMndJzQF8erxZ8CoQ/AcL38MJBV13Vms6MOsIZ
	NrFUJXkhbWu4xILdGzaPAqhuf01IMT0fSvtKGBAC8pzAPfAC6HPjA+52GVp885ck
	VadslSyDvy1FO6AGfy6n5ftW/ta2vrJQFj5BbKtX3jFE0qUc/fce1hT8sQo9j5Yk
	wpBSgQ2NmBIZWcWpJJK3tzTpiwc+lK05CUCDvdDVqnT1IkdNBPgaRu6Xg==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010063.outbound.protection.outlook.com [52.101.61.63])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jn26yrt7h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:54:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w8IupBW6qovlGFIUzbXeZ8ohHEG6VY/L5fBJP5sSN1r9phHvqya/4HCEmSD6fQA65s7IaOKc6OvTK33KXd73/fcFYUfs2RGvZIMUoWuzU07yi0a60UBoM90NPqnDRUkYwVQF1iS98DJtVx6h7aucNfQf5xOBOWChGKi0rDqFiE8U6yeYO2GNw990lgG9iwjpbnAsPmLed5qqWHb09eWbaOO+azSq/5nKAtyVQYEAvimg+aMRWOY97MO2T4xYHefZzOv0fA22EpcNu34eC1nisEP+zo/HzTQSP9iOPIMVWYMi75BKuPEZp2XlQcOifzbXTkPGHJTFHgttd0gQ1+2pzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZNuJFVOE5R+oKhEpaES9QmXwrM4gADikmEK3uHS1Cb4=;
 b=epsP6uuc2CpnV+d/UM8bkRjhQpLtdnJlkOx5b0jt+dt+8uzKItuMiYsfrNqA+ShPjSyiWwta+ATYoRlcdj3lfegQpLKFM8j1cBj37lw0lQcC1rtsAxX2w75a//l50SXAuPfoP8xn2oGhtH8+eU57wKtaDo5O95FMmDnMbMsYgFrymGpjXU1kq/AemQ+tEoFBN42Hwj/iiCnzc5IkWfyep8wdDyJjw4GiGqBqvjxuePqF92Gw0s1jUMv7F+pjmEU2KYiYrqVBNFoyb4PTMCdB5hQIejMRURj+60oh24mJFggKij1V3WXNYKYHz+iVa/+Omro4NAkx7ppf7JLkCmtK0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=starfivetech.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZNuJFVOE5R+oKhEpaES9QmXwrM4gADikmEK3uHS1Cb4=;
 b=DFnaflhDqBBr2mUPn2ByvrZNAuWuOkMaSW8ee7bJtaNBUFb0TZ+xqoO9zK3rkvtnVXS5G+MaAf7TsoACbD6vM05eVA9+kveDZ1R/TDi0vxS+hDzGSD9bdWJTuF5/I1BzhjRF5sx+yhAYHLmKeopd3xCPuXsB1ITtYpBwG2AJ4Ns=
Received: from CH2PR12CA0020.namprd12.prod.outlook.com (2603:10b6:610:57::30)
 by CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 12:54:21 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::56) by CH2PR12CA0020.outlook.office365.com
 (2603:10b6:610:57::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 12:54:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 12:54:20 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:03 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 06:54:03 -0600
Received: from psdkl-workstation0.dhcp.ti.com (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BICrwae3554166;
	Fri, 18 Dec 2026 06:53:59 -0600
From: Aniket Limaye <a-limaye@ti.com>
Subject: [PATCH v6 0/5] i2c: Add Synopsys Advanced I2C (DWC_i2c) support
 for TI TDA54
Date: Fri, 18 Dec 2026 18:22:43 +0530
Message-ID: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJssJWsC/4XOy07DMBAF0F+pvMbInoxfXfEfiIUfY+pFm8oOE
 ajKv+N0UYgUwezuSOfO3FijWqix4+HGKs2llfHSg346sHjyl3fiJfXMQIAWTjo+Ja+Qf1zbVMm
 feYHIk4jaZKkD5sg6vFbK5fNe+vrW86m0aaxf9xuzXLd/1s2SCx5EcNmYQNKGl6k8x/HM1q4Zf
 nlQux66By2NVaQsumHjh//90L1CTAbJOch54/HhpQCz67F7CkQ+W5OklRuvfnyfXa/W/63w6I1
 xAfDhl2X5Bi9cWcexAQAA
X-Change-ID: 20260919-tda54-upstream-i2c-d0c67f16b4fc
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-i2c@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Aniket Limaye <a-limaye@ti.com>,
        <gehariprasath@ti.com>, <u-kumar1@ti.com>, <broonie@kernel.org>,
        <s-jain1@ti.com>, <andriy.shevchenko@linux.intel.com>,
        <lianfeng.ouyang@starfivetech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598438; l=12252;
 i=a-limaye@ti.com; s=20261015; h=from:subject:message-id;
 bh=8NlmXlEQZRcZoe9mc7Q57cdKWy7BdLdSwsRozplYpaA=;
 b=bgMVUTfAii0s2xLRRXuWkjsvzDh6WkhUBXdj6+qg8yyzWFRkLFCEr1Z7hhc1N1gzkbqSGLQNK
 hCSWeOHO35dCWRJULNd2ipPirbpgY0wUtjJOZg0hsIMhdOFNXgWVDRW
X-Developer-Key: i=a-limaye@ti.com; a=ed25519;
 pk=n08rZiCmdy5/1c6+3QoI+fu2cHoQt9cw7543u1YgAyw=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|CH0PR10MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b638df1-4d61-41e1-e181-08df5d0608bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|7416014|56012099006|6133799003|3023799007|13003099007|18002099003|261026140227099003|261028144727099003|261022105027099003|261009221727099003|261102123227099003|261022075727099003|261009220027099003|261021123027099003|261022113327099003|261021121427099003|261009221227099003|261009223027099003|261009223327099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rLQG59gZsWVBLqMoZM2e7e4NFN8xgz0+Cfn13dyf9LZKdD7WmJDzn1aPKhiVGZ+eFz2r2GN9ZZT2ypsachQTba/qga9wAHpat5SNlGPmdUGztCEhXNEy0P1JCOmgdJU3Zjn1d2uZ7L9BgloGSb68EypbtpLsbUgHYYYKaVstVTSSAEpSQsIdF03KLjLzMkEmTJw8Xn4Tm4odiqzypXoOT57FIdVWSydHGFFhlIbl+TfF2O8+WkKri9hhzApwGdiAjZni8iz9PcuM2rBt2uHABsLTHru6NqLIjWsxEWeWc8l4pZA0UxoexwzDeeA2/+V+iQ1mHM1MBlXCsS0i9RY1pE/e44KhtkS2GhQEjFxe3gI2epdXJQFAmUn3XpAVQexzk/GIItp/21Kv7xn0G6yZzBaUWAYQQq7UYY9IC3hCJvw6ezbcxuvEqowchWZ062Y8NjI9wDcVLlU4aw96WaOiKHoqc40Fapxh5AK3P+CM1YWCZ88d+5rFoTE1xO9ZGoFDvBSlaE33nPlV4KUuJwtxwlYviHXaP8jotfQWSZB7k1ar6UjXehFuM2li1QMmQIohDQT1NAKCy8f/f1DOEQMSGKDQCEQHFTq9siu3pY4DPazRQXYknxFtxWxxJqybzOYem2KGkhjUoU3MQW78Hk0hwg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009221727099003)(261102123227099003)(261022075727099003)(261009220027099003)(261021123027099003)(261022113327099003)(261021121427099003)(261009221227099003)(261009223027099003)(261009223327099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CM3WAc2YM335puiNtNBMYm18ZGmh7SklU6jEFzcbZfmex89PfptfG+yjrBp8wglPz0RlPWx41P5I65pcKiGOyK1IOVfXVmf/JeJoLYF+FRJTVzUdojccOxgjoWC4Ktftwe5b/dViXi5AelQ/RwVFmFCk5Se+eZntYFrREWuvAof+dZ8Yd6euYbnI5JjwRN17S1N8rxQjgONYneDBYJYLBlPubYtZvcx6M3qHfmaB6XQQsOQaYtZSEMfzOL+dFYdCDZItwYLszkuTjbdN8FGA0bOzhwCRoBN8T2ujZElroicm54hatlrTHxtkaXCXe5lp81U5/0gCXjUVuImowKUt18WOgsAkeVHV5gNoUyd2qzG9DazNopqyJ0i/h9Tyhi4yMivLtzRboeG0XfauoQyey2I+HqhiGE4Di6jxacRUzxpRzKH/wwyHy1gNN09nM25w
X-Exchange-RoutingPolicyChecked:
	EuSUgVh+rArfW5QFpfTzPWbwf1pAbVhEwtpIzPrvOhVffLRpoTIz/hLEKPVbuJ077LJg+w4Jby4QBT9Qh8YQQVX0/XzYIVrwcKHM3OFHFsxJYJRXv+1qDR0rK2/H3d6xkk6E8j4mc/t+AizTBMTwokXPWsiNEzWcp+OaHRml3Bx+Xye+JvaGZeWjQ0Mtohm0VA1nPTEMy/AtRfKkqsqMhDEyrD8dt51yndwVizj8J5Gn/46jFCgTdD6j6dxVmhSZo2nOtMIQ/jpDEoM5fYAVPfMETsQlHmi62MYhTaGfXdfiQ0llXxqOmdsefJ9wNBJVEXEpbE5PIFqwOb86d8G6qw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:54:20.6742
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b638df1-4d61-41e1-e181-08df5d0608bd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-ORIG-GUID: lRreqz88MZ7nFXH2BUKuMsKUXdgDS1B7
X-Authority-Analysis: v=2.4 cv=OvfaWC/t c=1 sm=1 tr=0 ts=6b252d02 cx=c_pps
 a=oA0oAqHEqr9/hfEU5FnDzA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=Bq6zwJu1AAAA:8 a=NEAV23lmAAAA:8 a=sozttTNsAAAA:8 a=1_KGQFZ6mjRfkinmT9IA:9
 a=QEXdDO2ut3YA:10 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXyiIHxIEsfa2T
 ctKLgMtzs6BkV2XB7sw3tEmfR2CY8we1W+EC8efGSpXXVzg95L0EMrNutk3P2PHMaeIOskOmy+T
 xjqk2FmM4ToIIjETvyBUkz3zQoW64/RE/dJtbh7kJ2jyGKCYuF6UkhSyZAJdDox+tvoIMk/8rED
 VhiypqnnxwSAElwPVIigPBQwicMGRcUojn+GKch1p7/xJDScshel28ARSZYMiozAG8eLOPmTvfC
 OJX/7WYM4YlonBcf+dXP/0OfLKGJ05reZhWIMy2Et5/vnkD/rqEs+n50eD8rYM3BXMWJRivyZ/J
 wHJnYGVrlUe0hS6dklr84VjxcmHtythfF8593BMJnlK/AZzOKkm193LlU4QRtT7IFiKo8J29wq6
 mU5MHAgzraIDpwXBHUb/XWX7pPmRXuRxk/66ZPG88NbOnmjAk0rTK3lV/MckQJfGH/9Ur0Z1EVw
 4ycB9H09xbxs69MuyBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX4mGSwQkujGgW
 n5HAPRo4GoarR2YVJq/2Q3HYLcHruq8R8KDc7P0UXI20wB4aYV+8m4NTu/g6IY0T1znCgJ6fCeh
 EFtb1VMGgA/6d9AtWCeBzhqVYNlwSNE=
X-Proofpoint-GUID: lRreqz88MZ7nFXH2BUKuMsKUXdgDS1B7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

Add support for the Synopsys Advanced I2C (DWC_i2c [0])
controller present on the TI TDA54 SoC.

This series supports controller mode only: no target mode support. TI
TDA54's DWC_i2c instance does not implement an SMBus block, so the new
driver does not touch any SMBus registers.

This revision also includes Mark Brown's Arm AGI support series [3],
adding reference-clock rates in match data, ACPI bus-speed limits and
ACPI matching.

* Dependencies:

- The dt-bindings patch depends on dt-schema commit d1fbcafd6716
  ("schemas: i2c: Document i2c-sda-hold-time-ns") [2] for newly added
  "i2c-sda-hold-time-ns" property, without which dt_binding_check will
  fail for Unevaluated properties.

* Why a separate driver:

Earlier revisions of this series extended the existing DW_apb_i2c
driver (drivers/i2c/busses/i2c-designware-*) to also handle DWC_i2c,
selecting between the two register layouts at runtime via a new
MODEL_TI_TDA54 flag.

This revision instead adds a new, separate, standalone driver
(drivers/i2c/busses/i2c-dwc-adv.c) and a new binding
(Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml), since
DWC_i2c is not register compatible with DW_apb_i2c. Based on review
feedback from previous versions, extending the existing DW_apb_i2c is
not attempted to get away from any hacks and workarounds added there
over the years and to avoid all of the complexity of v3 resulting from
updating each regmap access.

The cost is that the message xfers, abort handling and timing formulas
follow i2c-designware-master.c closely and are duplicated, so fixes
there have to be mirrored by hand. Sharing them would need every
register access, and the interrupt acknowledgment abstracted, with some
possible special casing; same as v3.

* Delta from DW_apb_i2c:

DWC_i2c differs from DW_apb_i2c as follows:

  - Register layout (see below): DW_apb_i2c uses a flat set of fixed
    register offsets. DWC_i2c groups registers into blocks (OPERATION,
    CORE, TIMING, FIFO, INTR, DEBUG, ...) that are discovered at runtime
    by walking a chain of block headers, each encoding the length to the
    next block and an ID that the driver validates.
  - CON register bitfield (see below): DWC_i2c's CON register has no
    RESTART_EN or SLAVE_DISABLE bits; restart is implicitly always
    enabled in hardware.
  - Interrupt acknowledgment: DW_apb_i2c acknowledges interrupts by
    reading from N dedicated CLR_* registers. DWC_i2c instead writes a
    bitmask to a single CLR_INTR register.
  - Shared SS/FS Timing registers: DW_apb_i2c has separate HCNT/LCNT
    register pairs for standard and fast speed. DWC_i2c shares a single
    HCNT/LCNT pair between the two; whichever value set matches the
    configured speed is written at init time.
  - Bus capacitance for HS mode: DW_apb_i2c modelled this through DT,
    while in DWC_i2c this can be read (100/400pf) from
    IC_I2C_CAPABILITIES.IC_CAP_LOADING
  - FIFO depth / high-speed mode: DW_apb_i2c has a COMP_PARAM_1
    register that can be used to autodetect FIFO depth and high-speed
    support. DWC_i2c has no such register; FIFO depth comes from
    firmware match data instead. High speed mode is always supported.

Register layout differences from i2c-designware (DW_apb_i2c):
(New driver does not make use of flat map like below, and instead only
stores offsets from respective headers)

1.  Reg offsets                         DW_apb_i2c      DWC_i2c (TDA54)

    DWC_ADV_IC_I2C_CAPABILITIES         NA              0x10
    DWC_ADV_IC_I2C_BLOCK_OFFSET         NA              0x14
    DWC_ADV_IC_I2C_CORE_HEADER          NA              0x28
    DWC_ADV_IC_TIMING_CTRL_HEADER       NA              0x44
    DWC_ADV_IC_FIFO_CTRL_HEADER         NA              0x7c
    DWC_ADV_IC_INTR_DEBUG_HEADER        NA              0xbc
    DWC_ADV_IC_HWID_HEADER              NA              0xf8
    [DW_IC_CON]                         0x00            0x2c
    [DW_IC_TAR]                         0x04            0x30
    [DW_IC_SAR]                         0x08            0x34
    [DW_IC_DATA_CMD]                    0x10            0x80
    [DW_IC_SS_SCL_HCNT]                 0x14            0x4c
    [DW_IC_SS_SCL_LCNT]                 0x18            0x50
    [DW_IC_FS_SCL_HCNT]                 0x1c            NA    /* same as SS */
    [DW_IC_FS_SCL_LCNT]                 0x20            NA    /* same as SS */
    [DW_IC_HS_SCL_HCNT]                 0x24            0x54
    [DW_IC_HS_SCL_LCNT]                 0x28            0x58
    [DW_IC_INTR_STAT]                   0x2c            0xc0
    [DW_IC_INTR_MASK]                   0x30            0xc4
    [DW_IC_RAW_INTR_STAT]               0x34            0xc8
    [DW_IC_RX_TL]                       0x38            0x84
    [DW_IC_TX_TL]                       0x3c            0x88
    [DW_IC_CLR_INTR]                    0x40            0xcc
    [DW_IC_CLR_RX_UNDER]                0x44            NA
    [DW_IC_CLR_RX_OVER]                 0x48            NA
    [DW_IC_CLR_TX_OVER]                 0x4c            NA
    [DW_IC_CLR_RD_REQ]                  0x50            NA
    [DW_IC_CLR_TX_ABRT]                 0x54            NA
    [DW_IC_CLR_RX_DONE]                 0x58            NA
    [DW_IC_CLR_ACTIVITY]                0x5c            NA
    [DW_IC_CLR_STOP_DET]                0x60            NA
    [DW_IC_CLR_START_DET]               0x64            NA
    [DW_IC_CLR_GEN_CALL]                0x68            NA
    [DW_IC_ENABLE]                      0x6c            0x04
    [DW_IC_STATUS]                      0x70            0xd8
    [DW_IC_TXFLR]                       0x74            0xdc
    [DW_IC_RXFLR]                       0x78            0xe0
    [DW_IC_SDA_HOLD]                    0x7c            0x5c
    [DW_IC_TX_ABRT_SOURCE]              0x80            0xd4
    [DW_IC_ENABLE_STATUS]               0x9c            0xd0
    [DW_IC_CLR_RESTART_DET]             0xa8            NA
    [DW_IC_SMBUS_INTR_STAT]             0xc8            NA
    [DW_IC_SMBUS_INTR_MASK]             0xcc            NA
    [DW_IC_CLR_SMBUS_INTR]              0xd4            NA
    [DW_IC_COMP_PARAM_1]                0xf4            NA
    [DW_IC_COMP_VERSION]                0xf8            0x100
    [DW_IC_COMP_TYPE]                   0xfc            0x104

2. DW_IC_CON bitfields:

    DW_IC_CON_MASTER                    BIT(0)         BIT(0)
    DW_IC_CON_SPEED_STD                 (1 << 1)       (1 << 4)
    DW_IC_CON_SPEED_FAST                (2 << 1)       (2 << 4)
    DW_IC_CON_SPEED_HIGH                (3 << 1)       (3 << 4)
    DW_IC_CON_SPEED_MASK                GENMASK(2, 1)  GENMASK(5, 4)
    DW_IC_CON_10BITADDR_SLAVE           BIT(3)         BIT(8)
    DW_IC_CON_10BITADDR_MASTER          BIT(4)         BIT(9)
    DW_IC_CON_RESTART_EN                BIT(5)         NA
    DW_IC_CON_SLAVE_DISABLE             BIT(6)         NA
    DW_IC_CON_STOP_DET_IFADDRESSED      BIT(7)         BIT(10)
    DW_IC_CON_TX_EMPTY_CTRL             BIT(8)         BIT(11)
    DW_IC_CON_RX_FIFO_FULL_HLD_CTRL     BIT(9)         BIT(12)
    DW_IC_CON_BUS_CLEAR_CTRL            BIT(11)        BIT(14)

The same IP is also used by the StarFive JHB100 SoC [1]. The block
header walk is meant to accommodate such SoC specific layouts, with
their own compatible and match data.

[0]: Synopsys Advanced I2C Controller Reference Manual (Version 2.00a-lca00)
[1]: https://lore.kernel.org/r/20260527085039.44435-1-lianfeng.ouyang@starfivetech.com
[2]: https://github.com/devicetree-org/dt-schema/commit/d1fbcafd67168c1f736d81f335a05e18183148c3
[3]: https://lore.kernel.org/r/20261210-i2c-agi-v1-0-619a45558b36@kernel.org

Signed-off-by: Aniket Limaye <a-limaye@ti.com>
---
Changes in v6:
- Include Mark Brown's Arm AGI support series [3], adding
  reference-clock rates in match data, ACPI bus-speed limits and ACPI
  matching.
- Add the generic "snps,dwc-adv-i2c" fallback compatible and use minimum
  2-entry TX/RX FIFO depths for generic matching. (Mark Brown)
- Drop the ARCH_K3 || COMPILE_TEST dependency so the driver is available
  on other platforms. (Mark Brown)
- Queue only the length byte for I2C_M_RECV_LEN until the block length
  is known, so STOP can be placed on the final read even when the
  initial message length exceeds one. (sashiko)
- Mask TX_EMPTY while waiting for the length byte even if the message
  buffer remains pending; leave it enabled until the length read has
  actually been queued. (sashiko)
- Disable and synchronize the IRQ around recovery and reinitialization
  to prevent handlers racing with clock/reset changes. (Mark Brown)
- Include Mark Brown's three Arm AGI support patches: reference-clock
  rates in match data, ACPI bus-speed limits and ACPI matching.
- Link to v5: https://lore.kernel.org/r/20261111-tda54-upstream-i2c-v5-0-280a4a779b24@ti.com

Changes in v5:
- Drop the local i2c-sda-hold-time-ns declaration, now provided by
  dt-schema (needs dt-schema commit d1fbcafd67). (Krzysztof Kozlowski)
- Drop the unneeded mod_devicetable.h include. (Uwe Kleine-Konig)
- Keep an invalid SMBus block length in the buffer instead of clamping
  it silently. (Mark Brown)
- Read IC_ENABLE before the raw interrupt status in the ISR. (Mark
  Brown)
- Recompute RX_TL and resume queuing after draining the RX FIFO.
  (sashiko)
- Mask TX_EMPTY for SMBus block reads only after the length read is
  queued. (sashiko)
- Keep the RESTART request when the RX overrun check stops queuing.
  (sashiko)
- Mask and clear interrupts before gating clocks and before requesting
  the IRQ. (sashiko)
- Do not touch registers in the ISR when runtime PM is disabled.
  (sashiko)
- Link to v4: https://lore.kernel.org/r/20261027-tda54-upstream-i2c-v4-0-ebeeaf87d181@ti.com

Changes in v4:
- Drop the approach of extending the existing i2c-designware-* driver
  with a MODEL_TI_TDA54 variant. Instead, add a new standalone driver
  (i2c-dwc-adv.c) and a new binding (snps,dwc-adv-i2c.yaml), since
  DWC_i2c is not register compatible with DW_apb_i2c. (Andy Shevchenko)
- Drop the snps,tx-fifo-depth/snps,rx-fifo-depth DT properties from
  the new binding; FIFO depth is now tied to the compatible string via
  driver match data instead. (Conor Dooley)
- Link to v3: https://lore.kernel.org/r/20260925-tda54-upstream-i2c-v3-0-544d74e992ff@ti.com

Changes in v3:
- [PATCH 2/3] Revert to special handling for the max_register in regmap
  for MODEL_AMD_NAVI_GPU instead of unconditionally including
  AMD_UCSI_INTR_REG in the legal regmap range. (sashiko)
- Link to v2: https://lore.kernel.org/r/20260925-tda54-upstream-i2c-v2-0-261785e58493@ti.com

Changes in v2:
- Rename compatible/flag: snps,dwc-i2c -> ti,tda54-i2c,
  MODEL_DWC_I2C -> MODEL_TI_TDA54.
- Move the Reg ID -> Offset mapping inside the regmap functions such
  that existing calls to reg_read/write are unaltered. This does change
  the reg_read()/reg_write() functions to take reg IDs as input rather
  than their physical offsets, which also requires updates to the
  xe_i2c.c driver to handle the same mapping.
- Remove i2c_dwc_has_smbus(); just skip the SMBUS_INTR_MASK write under
  MODEL_TI_TDA54.
- Link to v1: https://lore.kernel.org/r/20260919-tda54-upstream-i2c-v1-0-b0b9f77be18b@ti.com

---
Aniket Limaye (2):
      dt-bindings: i2c: Add Synopsys DWC_i2c controller
      i2c: Add Synopsys Advanced I2C (DWC_i2c) driver

Mark Brown (3):
      i2c: dwc-adv: Allow clock rate to be specified in match data
      i2c: dwc-adv: Read ACPI bus speed limits
      i2c: dwc-adv: Support the controller on Arm AGI CPUs

 .../devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml  |   75 ++
 drivers/i2c/busses/Kconfig                         |   10 +
 drivers/i2c/busses/Makefile                        |    1 +
 drivers/i2c/busses/i2c-dwc-adv.c                   | 1422 ++++++++++++++++++++
 4 files changed, 1508 insertions(+)
---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20260919-tda54-upstream-i2c-d0c67f16b4fc

Best regards,
-- 
Aniket Limaye <a-limaye@ti.com>

