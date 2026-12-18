Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598486;
	b=gnov2FWRFkdVkRO3/uE2hVrail9z66eF0Edd0GRqZwRBOglzv1fqnm1+srY4xOw8N9Tm
	 yiESqSPy46TdWC1sAtl3jXPbsfLgDnyg58mUxSTmZjoCqX3YTPY1HpjXIgyYJOMXsBf5c
	 NYBpT+1IZLeBqTw/S4YLdfTUgcvItYhqz5DwPyAWSYaMIY5rdPMp4mSzz/y8Ez/4S4GKV
	 TOrqaLaim8XJ+ToIEuJFhPOehSEHQfz7b8FaNpKT9K4FlR9kTvvPjbZAnbB5hBS7Iz/RH
	 Zvxz12f/qcraMm0LJ4oErtMpPVLW+szf9hXLSHSNDAi8Wv3/2ROGsuPvAXLpYKMQ+cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5rCmi/LdRZShrXu6Cn/elqW72WWu35TFpzkSgafVyj4=;
	b=Bts12etfySpDhXXYqBQIaPIR9qurKid8S5+r+JJQHETKKgsk1FK4alZ60fL86prjvptW
	 GwOIF15A33jhn6mduTfXUAHjqCeu9r88PydXqA+LNPBpF6XzxTkthPPjtzkMT/8GRtSTS
	 vD1l/alb75O6TlZRsLv+BbJStLKs/VuxuZz1Ck0nKL4DeEQz3yKj60wKsgpU39s2Ky6Lc
	 93njL0CYV14VRcS0rBhvbK4Ui+qbCTf9sdz+6AkDxudWKc5P5l55RxEORJYs719tOV2kN
	 rj3l4MpsTv8ejQYvrxija5OI/IXV/xN7ljdLM4bNKEvF+P52ToojXA3RFwXl8puXUQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lpfv+bZW;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rwWfZZWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE86606A6A9;
	Fri, 18 Dec 2026 12:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE86606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lpfv+bZW;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rwWfZZWv
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgWX91066386;
	Fri, 18 Dec 2026 06:54:34 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5rCmi/LdRZShrXu6Cn/elqW72WWu35TFpzkSgafVy
	j4=; b=Lpfv+bZWRYsmgOwqVvN8fe/uGVxcnxDRZBMhovL4y/bwg69TRfSrd2/KV
	mSNJlD5Xeg7paJbm8t9nHtQ8N7n6tL9fWzWW1opJfpldci12AO+Hf5LzeN+yYsNp
	84YqL8TPhIv3AMVqF3CInKESw7OvxDixyJPK6dlsAFUDhYY/FeInxsdhrxh9cY9R
	tJ9bkLG6AJotfeoPTa6DyDuDAaSYf/iPrtYUTunPG7pkykTMHID1WJGWQ+3Q79JT
	9LMEl+RPzfj/c3QSWSlH2n1YtyBqymYykQ/XmZs9Zu3F2WIr8ORydqHVKZWMdTpd
	WWoM/dvmV3RXHTa0Lk0ulvit8sJ+w==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011055.outbound.protection.outlook.com [40.107.208.55])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jn26mrt8q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:54:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cZASwQbdO4jVH1dqmfGQd5Z4aPYKPchmijCT8rwLIwS2LC2UcIegJCz2Q1p/ZoPTMgtCzaSLCdP2CPDvpyh+Ro2CzldHlJ6hpMh62vS4OpPkufTrPbZGfMBXzmQ2w/G5la16ToZk0ftY8KuU4nnLjoLkS2kAextFXIweuc1L6CePCOva/PmuG+jzDx4kw5fVQHR10h/wrcbPtbmzW2ybWsY6nDFuV06fP0rcZVQ530sypvZMcR8SN8S7TmN9rZxHuyDw2jJmPE5l7hbB8YOEhNkaXx931Ncx8exmHcMq/KHFAvotr+UQC+EP/Bd9+8goqT3Wg8G3R9CJNQ20BjkA/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5rCmi/LdRZShrXu6Cn/elqW72WWu35TFpzkSgafVyj4=;
 b=F2FBM0UblqX2Zt/ROO1zHypAunhpk69qrUHfVd3d/m1ButR1zPOGwKxV2fUEwce6SUpixAdu51kaFcp8l1ahbkwLQGSoiOL7sXfa4QjpPJifyCHgiNUJKBlBtFL1X9WCcPajB8J0g93uIrMzsDwOWD5opTgNNcNonaV9HYZPFN96eVWe3F9sFwBAYYrDZKZeP7RmWIEDBF7o6FO11H+FXVkepDeXL8Cx108xtUzPYV5mKeK1YHzfis2El5dlSwR/XhDqAgLHHUamQmBqObG1nTZcxrm7PkXjeHUOp1/msCaeOCfQvUaeYm4E/5+An+Oy6P2CDVmFQQHohPo8Ou3zqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=starfivetech.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5rCmi/LdRZShrXu6Cn/elqW72WWu35TFpzkSgafVyj4=;
 b=rwWfZZWvH/5pUv5Ys5D+XEHi5mt3oOraXCsRuQtJjc+mLBOCdgRCR1STV2EodhrBoEep1Wv5m2FnY/uQIW0walK7g8AC8kaLHQqNz4mZbmjw9S7YCszpkydxxx+E58jSDuRe34gj+ll88P4qdK2wA8oS3ZTVtCOQd69cEvlnt2U=
Received: from CY5PR13CA0060.namprd13.prod.outlook.com (2603:10b6:930:11::8)
 by DS0PR10MB6727.namprd10.prod.outlook.com (2603:10b6:8:13a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:54:32 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:930:11:cafe::60) by CY5PR13CA0060.outlook.office365.com
 (2603:10b6:930:11::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 12:54:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 12:54:31 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:07 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:07 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 06:54:07 -0600
Received: from psdkl-workstation0.dhcp.ti.com (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BICrwaf3554166;
	Fri, 18 Dec 2026 06:54:03 -0600
From: Aniket Limaye <a-limaye@ti.com>
Date: Fri, 18 Dec 2026 18:22:44 +0530
Subject: [PATCH v6 1/5] dt-bindings: i2c: Add Synopsys DWC_i2c controller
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
Message-ID: <20261218-tda54-upstream-i2c-v6-1-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
In-Reply-To: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598438; l=4186;
 i=a-limaye@ti.com; s=20261015; h=from:subject:message-id;
 bh=lG6BYrVovpKKn6ycWX1KjqfF/ZV7OJXyzHaFZx4ZBjw=;
 b=61SRkrz09btosiyQYhv7J3UjdXym1dcDX1aNE2U8VgRaqCSu0IpniN2TJDg581SVJ3kKJLVl4
 VZa4auFaWRzCo40NMvSyB2ZzS5iXdx5b9uRehjXUebHcxF/zJzHEoYN
X-Developer-Key: i=a-limaye@ti.com; a=ed25519;
 pk=n08rZiCmdy5/1c6+3QoI+fu2cHoQt9cw7543u1YgAyw=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|DS0PR10MB6727:EE_
X-MS-Office365-Filtering-Correlation-Id: f1f7b49f-82e6-4c9d-7171-08df5d060ef9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|36860700016|82310400026|1800799024|261009223027099003|6133799003|261021121427099003|261021123027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	H6pj2Tnb7pMtpanc9aiZGmssg6RbR5MZ49ofS4VyHU6z5qej++h9zxABwGrqZ3qvO7PbCu1A9kaEZUcJYMyzoRtA4G8JMGQ5BMHY5tX+u0828+Ts/Dl7JfpH1U365e+FslWU6bGJOwEWxMkCZD4x2TEn9RUvshRsN6abaSa+U3lMhE5mi5K6ZmuQ4D50k7b4TqhgjmVrBRJyfqjJ44pecPwnHWM7vWcSgPLDYVS1xmvNVz/lrg7fnVkOaxWA2avp/3aCPCYdzamVDQrkzL2xQk1Y2MUPLa/KWBBQiEn6QCPIBB6uLQoX0zAhYXXcfFBFetMFZYbfwfUI4QjLAdh330JxY+oY6NReM7p5edTcVZTWs7s9QqNP7F83wNqNpZ4WVdZFNviMNBIK7TUFB0jbaOL2fnIdEwvzZk09QfnAFJT67vdQcrT1vq/b2bfVQ/qUzQl6mEPI+5xFr8CGYaznnvSbB9WJwk6GVBmAR4/W19FWWb3rUwXBtvp8nMp/ytY5xWxi9D2nBaR41Jq/azGbKmEUYTsnV+cWcKODd29wKCiYGOcsOM+BoSFgfL7qcKGrWqdos4lPDzJuLdPnaRIgVaL6rOj5i70q2I6qq9AiSmBTF89W98eD24EKQjsCUU4hskqgnGVr3U3fgwZgWjIxgQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(36860700016)(82310400026)(1800799024)(261009223027099003)(6133799003)(261021121427099003)(261021123027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bbOA6XXPA0GO6mPjv7V+MIlnN3Me+A/uJmfvibRgBJTiKylqQ4nXrRPRM+IFzeoOiw2yAN1dOKwzao4OA0K561OziY1oEoJFfMo74xb4cV2x+q2yi68zcxNws0wCocE+y7PdRkLxRPxVBLuXvixrw116fIAoiqLPX4tAmeRF6NsAm8NKVJmd2i7g0IXSRf8vH6Z2usnGcS0P+gqZ9OkCQepx5GTryiv9D8L5LgUdtsV81LTL8IlqkjCo3I2XTCEasCjAGqmFHO90KQ3AwreWuNqnKxK9fa56M8UL+pz06+76H58eZgAXMBf/bvPtrsisgjn8DZ33hjOesds9kUIAdVW5aiZ+64fF8JTr4qDu8F88YsybEGtcdg67iCg9fZ9HnPHwODvVSVl6IyV8R/HgGBazEq/4M9lpDwGKA+Vd85zoW5vAzCp4KxSe99dgEE10
X-Exchange-RoutingPolicyChecked:
	LTSgF6H5BwiM8cLiMZOTodaaBHiDHLo6qO0xkR++yNkOTG113wh8s3rUU1UqAyjrcmv/rYr9os8GaWeEf1X5ib8rG4t0tE8EafzT9jwv9a1SLB5UFBtj7j381ExsTL87E8HEbEsQPD3Lfy0lRZMrlI508dLeezUK2dOjypIDj49qDx/SqxDoxXs/KaDLR0npmXTmfNXsdMqi7r4fUnZ/dpAR3mDkdxaBqVbkzHKECgeUNX9bxgk8pUQeE3T3LUBgbctKKGB3WBI1AioQSqe8pZmcDCnXi7BqIWFgbu1bvucUnyWxz6XtgnpdYt+hV6+DhPVIaEMhG1oCzXXV0MrQPw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:54:31.0892
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1f7b49f-82e6-4c9d-7171-08df5d060ef9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6727
X-Proofpoint-ORIG-GUID: 086kAVeIjowQU4Z0au1gg1_0XHnhvlMx
X-Authority-Analysis: v=2.4 cv=EolHPicA c=1 sm=1 tr=0 ts=6b252d0a cx=c_pps
 a=MB7q27p+LIGhC+3RxemCqA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=gEfo2CItAAAA:8 a=lClHUPhW2mZsJHMG1rEA:9
 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 086kAVeIjowQU4Z0au1gg1_0XHnhvlMx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX7JHcBRz1Aulr
 Ivd0prj0GNjsoxtAt3YcgjbgSshjb6jDHzBl603OjlCB0rDimD5NH8H2naxc4PY0cFaHFJh+Yad
 cLhE/evI+hRx3NFGfJXVgsPgm7h8dkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXzGcoKRRUEPsg
 KAeyKXcoC7xauQqLtE9u3MDZyna8/jsXqZKqk5mWs9ZYtES/6XdSqpBo4YqzFe0q0Tkaw+6bTGx
 cyrLSPXgLjZU5O6wAVu4S8OOXyh9uBxQ8u2vYTXkll6tOKRX8Q0t49D8k5rGQ5Eaeu/RZnzj64G
 Wr02p8hFlLl/TMY/87UEKVEE9wDPNuttKgMnOokYC2+Is3es36LVz0TwEqCR3iJuwrFT7aaqMuS
 dR5IQL/LgUwD+4mWtM4srX1tkSaH9OwWtzzJ1nc1f+0yhkCHnUAPHAq6/bRW17TwPLomcUhZv6q
 851Gq5nFFMY4zHSuUlY/n3cR7E3pTLtX71ZlOZ2Rq39zY6L9JUHRKBsQi19J0N9M+TmMcM09r6c
 SkO7qZq+k9eOmex/mAaVBQOuuRn8yjw6SX7FxfctlAUv71xDiWIALbItOnGofEtH3z0Zz/aZkP9
 qP3nHxT5cxlR3bQxtaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

Add documentation for the Synopsys Advanced I2C (DWC_i2c) controller, as
found on the TI TDA54 SoC.

The block needs SoC integration, e.g. the FIFO depths are not
discoverable from the IP. Require a SoC-specific compatible followed by
"snps,dwc-adv-i2c" as a generic fallback. The driver matches against the
generic fallback for IP specified default minimal configurations.

Signed-off-by: Aniket Limaye <a-limaye@ti.com>

---
Dependencies:
- This patch depends on dt-schema commit d1fbcafd6716
  ("schemas: i2c: Document i2c-sda-hold-time-ns") [0] for newly added
  "i2c-sda-hold-time-ns" property, without which dt_binding_check will
  fail for Unevaluated properties.
- [0]: https://github.com/devicetree-org/dt-schema/commit/d1fbcafd67168c1f736d81f335a05e18183148c3

Changes in v6:
- Add "snps,dwc-adv-i2c" as a fallback compatible after the SoC-specific
  compatible. (Mark Brown)
- Link to v5: https://lore.kernel.org/r/20261111-tda54-upstream-i2c-v5-1-280a4a779b24@ti.com

Changes in v5:
- Drop the local i2c-sda-hold-time-ns declaration, now provided by
  dt-schema (needs dt-schema commit d1fbcafd67). (Krzysztof Kozlowski)
- DWC_i2c does not specify any constraints on fall times, on top of the
  generic I2C spec. Hence did not add min/max for them (same as v4).
- Link to v4: https://lore.kernel.org/r/20261027-tda54-upstream-i2c-v4-1-ebeeaf87d181@ti.com

Changes in v4:
- Drop the approach of extending the existing i2c-designware-* driver
  with a MODEL_TI_TDA54 variant. Instead, add a new standalone driver
  (i2c-dwc-adv.c) and a new binding (snps,dwc-adv-i2c.yaml), since
  DWC_i2c is not register compatible with DW_apb_i2c. (Andy Shevchenko)
- Drop the snps,tx-fifo-depth/snps,rx-fifo-depth DT properties from
  the new binding; FIFO depth is now tied to the compatible string via
  driver match data instead. (Conor Dooley)
- Link to v3: https://lore.kernel.org/all/20260925-tda54-upstream-i2c-v3-1-544d74e992ff@ti.com/

Changes in v2:
- Rename snps,dwc-i2c to ti,tda54-i2c
- Link to v1: https://lore.kernel.org/r/20260919-tda54-upstream-i2c-v1-1-b0b9f77be18b@ti.com/
---
 .../devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml  | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml b/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml
new file mode 100644
index 000000000000..aecba902e155
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/snps,dwc-adv-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Synopsys DesignWare Advanced I2C (DWC_i2c) Controller
+
+maintainers:
+  - Aniket Limaye <a-limaye@ti.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - ti,tda54-i2c
+      - const: snps,dwc-adv-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: I2C functional clock (ic_clk)
+      - description: Register interface clock (pclk)
+
+  clock-names:
+    items:
+      - const: ref
+      - const: pclk
+
+  resets:
+    maxItems: 1
+
+  clock-frequency:
+    enum: [100000, 400000, 1000000, 3400000]
+    default: 400000
+
+  i2c-scl-falling-time-ns:
+    default: 300
+
+  i2c-sda-falling-time-ns:
+    default: 300
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    i2c@53b00000 {
+        compatible = "ti,tda54-i2c", "snps,dwc-adv-i2c";
+        reg = <0x53b00000 0x1000>;
+        interrupts = <GIC_SPI 166 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&sysclk>, <&pclk>;
+        clock-names = "ref", "pclk";
+        clock-frequency = <400000>;
+        i2c-sda-hold-time-ns = <300>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
+...

-- 
2.53.0

